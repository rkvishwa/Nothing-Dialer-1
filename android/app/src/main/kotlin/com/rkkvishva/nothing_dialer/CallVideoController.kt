package com.rkkvishva.nothing_dialer

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.SurfaceTexture
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import android.os.Build
import android.telecom.Call
import android.telecom.Connection
import android.telecom.InCallService
import android.telecom.PhoneAccount
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import android.util.Log
import android.view.Surface
import androidx.core.content.ContextCompat

/**
 * Coordinates Android Telecom [InCallService.VideoCall] lifecycle, Camera2 lens
 * discovery (without opening [android.hardware.camera2.CameraDevice]), display/preview
 * [Surface] binding, front/back camera swapping, and audio <-> video session upgrades.
 */
class CallVideoController(
    private val context: Context,
    private val listener: Listener,
) {
    interface Listener {
        fun onVideoStateUpdated()
        fun onPeerDimensionsChanged(width: Int, height: Int)
        fun onSessionModifyRequested(requestedProfile: VideoProfile)
        fun onSessionModifyFailed(status: Int)
        fun onCameraPermissionRequired()
    }

    companion object {
        private const val TAG = "CallVideoController"

        fun isVideoCall(call: Call?): Boolean {
            val state = call?.details?.videoState ?: return false
            return VideoProfile.isVideo(state)
        }

        fun isTxEnabled(call: Call?): Boolean {
            val state = call?.details?.videoState ?: return false
            return VideoProfile.isTransmissionEnabled(state)
        }

        fun isRxEnabled(call: Call?): Boolean {
            val state = call?.details?.videoState ?: return false
            return VideoProfile.isReceptionEnabled(state)
        }

        fun canUpgradeToVideo(call: Call?): Boolean {
            val c = call ?: return false
            val isConf = c.children.isNotEmpty() ||
                (c.details?.hasProperty(Call.Details.PROPERTY_CONFERENCE) == true)
            if (isConf) return false
            val state = c.state
            if (state != Call.STATE_ACTIVE && state != Call.STATE_HOLDING) return false
            val details = c.details ?: return false
            return details.can(Call.Details.CAPABILITY_SUPPORTS_VT_LOCAL_TX) &&
                details.can(Call.Details.CAPABILITY_SUPPORTS_VT_REMOTE_RX)
        }

        fun hasCameraPermission(context: Context): Boolean =
            ContextCompat.checkSelfPermission(context, Manifest.permission.CAMERA) ==
                PackageManager.PERMISSION_GRANTED

        /**
         * Returns true unless the target SIM [PhoneAccount] explicitly reports that
         * carrier video calling is unavailable, or no call-capable account exists.
         */
        fun isVideoCallingSupported(context: Context, simIndex: Int? = null): Boolean {
            if (ContextCompat.checkSelfPermission(context, Manifest.permission.CALL_PHONE) !=
                PackageManager.PERMISSION_GRANTED
            ) {
                return true
            }
            val tm = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager ?: return false
            val accounts = try {
                tm.callCapablePhoneAccounts
            } catch (_: SecurityException) {
                return true
            }
            if (accounts.isEmpty()) return false

            val candidates = if (simIndex != null && simIndex in accounts.indices) {
                listOf(accounts[simIndex])
            } else {
                val defaultHandle = try {
                    tm.getDefaultOutgoingPhoneAccount(PhoneAccount.SCHEME_TEL)
                } catch (_: Exception) {
                    null
                }
                if (defaultHandle != null && accounts.size > 1) {
                    listOf(defaultHandle)
                } else {
                    accounts
                }
            }

            for (handle in candidates) {
                val account = try {
                    tm.getPhoneAccount(handle)
                } catch (_: Exception) {
                    null
                } ?: continue
                if (accountSupportsVideo(account)) return true
            }
            return false
        }

        private fun accountSupportsVideo(account: PhoneAccount): Boolean {
            if (account.hasCapabilities(PhoneAccount.CAPABILITY_VIDEO_CALLING)) return true
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P &&
                account.hasCapabilities(PhoneAccount.CAPABILITY_SUPPORTS_VIDEO_CALLING)
            ) {
                return true
            }
            return false
        }
    }

    private var boundCall: Call? = null
    private var boundVideoCall: InCallService.VideoCall? = null

    private var displaySurface: Surface? = null
    private var previewSurface: Surface? = null

    private var frontCameraId: String? = null
    private var backCameraId: String? = null
    private var activeCameraId: String? = null
    private var camerasDiscovered = false
    private var lastAppliedCameraId: String? = null
    private var lastAppliedDisplaySurface: Surface? = null
    private var lastAppliedPreviewSurface: Surface? = null
    private var cameraPermissionPromptedForCall = false
    private var pendingUpgradeAfterPermission = false
    private var pendingPreviewPause = false
    private var deviceOrientationDegrees = 0

    var peerWidth: Int = 0
        private set
    var peerHeight: Int = 0
        private set

    private val videoCallback = object : InCallService.VideoCall.Callback() {
        override fun onSessionModifyRequestReceived(videoProfile: VideoProfile) {
            Log.d(TAG, "onSessionModifyRequestReceived: videoState=${videoProfile.videoState}")
            listener.onSessionModifyRequested(videoProfile)
        }

        override fun onSessionModifyResponseReceived(
            status: Int,
            requestedProfile: VideoProfile?,
            responseProfile: VideoProfile?,
        ) {
            Log.d(
                TAG,
                "onSessionModifyResponseReceived: status=$status req=${requestedProfile?.videoState} resp=${responseProfile?.videoState}",
            )
            if (status != Connection.VideoProvider.SESSION_MODIFY_REQUEST_SUCCESS) {
                listener.onSessionModifyFailed(status)
            }
            syncCall(boundCall)
            listener.onVideoStateUpdated()
        }

        override fun onCallSessionEvent(event: Int) {
            Log.d(TAG, "onCallSessionEvent: $event")
        }

        override fun onPeerDimensionsChanged(width: Int, height: Int) {
            peerWidth = width
            peerHeight = height
            if (width > 0 && height > 0) {
                listener.onPeerDimensionsChanged(width, height)
            }
        }

        override fun onVideoQualityChanged(videoQuality: Int) {
            Log.d(TAG, "onVideoQualityChanged: $videoQuality")
        }

        override fun onCallDataUsageChanged(dataUsage: Long) {}

        override fun onCameraCapabilitiesChanged(cameraCapabilities: VideoProfile.CameraCapabilities?) {}
    }

    fun discoverCamerasIfNeeded() {
        if (camerasDiscovered) return
        camerasDiscovered = true
        val cm = context.getSystemService(Context.CAMERA_SERVICE) as? CameraManager ?: return
        try {
            for (id in cm.cameraIdList) {
                val chars = cm.getCameraCharacteristics(id)
                val caps = chars.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES)
                val backwardCompatible = caps?.contains(
                    CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES_BACKWARD_COMPATIBLE,
                ) ?: true
                if (!backwardCompatible) continue
                when (chars.get(CameraCharacteristics.LENS_FACING)) {
                    CameraCharacteristics.LENS_FACING_FRONT -> if (frontCameraId == null) frontCameraId = id
                    CameraCharacteristics.LENS_FACING_BACK -> if (backCameraId == null) backCameraId = id
                }
            }
        } catch (e: Exception) {
            Log.w(TAG, "Camera discovery failed: ${e.message}")
        }
        if (activeCameraId == null) {
            activeCameraId = frontCameraId ?: backCameraId
        }
        Log.d(TAG, "Discovered cameras: front=$frontCameraId back=$backCameraId active=$activeCameraId")
    }

    fun canSwapCamera(): Boolean {
        discoverCamerasIfNeeded()
        return frontCameraId != null && backCameraId != null && frontCameraId != backCameraId
    }

    fun isUsingFrontCamera(): Boolean {
        discoverCamerasIfNeeded()
        return activeCameraId != null && activeCameraId == frontCameraId
    }

    fun setDisplayRotation(surfaceRotation: Int) {
        deviceOrientationDegrees = when (surfaceRotation) {
            Surface.ROTATION_90 -> 90
            Surface.ROTATION_180 -> 180
            Surface.ROTATION_270 -> 270
            else -> 0
        }
        try {
            if (isTxEnabled(boundCall) && lastAppliedCameraId != null) {
                boundVideoCall?.setDeviceOrientation(deviceOrientationDegrees)
            }
        } catch (_: Exception) {}
    }

    fun setDisplayTexture(surfaceTexture: SurfaceTexture?) {
        val old = displaySurface
        if (old != null) {
            try {
                boundVideoCall?.setDisplaySurface(null)
            } catch (_: Exception) {}
            lastAppliedDisplaySurface = null
            try {
                old.release()
            } catch (_: Exception) {}
        }
        displaySurface = surfaceTexture?.let { Surface(it) }
        applySurfacesAndCamera(boundCall)
    }

    fun setPreviewTexture(surfaceTexture: SurfaceTexture?) {
        val old = previewSurface
        if (old != null) {
            clearPreviewSurfaceOnly()
            try {
                old.release()
            } catch (_: Exception) {}
        }
        previewSurface = surfaceTexture?.let { Surface(it) }
        applySurfacesAndCamera(boundCall)
    }

    fun syncCall(call: Call?) {
        val callChanged = boundCall !== call
        val incomingVideoCall = call?.videoCall
        if (callChanged || boundVideoCall !== incomingVideoCall) {
            detachVideoCallOnly()
            boundCall = call
            boundVideoCall = incomingVideoCall
            if (callChanged) {
                discoverCamerasIfNeeded()
                activeCameraId = frontCameraId ?: backCameraId
                cameraPermissionPromptedForCall = false
                pendingUpgradeAfterPermission = false
                pendingPreviewPause = false
                peerWidth = 0
                peerHeight = 0
            }
            if (incomingVideoCall != null) {
                try {
                    incomingVideoCall.registerCallback(videoCallback)
                } catch (e: Exception) {
                    Log.w(TAG, "registerCallback failed: ${e.message}")
                }
            }
        }
        applySurfacesAndCamera(call)
    }

    private fun applySurfacesAndCamera(call: Call?) {
        val vc = boundVideoCall ?: return
        val videoState = call?.details?.videoState ?: VideoProfile.STATE_AUDIO_ONLY
        val callState = call?.state ?: Call.STATE_DISCONNECTED
        val isEnded = callState == Call.STATE_DISCONNECTED || callState == Call.STATE_DISCONNECTING

        if (isEnded || !VideoProfile.isVideo(videoState)) {
            clearCameraAndSurfaces(vc)
            return
        }

        if (VideoProfile.isReceptionEnabled(videoState)) {
            if (lastAppliedDisplaySurface !== displaySurface) {
                try {
                    vc.setDisplaySurface(displaySurface)
                    lastAppliedDisplaySurface = displaySurface
                } catch (e: Exception) {
                    Log.w(TAG, "setDisplaySurface failed: ${e.message}")
                }
            }
        } else if (lastAppliedDisplaySurface != null) {
            try {
                vc.setDisplaySurface(null)
            } catch (_: Exception) {}
            lastAppliedDisplaySurface = null
        }

        if (VideoProfile.isTransmissionEnabled(videoState)) {
            if (!hasCameraPermission(context)) {
                clearCameraOnly(vc)
                if (!cameraPermissionPromptedForCall) {
                    cameraPermissionPromptedForCall = true
                    listener.onCameraPermissionRequired()
                }
                return
            }
            discoverCamerasIfNeeded()
            val targetCamera = activeCameraId ?: frontCameraId ?: backCameraId
            if (targetCamera != null) {
                if (lastAppliedCameraId != targetCamera) {
                    try {
                        vc.setCamera(targetCamera)
                        lastAppliedCameraId = targetCamera
                    } catch (e: Exception) {
                        Log.w(TAG, "setCamera($targetCamera) failed: ${e.message}")
                    }
                }
                try {
                    vc.setDeviceOrientation(deviceOrientationDegrees)
                } catch (_: Exception) {}
                if (lastAppliedPreviewSurface !== previewSurface) {
                    try {
                        vc.setPreviewSurface(previewSurface)
                        lastAppliedPreviewSurface = previewSurface
                    } catch (e: Exception) {
                        Log.w(TAG, "setPreviewSurface failed: ${e.message}")
                    }
                }
            }
        } else {
            clearCameraOnly(vc)
        }
    }

    private fun clearPreviewSurfaceOnly() {
        if (lastAppliedPreviewSurface != null) {
            try {
                boundVideoCall?.setPreviewSurface(null)
            } catch (_: Exception) {}
            lastAppliedPreviewSurface = null
        }
    }

    private fun clearCameraOnly(vc: InCallService.VideoCall) {
        if (lastAppliedCameraId != null) {
            try {
                vc.setCamera(null)
            } catch (_: Exception) {}
            lastAppliedCameraId = null
        }
        if (lastAppliedPreviewSurface != null) {
            try {
                vc.setPreviewSurface(null)
            } catch (_: Exception) {}
            lastAppliedPreviewSurface = null
        }
    }

    private fun clearCameraAndSurfaces(vc: InCallService.VideoCall) {
        clearCameraOnly(vc)
        if (lastAppliedDisplaySurface != null) {
            try {
                vc.setDisplaySurface(null)
            } catch (_: Exception) {}
            lastAppliedDisplaySurface = null
        }
    }

    private fun detachVideoCallOnly() {
        val old = boundVideoCall ?: return
        clearCameraAndSurfaces(old)
        try {
            old.unregisterCallback(videoCallback)
        } catch (_: Exception) {}
        boundVideoCall = null
        lastAppliedCameraId = null
        lastAppliedDisplaySurface = null
        lastAppliedPreviewSurface = null
    }

    fun swapCamera(): Boolean {
        if (!canSwapCamera()) return false
        val call = boundCall ?: return false
        val vc = boundVideoCall ?: return false
        if (!isTxEnabled(call)) return false
        if (!hasCameraPermission(context)) {
            listener.onCameraPermissionRequired()
            return false
        }
        val next = if (activeCameraId == frontCameraId) backCameraId else frontCameraId
        if (next == null || next == activeCameraId) return false
        activeCameraId = next
        return try {
            vc.setCamera(next)
            lastAppliedCameraId = next
            vc.setDeviceOrientation(deviceOrientationDegrees)
            vc.setPreviewSurface(previewSurface)
            listener.onVideoStateUpdated()
            true
        } catch (e: Exception) {
            Log.w(TAG, "swapCamera($next) failed: ${e.message}")
            false
        }
    }

    fun toggleLocalCamera(): Boolean {
        val call = boundCall ?: return false
        val vc = boundVideoCall ?: return false
        val currentState = call.details?.videoState ?: VideoProfile.STATE_AUDIO_ONLY
        val nextState = if (VideoProfile.isTransmissionEnabled(currentState)) {
            currentState and VideoProfile.STATE_TX_ENABLED.inv()
        } else {
            if (!hasCameraPermission(context)) {
                pendingUpgradeAfterPermission = true
                listener.onCameraPermissionRequired()
                return false
            }
            currentState or VideoProfile.STATE_TX_ENABLED
        }
        return try {
            vc.sendSessionModifyRequest(VideoProfile(nextState))
            true
        } catch (e: Exception) {
            Log.w(TAG, "toggleLocalCamera($nextState) failed: ${e.message}")
            false
        }
    }

    fun requestUpgradeToVideo(): Boolean {
        val call = boundCall ?: return false
        val vc = call.videoCall ?: boundVideoCall ?: return false
        if (!hasCameraPermission(context)) {
            pendingUpgradeAfterPermission = true
            listener.onCameraPermissionRequired()
            return false
        }
        return try {
            vc.sendSessionModifyRequest(VideoProfile(VideoProfile.STATE_BIDIRECTIONAL))
            true
        } catch (e: Exception) {
            Log.w(TAG, "requestUpgradeToVideo failed: ${e.message}")
            false
        }
    }

    fun onCameraPermissionResult(granted: Boolean) {
        val shouldUpgrade = pendingUpgradeAfterPermission
        pendingUpgradeAfterPermission = false
        if (!granted) return
        applySurfacesAndCamera(boundCall)
        if (shouldUpgrade) {
            requestUpgradeToVideo()
        }
        listener.onVideoStateUpdated()
    }

    fun respondToUpgradeRequest(requestedProfile: VideoProfile, acceptVideo: Boolean) {
        val vc = boundVideoCall ?: boundCall?.videoCall ?: return
        val responseState = if (acceptVideo) {
            if (hasCameraPermission(context)) {
                requestedProfile.videoState
            } else {
                VideoProfile.STATE_RX_ENABLED
            }
        } else {
            boundCall?.details?.videoState ?: VideoProfile.STATE_AUDIO_ONLY
        }
        try {
            vc.sendSessionModifyResponse(VideoProfile(responseState))
        } catch (e: Exception) {
            Log.w(TAG, "sendSessionModifyResponse($responseState) failed: ${e.message}")
        }
    }

    fun detach() {
        detachVideoCallOnly()
        boundCall = null
        try {
            displaySurface?.release()
        } catch (_: Exception) {}
        displaySurface = null
        try {
            previewSurface?.release()
        } catch (_: Exception) {}
        previewSurface = null
    }
}
