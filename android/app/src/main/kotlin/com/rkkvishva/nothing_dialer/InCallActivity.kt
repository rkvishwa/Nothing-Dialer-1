package com.rkkvishva.nothing_dialer

import android.Manifest
import android.animation.ValueAnimator
import android.app.Activity
import android.app.Dialog
import android.app.PictureInPictureParams
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Outline
import android.graphics.Paint
import android.graphics.SurfaceTexture
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.telecom.Call
import android.telecom.CallAudioState
import android.telecom.PhoneAccountHandle
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import android.text.TextUtils
import android.util.Log
import android.util.Rational
import android.util.TypedValue
import android.view.Gravity
import android.view.MotionEvent
import kotlin.concurrent.thread
import android.view.View
import android.view.ViewGroup
import android.view.Window
import android.view.WindowManager
import android.content.BroadcastReceiver
import android.content.IntentFilter
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.view.KeyEvent
import android.view.Surface
import android.view.TextureView
import android.view.ViewOutlineProvider
import android.view.animation.LinearInterpolator
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import androidx.core.app.ActivityCompat
import androidx.core.graphics.ColorUtils
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat

/**
 * Google Phone-style In-Call UI.
 * 2x3 control grid: Mute · Keypad · Speaker / Hold · Add/Swap/Merge · More,
 * plus secondary-call banner, call-waiting controls, and conference management.
 */
class InCallActivity : Activity() {

    private var simSheetCancelsCallOnDismiss = false

    override fun attachBaseContext(newBase: Context) {
        super.attachBaseContext(DialerLocale.wrap(newBase))
    }

    companion object {
        const val TAG = "InCallActivity"
        const val EXTRA_ANSWER_CALL = "com.rkkvishva.nothing_dialer.EXTRA_ANSWER_CALL"
        const val EXTRA_SHOW_IN_CALL_DIALPAD = "com.rkkvishva.nothing_dialer.EXTRA_SHOW_IN_CALL_DIALPAD"
        private const val REQUEST_CAMERA_PERMISSION = 2002
        // Static handler that survives activity destroy — used for SIM switch redial
        private val simSwitchHandler = Handler(Looper.getMainLooper())

        @Volatile
        var activeInstance: InCallActivity? = null

        @Volatile
        var isUiResumed: Boolean = false

        /**
         * Set when we are about to / just launched the call UI so the incoming
         * CallStyle heads-up is suppressed during the brief gap before [onResume].
         */
        @Volatile
        var expectingUi: Boolean = false

        /**
         * True after the user navigates away (Home / Recents / another app).
         * Not set on proximity screen-off, which also triggers [onPause].
         */
        @Volatile
        var userLeftCallUi: Boolean = false

        fun isCurrentlyResumed(): Boolean {
            val instance = activeInstance ?: return false
            return isUiResumed && !instance.isFinishing && !instance.isDestroyed
        }

        /**
         * Full-screen call UI is showing (or launching), so the incoming
         * CallStyle popup card should be suppressed.
         */
        fun isCallScreenShowing(): Boolean {
            if (expectingUi) return true
            val instance = activeInstance ?: return false
            if (instance.isFinishing) return false
            return !userLeftCallUi
        }

        /** Incoming / call-waiting UI is actually on screen, not just an ongoing call. */
        fun isIncomingUiVisible(): Boolean {
            val instance = activeInstance ?: return false
            if (instance.isFinishing || !instance.incomingUiVisible) return false
            val pm = instance.getSystemService(POWER_SERVICE) as PowerManager
            return pm.isInteractive
        }

        /** Call the incoming screen would answer, even if [GlyphInCallService.ringingCall] is null. */
        fun callShownAsIncoming(): Call? {
            val instance = activeInstance ?: return null
            if (instance.isFinishing) return null
            if (!instance.isIncoming && !instance.incomingUiVisible) return null
            return instance.incomingTarget()
        }

        fun notifyFontConfigChanged() {
            DialerTypefaces.invalidateCache()
            activeInstance?.refreshFontTypefaces()
        }

        fun notifyAnswerMethodChanged() {
            activeInstance?.rebuildIncomingAnswerControls()
        }
    }

    // ── Views ────────────────────────────────────────────────────────────────
    private lateinit var rootLayout: FrameLayout
    private lateinit var mainContent: LinearLayout
    private lateinit var topScrollView: ScrollView
    private lateinit var topSection: LinearLayout
    private lateinit var bottomControlsContainer: LinearLayout
    private lateinit var keypadContainer: LinearLayout

    // Secondary call banner (top of mainContent)
    private lateinit var secondaryCallBanner: LinearLayout
    private lateinit var secondaryStatusDot: View
    private lateinit var secondaryTextCol: LinearLayout
    private lateinit var secondaryCallNameText: TextView
    private lateinit var secondaryCallStatusText: TextView
    private lateinit var secondarySwapBtn: LinearLayout
    private lateinit var secondarySwapLabel: TextView
    private lateinit var secondaryEndBtn: LinearLayout

    private lateinit var avatarText: TextView
    private lateinit var avatarContainer: FrameLayout
    private lateinit var avatarImageView: ImageView
    private lateinit var avatarGroupIcon: ImageView
    private lateinit var callPhotoBackgroundView: ImageView
    private lateinit var callPhotoScrimView: View
    private lateinit var videoStageContainer: FrameLayout
    private lateinit var remoteVideoView: TextureView
    private lateinit var localPreviewCard: FrameLayout
    private lateinit var localVideoView: TextureView
    private lateinit var videoTopScrim: View
    private lateinit var videoBottomScrim: View
    private lateinit var videoActionBar: LinearLayout
    private lateinit var videoCameraToggleBtn: LinearLayout
    private lateinit var videoCameraToggleIcon: ImageView
    private lateinit var videoCameraToggleLabel: TextView
    private lateinit var swapCameraBtn: LinearLayout
    private lateinit var swapCameraIcon: ImageView
    private lateinit var swapCameraLabel: TextView
    private lateinit var nameText: TextView
    private lateinit var numberText: TextView
    private lateinit var simLabel: TextView
    private lateinit var statusText: TextView
    private lateinit var durationText: TextView
    private lateinit var manageConferenceBtn: LinearLayout
    private lateinit var manageConferenceLabel: TextView

    // 6 control buttons in 3x2 grid
    private lateinit var muteBtn: LinearLayout
    private lateinit var muteIcon: ImageView
    private lateinit var muteLabel: TextView

    private lateinit var keypadBtn: LinearLayout
    private lateinit var keypadIcon: ImageView
    private lateinit var keypadLabel: TextView

    private lateinit var speakerBtn: LinearLayout
    private lateinit var speakerIcon: ImageView
    private lateinit var speakerLabel: TextView

    private lateinit var holdBtn: LinearLayout
    private lateinit var holdIcon: ImageView
    private lateinit var holdLabel: TextView

    private lateinit var contextActionBtn: LinearLayout
    private lateinit var contextActionIcon: ImageView
    private lateinit var contextActionLabel: TextView

    private lateinit var moreBtn: LinearLayout
    private lateinit var moreIcon: ImageView
    private lateinit var moreLabel: TextView

    // Keypad
    private var isKeypadVisible = false
    private var dtmfDisplay: TextView? = null
    private val dtmfBuffer = StringBuilder()

    // Incoming call overlay
    private lateinit var incomingOverlay: FrameLayout
    private lateinit var incomingContent: LinearLayout
    private lateinit var incomingOngoingBanner: LinearLayout
    private lateinit var incomingOngoingDot: View
    private lateinit var incomingOngoingTitleText: TextView
    private lateinit var incomingOngoingSubtitleText: TextView
    private var incomingHeaderText: TextView? = null
    private var incomingNameText: TextView? = null
    private var incomingNumberText: TextView? = null
    @Volatile
    private var incomingUiVisible = false
    private var incomingAvatarContainer: FrameLayout? = null
    private var incomingAvatarImageView: ImageView? = null
    private var incomingAvatarText: TextView? = null
    private var incomingPhotoBackgroundView: ImageView? = null
    private var incomingPhotoScrimView: View? = null
    private var isIncoming = false
    private var btnDeclineLayout: LinearLayout? = null
    private var btnAnswerLayout: LinearLayout? = null
    private var btnAnswerLabel: TextView? = null
    private var incomingAnswerControls: View? = null
    private var answerVoiceOnlyBtn: LinearLayout? = null
    private lateinit var endAndAnswerBtn: LinearLayout
    private lateinit var endAndAnswerLabel: TextView

    // Video calling controller & state
    private lateinit var videoController: CallVideoController
    private var pendingAnswerVideoAfterCameraPerm = false
    private var videoControlsHidden = false
    private var isInPipMode = false

    // State
    private lateinit var themeColors: ThemeColors
    private val handler = Handler(Looper.getMainLooper())
    private var timerRunning = false
    private var isMuted = false
    private var currentRoute = CallAudioState.ROUTE_EARPIECE
    private var isCallActive = false
    private var selectedSimLabel: String? = null
    private var isChangingSim = false
    private var boundCall: Call? = null
    private var activeDialog: Dialog? = null
    private var lastBottomInset = 0

    private val finishRunnable = Runnable {
        if (!isChangingSim && GlyphInCallService.currentCall == null) {
            finish()
        }
    }
    @Volatile private var contactPhotoLoadGeneration = 0
    private var loadingContactPhotoKey: String? = null
    private var lookupInFlightFor: String? = null
    private var loadedContactPhotoKey: String? = null
    private var loadedContactPhoto: Bitmap? = null
    private var loadedContactPhotoSyncGeneration: Long = -1L
    private var globalLayoutListener: android.view.ViewTreeObserver.OnGlobalLayoutListener? = null

    private val audioStateListener: (CallAudioState) -> Unit = { audioState ->
        runOnUiThread {
            isMuted = audioState.isMuted
            currentRoute = audioState.route
            updateControlStates()
        }
    }

    // Proximity sensor — PROXIMITY_SCREEN_OFF_WAKE_LOCK turns screen off on "near"
    // and back on on "far". Never release in onPause (screen-off triggers onPause).
    private var proximityWakeLock: PowerManager.WakeLock? = null
    private var proximitySensorManager: SensorManager? = null
    private var hasProximitySensor = false
    private var proximityNear = false
    private var screenOffRegistered = false
    private val hardwareKeyHandler = Handler(Looper.getMainLooper())

    private val proximityListener = object : SensorEventListener {
        override fun onSensorChanged(event: SensorEvent) {
            val sensor = event.sensor ?: return
            if (event.values.isEmpty()) return
            val near = event.values[0] < sensor.maximumRange
            if (near == proximityNear) return
            proximityNear = near
            syncEndCallKeepScreenOn()
        }

        override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
    }

    private val screenOffReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action != Intent.ACTION_SCREEN_OFF) return
            if (!HardwareCallKeys.endWithPower(this@InCallActivity)) return
            // Proximity blanking and a real power press both turn the screen off.
            // Wait so a "near" reading can land before we hang up. This handler
            // is separate from [handler], which onDestroy clears.
            val nearAtOff = proximityNear
            val sensorPresent = hasProximitySensor
            hardwareKeyHandler.postDelayed({
                if (userLeftCallUi) return@postDelayed
                val activity = activeInstance
                if (activity != null && activity.isFinishing) return@postDelayed
                val near = activity?.proximityNear ?: nearAtOff
                if (!sensorPresent || near) return@postDelayed
                val service = GlyphInCallService.instance ?: return@postDelayed
                HardwareCallKeys.endFromPower(service)
            }, 250L)
        }
    }

    private val callCallback = object : Call.Callback() {
        override fun onStateChanged(call: Call, state: Int) {
            Log.d(TAG, "onStateChanged: $state")
            runOnUiThread {
                if (isDestroyed) return@runOnUiThread
                updateUI(call, state)
            }
        }

        override fun onDetailsChanged(call: Call, details: Call.Details) {
            runOnUiThread {
                if (!isDestroyed && boundCall === call) {
                    applyCallDisplayPrivacy(call.state)
                    updateControlStates()
                    updateSecondaryCallBanner()
                    updateConferenceUi()
                    syncVideoCallState()
                }
            }
        }

        override fun onVideoCallChanged(call: Call, videoCall: android.telecom.InCallService.VideoCall?) {
            runOnUiThread {
                if (!isDestroyed && boundCall === call) {
                    syncVideoCallState()
                }
            }
        }

        override fun onChildrenChanged(call: Call, children: MutableList<Call>) {
            runOnUiThread {
                if (!isDestroyed && boundCall === call) {
                    applyCallDisplayPrivacy(call.state)
                    updateControlStates()
                    updateConferenceUi()
                }
            }
        }

        override fun onConferenceableCallsChanged(call: Call, conferenceableCalls: MutableList<Call>) {
            runOnUiThread {
                if (!isDestroyed && boundCall === call) {
                    updateControlStates()
                }
            }
        }
    }

    private val currentCallListener: (Call?) -> Unit = { call ->
        runOnUiThread { bindToCurrentCall(call) }
    }

    private val callsChangedListener: () -> Unit = {
        runOnUiThread { refreshMultiCallUi() }
    }

    private val videoControllerListener = object : CallVideoController.Listener {
        override fun onVideoStateUpdated() {
            runOnUiThread {
                if (!isDestroyed) updateVideoUiState()
            }
        }

        override fun onPeerDimensionsChanged(width: Int, height: Int) {
            runOnUiThread {
                if (!isDestroyed) updateRemoteVideoAspect(width, height)
            }
        }

        override fun onSessionModifyRequested(requestedProfile: VideoProfile) {
            runOnUiThread {
                if (!isDestroyed && !isFinishing) {
                    handleIncomingVideoSessionRequest(requestedProfile)
                }
            }
        }

        override fun onSessionModifyFailed(status: Int) {
            runOnUiThread {
                if (!isDestroyed) {
                    Toast.makeText(
                        this@InCallActivity,
                        getString(R.string.in_call_video_declined),
                        Toast.LENGTH_SHORT,
                    ).show()
                }
            }
        }

        override fun onCameraPermissionRequired() {
            runOnUiThread {
                if (!isDestroyed && !isFinishing) {
                    requestCameraPermissionForVideo()
                }
            }
        }
    }

    private val timerRunnable = object : Runnable {
        override fun run() {
            val call = boundCall
            val state = call?.state
            if (!timerRunning || call == null || !isTimedCallState(state)) {
                timerRunning = false
                return
            }
            val start = GlyphInCallService.connectedAtMillis(call)
            if (start <= 0L) {
                timerRunning = false
                renderCallDuration(null)
                return
            }
            renderCallDuration(call)
            updateSecondaryCallBanner()
            if (isIncoming) {
                updateIncomingMultiCallUi()
            }
            val elapsedMs = (System.currentTimeMillis() - start).coerceAtLeast(0L)
            val remainder = elapsedMs % 1000L
            val delay = if (remainder == 0L) 1000L else 1000L - remainder
            handler.postDelayed(this, delay.coerceIn(50L, 1000L))
        }
    }

    // ── Lifecycle ─────────────────────────────────────────────────────────────

    override fun onCreate(savedInstanceState: Bundle?) {
        // Must run before super.onCreate() so full-screen intent / lock-screen
        // incoming UI appears above the keyguard, not under the unlock bouncer.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        }
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O_MR1) {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON,
            )
        }

        // Keep call UI chrome LTR (controls, keypad, answer/decline). Locale
        // strings still resolve; Hebrew/Arabic text uses normal bidi shaping.
        window.decorView.layoutDirection = View.LAYOUT_DIRECTION_LTR
        themeColors = ThemeColors.get(this)
        applyEdgeToEdge(themeColors)
        videoController = CallVideoController(this, videoControllerListener)

        buildUI(themeColors)
        videoController.setDisplayRotation(currentDisplayRotation())
        buildIncomingOverlay(themeColors)
        applyCallScreenInsets()
        applyEdgeToEdge(themeColors)
        ViewCompat.requestApplyInsets(rootLayout)
        val layoutListener = android.view.ViewTreeObserver.OnGlobalLayoutListener {
            refreshFullscreenBackgroundLayouts()
        }
        globalLayoutListener = layoutListener
        rootLayout.viewTreeObserver.addOnGlobalLayoutListener(layoutListener)
        initProximitySensor()

        val call = GlyphInCallService.currentCall
            ?: GlyphInCallService.instance?.liveCalls()?.lastOrNull()
        if (call == null) {
            expectingUi = false
            finish()
            return
        }
        if (!GlyphInCallService.currentCallListeners.contains(currentCallListener)) {
            GlyphInCallService.currentCallListeners.add(currentCallListener)
        }
        if (!GlyphInCallService.callsChangedListeners.contains(callsChangedListener)) {
            GlyphInCallService.callsChangedListeners.add(callsChangedListener)
        }
        if (!GlyphInCallService.audioStateListeners.contains(audioStateListener)) {
            GlyphInCallService.audioStateListeners.add(audioStateListener)
        }

        bindToCurrentCall(call)
        activeInstance = this
        refreshFontTypefaces()
        registerHardwareCallKeys()
        syncEndCallKeepScreenOn()
        applyLaunchExtras(intent)
    }

    fun refreshFontTypefaces() {
        if (!::nameText.isInitialized) return
        DialerTypefaces.apply(avatarText, DialerTypefaces.Role.primary)
        DialerTypefaces.apply(nameText, DialerTypefaces.Role.pageTitle)
        DialerTypefaces.apply(numberText, DialerTypefaces.Role.secondary)
        DialerTypefaces.apply(simLabel, DialerTypefaces.Role.secondary)
        DialerTypefaces.apply(statusText, DialerTypefaces.Role.secondary)
        DialerTypefaces.apply(durationText, DialerTypefaces.Role.secondary)
        DialerTypefaces.apply(manageConferenceLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(secondaryCallNameText, DialerTypefaces.Role.primary)
        DialerTypefaces.apply(secondaryCallStatusText, DialerTypefaces.Role.secondary)
        DialerTypefaces.apply(secondarySwapLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(muteLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(keypadLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(speakerLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(holdLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(contextActionLabel, DialerTypefaces.Role.button)
        DialerTypefaces.apply(moreLabel, DialerTypefaces.Role.button)
        if (::incomingOngoingTitleText.isInitialized) {
            DialerTypefaces.apply(incomingOngoingTitleText, DialerTypefaces.Role.primary)
            DialerTypefaces.apply(incomingOngoingSubtitleText, DialerTypefaces.Role.secondary)
            DialerTypefaces.apply(endAndAnswerLabel, DialerTypefaces.Role.button)
        }
        incomingNameText?.let { DialerTypefaces.apply(it, DialerTypefaces.Role.pageTitle) }
        incomingAvatarText?.let { DialerTypefaces.apply(it, DialerTypefaces.Role.primary) }
        dtmfDisplay?.let {
            DialerTypefaces.apply(it, DialerTypefaces.Role.dialKey)
        }
    }

    // ── Helpers ───────────────────────────────────────────────────────────────

    private fun formatDuration(elapsedSec: Long): String = formatCallDuration(elapsedSec)

    private fun getContactName(phoneNumber: String): String? =
        ContactLookup.peekName(phoneNumber)

    private fun resolveContactNameAsync(number: String, state: Int) {
        if (number.isBlank() || ContactLookup.isResolved(number)) return
        if (lookupInFlightFor == number) return
        lookupInFlightFor = number
        thread(name = "in-call-contact", isDaemon = true) {
            ContactLookup.getContactName(this, number)
            runOnUiThread {
                if (lookupInFlightFor == number) lookupInFlightFor = null
                if (isDestroyed) return@runOnUiThread
                val current = boundCall?.details?.handle?.schemeSpecificPart
                if (current != null && current != number) return@runOnUiThread
                applyCallDisplayPrivacy(boundCall?.state ?: state)
            }
        }
    }

    private fun getSimLabelForCall(call: Call): String? {
        val accountHandle = call.details?.accountHandle ?: return null
        val tm = getSystemService(TELECOM_SERVICE) as TelecomManager
        return try { tm.getPhoneAccount(accountHandle)?.label?.toString() } catch (_: Exception) { null }
    }

    private data class CallDisplayInfo(
        val name: String,
        val number: String,
        val contactName: String?,
        val isConference: Boolean,
        val participantSummary: String?,
    )

    private fun resolveCallDisplayInfo(call: Call?): CallDisplayInfo {
        if (call == null) {
            val unknown = getString(R.string.in_call_unknown)
            return CallDisplayInfo(unknown, unknown, null, false, null)
        }
        if (GlyphInCallService.isConferenceCall(call)) {
            val confTitle = getString(R.string.in_call_conference)
            val children = call.children
            val participantNames = children.mapNotNull { child ->
                val raw = child.details?.handle?.schemeSpecificPart?.trim().orEmpty()
                if (raw.isEmpty()) null else (getContactName(raw)?.takeIf { it.isNotBlank() } ?: raw)
            }
            val summary = when {
                participantNames.isNotEmpty() -> participantNames.joinToString(", ")
                children.isNotEmpty() -> getString(R.string.in_call_conference_participants, children.size)
                else -> null
            }
            return CallDisplayInfo(
                name = confTitle,
                number = confTitle,
                contactName = confTitle,
                isConference = true,
                participantSummary = summary,
            )
        }
        val rawNumber = call.details?.handle?.schemeSpecificPart?.trim().orEmpty()
            .ifEmpty { getString(R.string.in_call_unknown) }
        val contactName = getContactName(rawNumber)?.takeIf { it.isNotBlank() }
            ?: call.details?.callerDisplayName?.takeIf { it.isNotBlank() }
        return CallDisplayInfo(
            name = contactName ?: rawNumber,
            number = rawNumber,
            contactName = contactName,
            isConference = false,
            participantSummary = null,
        )
    }

    private fun getSecondaryCall(): Call? {
        val primary = boundCall ?: GlyphInCallService.currentCall
        return GlyphInCallService.getSecondaryCall(primary)
    }

    private enum class CallDisplayPhase { INCOMING, OUTGOING, INCALL }

    private fun callDisplayPhase(state: Int): CallDisplayPhase = when {
        GlyphInCallService.isRingingState(state) -> CallDisplayPhase.INCOMING
        state == Call.STATE_CONNECTING ||
            state == Call.STATE_DIALING ||
            state == Call.STATE_SELECT_PHONE_ACCOUNT -> CallDisplayPhase.OUTGOING
        else -> CallDisplayPhase.INCALL
    }

    private fun shouldHideContactNumber(phase: CallDisplayPhase): Boolean = when (phase) {
        CallDisplayPhase.INCOMING -> FlutterPrefs.getBool(this, "hide_contact_number_incoming") == true
        CallDisplayPhase.OUTGOING -> FlutterPrefs.getBool(this, "hide_contact_number_outgoing") == true
        CallDisplayPhase.INCALL -> FlutterPrefs.getBool(this, "hide_contact_number_incall") == true
    }

    private fun shouldHideCallingSim(phase: CallDisplayPhase): Boolean = when (phase) {
        CallDisplayPhase.INCOMING -> FlutterPrefs.getBool(this, "hide_calling_sim_incoming") == true
        CallDisplayPhase.OUTGOING -> FlutterPrefs.getBool(this, "hide_calling_sim_outgoing") == true
        CallDisplayPhase.INCALL -> FlutterPrefs.getBool(this, "hide_calling_sim_incall") == true
    }

    private fun applyCallDisplayPrivacy(state: Int) {
        val phase = callDisplayPhase(state)
        val call = boundCall ?: GlyphInCallService.currentCall
        val info = resolveCallDisplayInfo(call)

        if (info.isConference) {
            nameText.text = info.name
            if (!info.participantSummary.isNullOrBlank()) {
                numberText.text = info.participantSummary
                numberText.visibility = View.VISIBLE
            } else {
                numberText.visibility = View.GONE
            }
            avatarText.text = ""
        } else if (info.contactName != null) {
            nameText.text = info.contactName
            numberText.text = info.number
            numberText.visibility =
                if (shouldHideContactNumber(phase)) View.GONE else View.VISIBLE
            avatarText.text = info.contactName.first().uppercase()
        } else {
            nameText.text = info.number
            numberText.visibility = View.GONE
            avatarText.text = if (info.number.isNotEmpty()) info.number.first().toString() else "?"
        }

        if (!info.isConference && selectedSimLabel != null && !shouldHideCallingSim(phase)) {
            simLabel.text = formatSimLabel(selectedSimLabel!!)
            simLabel.visibility = View.VISIBLE
        } else {
            simLabel.visibility = View.GONE
        }

        applyIncomingOverlayPrivacy(state, info.number, info.contactName, info.isConference)
        val isVideo = CallVideoController.isVideoCall(call) && !GlyphInCallService.isRingingState(state)
        if (isVideo) {
            contactPhotoLoadGeneration++
            loadingContactPhotoKey = null
            callPhotoBackgroundView.setImageDrawable(null)
            callPhotoBackgroundView.visibility = View.GONE
            callPhotoScrimView.visibility = View.GONE
            avatarContainer.visibility = View.GONE
        } else {
            applyContactPhotoUi(info.number, info.contactName, info.isConference)
        }
        if (!info.isConference) {
            resolveContactNameAsync(info.number, state)
        }
    }

    private fun applyContactPhotoUi(
        number: String,
        contactName: String?,
        isConference: Boolean = false,
    ) {
        val shape = ContactPhotoHelper.getAvatarShape(this)
        val style = ContactPhotoHelper.getAvatarStyle(this)
        val mode = ContactPhotoHelper.getPhotoMode(this)
        val initial = if (contactName?.isNotEmpty() == true) {
            contactName.first().uppercase()
        } else if (number.isNotEmpty()) {
            number.first().toString()
        } else {
            "?"
        }
        incomingAvatarText?.text = initial
        applyAvatarClipToAllAvatars(shape, style)

        if (isConference) {
            contactPhotoLoadGeneration++
            loadingContactPhotoKey = null
            loadedContactPhotoKey = null
            loadedContactPhoto = null
            loadedContactPhotoSyncGeneration = -1L
            showConferenceAvatarFallback()
            return
        }

        avatarGroupIcon.visibility = View.GONE

        if (mode == ContactPhotoHelper.MODE_OFF) {
            contactPhotoLoadGeneration++
            loadingContactPhotoKey = null
            loadedContactPhotoKey = null
            loadedContactPhoto = null
            loadedContactPhotoSyncGeneration = -1L
            showContactPhotoFallback()
            return
        }

        val placement = ContactPhotoHelper.getFullscreenPlacement(this)
        val key = "$number|$mode|$shape|$style|$placement"
        val syncGeneration = ContactsSyncState.generation
        if (loadedContactPhotoKey == key &&
            loadedContactPhotoSyncGeneration == syncGeneration
        ) {
            applyLoadedContactPhoto(loadedContactPhoto, mode, shape, style)
            return
        }
        if (loadingContactPhotoKey == key) return

        showContactPhotoFallback()
        loadingContactPhotoKey = key
        val generation = ++contactPhotoLoadGeneration
        val appCtx = applicationContext
        Thread {
            val bitmap = ContactLookup.getContactPhotoUri(appCtx, number)?.let {
                ContactPhotoHelper.loadBitmap(appCtx, it)
            }
            runOnUiThread {
                if (isDestroyed || isFinishing || generation != contactPhotoLoadGeneration) {
                    return@runOnUiThread
                }
                loadingContactPhotoKey = null
                loadedContactPhotoKey = key
                loadedContactPhoto = bitmap
                loadedContactPhotoSyncGeneration = syncGeneration
                applyLoadedContactPhoto(bitmap, mode, shape, style)
            }
        }.apply { isDaemon = true }.start()
    }

    private fun showConferenceAvatarFallback() {
        callPhotoBackgroundView.setImageDrawable(null)
        callPhotoBackgroundView.visibility = View.GONE
        callPhotoScrimView.visibility = View.GONE
        avatarContainer.visibility = View.VISIBLE
        avatarImageView.setImageDrawable(null)
        avatarImageView.visibility = View.GONE
        avatarText.visibility = View.GONE
        avatarGroupIcon.visibility = View.VISIBLE
    }

    private fun refreshFullscreenBackgroundLayouts() {
        if (!::rootLayout.isInitialized) return
        if (!ContactPhotoHelper.isFullscreenMode(this)) return
        val placement = ContactPhotoHelper.getFullscreenPlacement(this)
        val rootH = rootLayout.height
        if (rootH > 0) {
            ContactPhotoHelper.applyFullscreenBackgroundLayout(
                callPhotoBackgroundView,
                callPhotoScrimView,
                placement,
                rootH,
            )
        }
        val incomingRoot = incomingOverlay
        val incomingH = if (incomingRoot != null && incomingRoot.height > 0) {
            incomingRoot.height
        } else {
            rootH
        }
        incomingPhotoBackgroundView?.let { imageView ->
            ContactPhotoHelper.applyFullscreenBackgroundLayout(
                imageView,
                incomingPhotoScrimView,
                placement,
                incomingH,
            )
        }
    }

    private fun applyAvatarClipToAllAvatars(shape: String, style: String) {
        if (::avatarContainer.isInitialized) {
            avatarContainer.post {
                ContactPhotoHelper.applyAvatarClip(avatarContainer, shape, style)
            }
        }
        incomingAvatarContainer?.post {
            incomingAvatarContainer?.let {
                ContactPhotoHelper.applyAvatarClip(it, shape, style)
            }
        }
    }

    private fun showContactPhotoFallback() {
        callPhotoBackgroundView.setImageDrawable(null)
        callPhotoBackgroundView.visibility = View.GONE
        callPhotoScrimView.visibility = View.GONE
        avatarContainer.visibility = View.VISIBLE
        avatarImageView.setImageDrawable(null)
        avatarImageView.visibility = View.GONE
        avatarGroupIcon.visibility = View.GONE
        avatarText.visibility = View.VISIBLE

        incomingPhotoBackgroundView?.setImageDrawable(null)
        incomingPhotoBackgroundView?.visibility = View.GONE
        incomingPhotoScrimView?.visibility = View.GONE
        incomingAvatarContainer?.visibility = View.VISIBLE
        incomingAvatarImageView?.setImageDrawable(null)
        incomingAvatarImageView?.visibility = View.GONE
        incomingAvatarText?.visibility = View.VISIBLE
    }

    private fun applyLoadedContactPhoto(
        bitmap: Bitmap?,
        mode: String,
        shape: String,
        style: String,
    ) {
        if (bitmap == null) {
            showContactPhotoFallback()
            return
        }

        if (mode == ContactPhotoHelper.MODE_FULLSCREEN) {
            callPhotoBackgroundView.setImageBitmap(bitmap)
            callPhotoBackgroundView.visibility = View.VISIBLE
            callPhotoScrimView.visibility = View.VISIBLE
            avatarContainer.visibility = View.GONE

            incomingPhotoBackgroundView?.setImageBitmap(bitmap)
            incomingPhotoBackgroundView?.visibility = View.VISIBLE
            incomingPhotoScrimView?.visibility = View.VISIBLE
            incomingAvatarContainer?.visibility = View.GONE
            refreshFullscreenBackgroundLayouts()
            return
        }

        callPhotoBackgroundView.visibility = View.GONE
        callPhotoScrimView.visibility = View.GONE
        avatarContainer.visibility = View.VISIBLE
        avatarImageView.setImageBitmap(bitmap)
        avatarImageView.visibility = View.VISIBLE
        avatarGroupIcon.visibility = View.GONE
        avatarText.visibility = View.GONE

        incomingPhotoBackgroundView?.visibility = View.GONE
        incomingPhotoScrimView?.visibility = View.GONE
        incomingAvatarContainer?.visibility = View.VISIBLE
        incomingAvatarImageView?.setImageBitmap(bitmap)
        incomingAvatarImageView?.visibility = View.VISIBLE
        incomingAvatarText?.visibility = View.GONE
        applyAvatarClipToAllAvatars(shape, style)
    }

    private fun applyIncomingOverlayPrivacy(
        state: Int,
        number: String,
        contactName: String?,
        isConference: Boolean = false,
    ) {
        val phase = callDisplayPhase(state)
        val incomingVideo = CallVideoController.isVideoCall(boundCall)
        incomingHeaderText?.let { header ->
            val headerText = if (incomingVideo) {
                if (shouldHideCallingSim(phase) || selectedSimLabel == null) {
                    getString(R.string.in_call_incoming_video)
                } else {
                    "${getString(R.string.in_call_incoming_video)} · ${getString(R.string.in_call_calling_via, selectedSimLabel)}"
                }
            } else if (shouldHideCallingSim(phase) || selectedSimLabel == null) {
                getString(R.string.in_call_call_from)
            } else {
                getString(R.string.in_call_call_via_from, selectedSimLabel)
            }
            header.text = android.text.Html.fromHtml(
                headerText,
                android.text.Html.FROM_HTML_MODE_LEGACY,
            )
        }
        incomingNameText?.text = contactName ?: number
        incomingNumberText?.let { numView ->
            if (!isConference && contactName != null && !shouldHideContactNumber(phase)) {
                numView.text = getString(R.string.in_call_mobile_number, number)
                numView.visibility = View.VISIBLE
            } else {
                numView.visibility = View.GONE
            }
        }
    }

    private fun bindToCurrentCall(call: Call?) {
        if (call == null) {
            try {
                boundCall?.unregisterCallback(callCallback)
            } catch (_: Exception) {
            }
            boundCall = null
            if (::videoController.isInitialized) {
                videoController.syncCall(null)
            }
            if (!isChangingSim) {
                dismissActiveDialog()
                finish()
            }
            return
        }
        handler.removeCallbacks(finishRunnable)
        val sameCall = boundCall === call
        if (!sameCall) {
            try {
                boundCall?.unregisterCallback(callCallback)
            } catch (_: Exception) {
            }
            boundCall = call
            call.registerCallback(callCallback)
            dtmfBuffer.clear()
            dtmfDisplay?.text = ""
            if (GlyphInCallService.isRingingState(call.state)) {
                isKeypadVisible = false
                if (::keypadContainer.isInitialized) keypadContainer.visibility = View.GONE
            }
        }

        selectedSimLabel = getSimLabelForCall(call)

        val audioState = GlyphInCallService.latestAudioState ?: GlyphInCallService.instance?.callAudioState
        isMuted = audioState?.isMuted ?: false
        currentRoute = audioState?.route ?: CallAudioState.ROUTE_EARPIECE
        applyCallDisplayPrivacy(call.state)
        if (!sameCall || call.state != Call.STATE_SELECT_PHONE_ACCOUNT) {
            updateUI(call, call.state)
        } else {
            syncCallTimer(call, call.state)
        }
        refreshMultiCallUi()
        syncVideoCallState()
    }

    private fun refreshMultiCallUi() {
        if (!::secondaryCallBanner.isInitialized) return
        updateSecondaryCallBanner()
        updateConferenceUi()
        updateControlStates()
        if (isIncoming) {
            updateIncomingMultiCallUi()
        }
        syncVideoCallState()
        boundCall?.let { updateProximityWakeLock(it.state) }
    }

    private fun updateSecondaryCallBanner() {
        val secondary = getSecondaryCall()
        if (secondary == null || boundCall == null || boundCall?.state == Call.STATE_RINGING) {
            if (secondaryCallBanner.visibility != View.GONE) {
                secondaryCallBanner.visibility = View.GONE
                adjustAvatarSizeForBanner(hasBanner = false)
            }
            return
        }

        if (secondaryCallBanner.visibility != View.VISIBLE) {
            secondaryCallBanner.visibility = View.VISIBLE
            adjustAvatarSizeForBanner(hasBanner = true)
        }

        val info = resolveCallDisplayInfo(secondary)
        secondaryCallNameText.text = info.name

        val connectTime = GlyphInCallService.getCallConnectTimeMillis(secondary)
        val durationPart = if (connectTime > 0L &&
            (secondary.state == Call.STATE_ACTIVE || secondary.state == Call.STATE_HOLDING)
        ) {
            val elapsed = ((System.currentTimeMillis() - connectTime) / 1000L).coerceAtLeast(0L)
            " · ${formatDuration(elapsed)}"
        } else {
            ""
        }

        val (statusStr, dotColor) = when (secondary.state) {
            Call.STATE_ACTIVE -> getString(R.string.in_call_active) to Color.parseColor("#34A853")
            Call.STATE_HOLDING -> getString(R.string.in_call_on_hold) to Color.parseColor("#F9AB00")
            Call.STATE_DIALING, Call.STATE_CONNECTING, Call.STATE_SELECT_PHONE_ACCOUNT ->
                getString(R.string.in_call_calling) to Color.parseColor("#8AB4F8")
            Call.STATE_RINGING -> getString(R.string.in_call_incoming) to Color.parseColor("#34A853")
            else -> "" to themeColors.onSurfaceVariant
        }
        secondaryCallStatusText.text = "$statusStr$durationPart"
        (secondaryStatusDot.background as? GradientDrawable)?.setColor(dotColor)

        val swappable = GlyphInCallService.canSwapCalls(boundCall, secondary)
        secondarySwapBtn.visibility = if (swappable) View.VISIBLE else View.GONE
        secondaryTextCol.isClickable = swappable
    }

    private fun adjustAvatarSizeForBanner(hasBanner: Boolean) {
        if (!::avatarContainer.isInitialized) return
        val size = dp(if (hasBanner) 86 else 104)
        val topMargin = dp(if (hasBanner) 10 else 20)
        val lp = avatarContainer.layoutParams as? LinearLayout.LayoutParams ?: return
        if (lp.width != size || lp.topMargin != topMargin) {
            lp.width = size
            lp.height = size
            lp.topMargin = topMargin
            avatarContainer.layoutParams = lp
            avatarText.setTextSize(TypedValue.COMPLEX_UNIT_SP, if (hasBanner) 36f else 44f)
            val shape = ContactPhotoHelper.getAvatarShape(this)
            val style = ContactPhotoHelper.getAvatarStyle(this)
            applyAvatarClipToAllAvatars(shape, style)
        }
    }

    private fun updateConferenceUi() {
        val call = boundCall
        val isConf = GlyphInCallService.isConferenceCall(call) && (call?.children?.isNotEmpty() == true)
        manageConferenceBtn.visibility = if (isConf) View.VISIBLE else View.GONE
    }

    private fun updateIncomingMultiCallUi() {
        if (!::incomingOngoingBanner.isInitialized) return
        val ongoing = GlyphInCallService.getLiveOngoingCalls(excluding = boundCall)
        val hasOngoing = ongoing.isNotEmpty()

        incomingOngoingBanner.visibility = if (hasOngoing) View.VISIBLE else View.GONE
        endAndAnswerBtn.visibility = if (hasOngoing) View.VISIBLE else View.GONE
        answerVoiceOnlyBtn?.visibility = if (CallVideoController.isVideoCall(boundCall)) View.VISIBLE else View.GONE

        if (hasOngoing) {
            val activeOrFirst = ongoing.firstOrNull { it.state == Call.STATE_ACTIVE } ?: ongoing.first()
            val info = resolveCallDisplayInfo(activeOrFirst)
            val stateLabel = when (activeOrFirst.state) {
                Call.STATE_ACTIVE -> getString(R.string.in_call_active)
                Call.STATE_HOLDING -> getString(R.string.in_call_on_hold)
                else -> getString(R.string.in_call_calling)
            }
            val connectTime = GlyphInCallService.getCallConnectTimeMillis(activeOrFirst)
            val durText = if (connectTime > 0L &&
                (activeOrFirst.state == Call.STATE_ACTIVE || activeOrFirst.state == Call.STATE_HOLDING)
            ) {
                val elapsed = ((System.currentTimeMillis() - connectTime) / 1000L).coerceAtLeast(0L)
                " · ${formatDuration(elapsed)}"
            } else {
                ""
            }
            val extraCount = if (ongoing.size > 1) " (+${ongoing.size - 1})" else ""
            incomingOngoingTitleText.text = "${info.name}$extraCount · $stateLabel$durText"
            incomingOngoingSubtitleText.text = getString(R.string.in_call_current_call_will_hold)
            val dotColor = if (activeOrFirst.state == Call.STATE_ACTIVE) {
                Color.parseColor("#34A853")
            } else {
                Color.parseColor("#F9AB00")
            }
            (incomingOngoingDot.background as? GradientDrawable)?.setColor(dotColor)

            btnAnswerLabel?.text = if (activeOrFirst.state == Call.STATE_ACTIVE) {
                getString(R.string.in_call_hold_and_answer)
            } else {
                getString(R.string.in_call_answer)
            }
        } else {
            btnAnswerLabel?.text = getString(R.string.in_call_answer)
        }

        // Adjust incoming avatar and name size slightly when call-waiting banner is shown
        incomingAvatarContainer?.let { container ->
            val targetSize = dp(if (hasOngoing) 84 else 110)
            val targetTop = dp(if (hasOngoing) 12 else 24)
            val lp = container.layoutParams as? LinearLayout.LayoutParams
            if (lp != null && (lp.width != targetSize || lp.topMargin != targetTop)) {
                lp.width = targetSize
                lp.height = targetSize
                lp.topMargin = targetTop
                container.layoutParams = lp
                incomingAvatarText?.setTextSize(TypedValue.COMPLEX_UNIT_SP, if (hasOngoing) 36f else 46f)
            }
        }
        incomingNameText?.setTextSize(TypedValue.COMPLEX_UNIT_SP, if (hasOngoing) 36f else 44f)
    }

    private fun initProximitySensor() {
        try {
            val powerManager = getSystemService(POWER_SERVICE) as PowerManager
            if (powerManager.isWakeLockLevelSupported(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK)) {
                proximityWakeLock = powerManager.newWakeLock(
                    PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK,
                    "NothingDialer:ProximityWakeLock"
                )
            } else {
                Log.w(TAG, "PROXIMITY_SCREEN_OFF_WAKE_LOCK not supported on this device")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Failed to init proximity sensor", e)
        }
    }

    private fun acquireProximityWakeLock() {
        if (proximityWakeLock?.isHeld == false) {
            Log.d(TAG, "Acquiring proximity wake lock")
            proximityWakeLock?.acquire()
        }
    }

    private fun releaseProximityWakeLock(waitForFar: Boolean = true) {
        if (proximityWakeLock?.isHeld == true) {
            Log.d(TAG, "Releasing proximity wake lock waitForFar=$waitForFar")
            if (waitForFar) {
                // Wait until the sensor reports "far" before turning the screen on.
                // This avoids a flash when the phone is still against the ear as a
                // call ends. Call waiting must NOT wait — the new caller has to show.
                proximityWakeLock?.release(PowerManager.RELEASE_FLAG_WAIT_FOR_NO_PROXIMITY)
            } else {
                proximityWakeLock?.release()
            }
        }
    }

    private fun updateProximityWakeLock(state: Int) {
        val videoActive = CallVideoController.isVideoCall(boundCall)
        val anyRinging = GlyphInCallService.getTopLevelCalls().any { it.state == Call.STATE_RINGING }
        val shouldSupportProximity = !videoActive && !anyRinging && when (state) {
            Call.STATE_ACTIVE, Call.STATE_DIALING, Call.STATE_CONNECTING -> true
            else -> false
        }

        val isReceiver = currentRoute == CallAudioState.ROUTE_EARPIECE ||
            currentRoute == CallAudioState.ROUTE_WIRED_HEADSET

        if (shouldSupportProximity && isReceiver) {
            acquireProximityWakeLock()
        } else {
            releaseProximityWakeLock(waitForFar = !videoActive && !GlyphInCallService.isRingingState(state))
        }
        syncEndCallKeepScreenOn()
    }

    // ── State Updates ─────────────────────────────────────────────────────────

    private fun isTimedCallState(state: Int?): Boolean =
        state == Call.STATE_ACTIVE || state == Call.STATE_HOLDING

    private fun stopCallTimer() {
        timerRunning = false
        handler.removeCallbacks(timerRunnable)
    }

    private fun formatCallDuration(elapsedSeconds: Long): String {
        val safe = elapsedSeconds.coerceAtLeast(0L)
        val hours = safe / 3600
        val minutes = (safe % 3600) / 60
        val seconds = safe % 60
        return if (hours > 0) {
            String.format("%d:%02d:%02d", hours, minutes, seconds)
        } else {
            String.format("%02d:%02d", minutes, seconds)
        }
    }

    private fun renderCallDuration(call: Call?) {
        if (!::durationText.isInitialized) return
        val start = call?.let { GlyphInCallService.connectedAtMillis(it) } ?: 0L
        if (start <= 0L) {
            durationText.text = ""
            durationText.visibility = View.GONE
            return
        }
        durationText.visibility = View.VISIBLE
        val elapsed = (System.currentTimeMillis() - start) / 1000
        durationText.text = formatCallDuration(elapsed)
    }

    /**
     * Counts only answered time. The start instant lives on [GlyphInCallService],
     * so leaving this screen and opening it again continues the same call.
     */
    private fun syncCallTimer(call: Call?, state: Int) {
        if (call != null && isTimedCallState(state)) {
            GlyphInCallService.noteCallTiming(call, state)
            if (GlyphInCallService.connectedAtMillis(call) <= 0L) {
                stopCallTimer()
                if (::durationText.isInitialized) {
                    durationText.text = ""
                    durationText.visibility = View.GONE
                }
                return
            }
            if (!timerRunning) {
                timerRunning = true
                handler.removeCallbacks(timerRunnable)
                handler.post(timerRunnable)
            } else {
                renderCallDuration(call)
            }
            return
        }
        stopCallTimer()
        val ended = state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING
        if (ended) {
            renderCallDuration(call)
        } else if (::durationText.isInitialized) {
            durationText.text = ""
            durationText.visibility = View.GONE
        }
    }

    /**
     * Show [call] as the incoming / call-waiting screen, even if this activity
     * was paused (proximity) and had stopped listening for current-call changes.
     * Returns true when the answer/decline UI is up.
     */
    fun presentIncomingCall(call: Call): Boolean {
        if (isDestroyed || isFinishing) return false
        if (Looper.myLooper() != Looper.getMainLooper()) {
            runOnUiThread { presentIncomingCall(call) }
            return incomingUiVisible
        }
        if (!::incomingOverlay.isInitialized || !::statusText.isInitialized) return false
        // Already on a call: the new caller stays a heads-up, not this full screen.
        if (GlyphInCallService.isRingingState(call.state) &&
            GlyphInCallService.instance?.hasOtherLiveCall(call) == true
        ) {
            return false
        }
        Log.d(TAG, "presentIncomingCall state=${call.state}")
        userLeftCallUi = false
        if (boundCall !== call) {
            try {
                boundCall?.unregisterCallback(callCallback)
            } catch (_: Exception) {
            }
            boundCall = call
            try {
                call.registerCallback(callCallback)
            } catch (_: Exception) {
            }
        }
        selectedSimLabel = getSimLabelForCall(call)
        val audioState = GlyphInCallService.latestAudioState ?: GlyphInCallService.instance?.callAudioState
        isMuted = audioState?.isMuted ?: false
        currentRoute = audioState?.route ?: CallAudioState.ROUTE_EARPIECE
        updateControlStates()
        updateUI(call, call.state)
        if (GlyphInCallService.isRingingState(call.state)) {
            wakeScreenForIncoming()
        }
        return incomingUiVisible
    }

    private fun incomingTarget(): Call? =
        GlyphInCallService.instance?.ringingCall() ?: boundCall ?: GlyphInCallService.currentCall

    /**
     * @return true when this ringing call is call waiting and the screen was
     * left on the call already in progress.
     */
    private fun showRingingUi(call: Call): Boolean {
        val service = GlyphInCallService.instance
        if (service?.hasOtherLiveCall(call) == true) {
            val ongoing = service.liveCalls().firstOrNull {
                it !== call && !GlyphInCallService.isRingingState(it.state)
            }
            if (ongoing != null) {
                bindToCurrentCall(ongoing)
                return true
            }
        }
        setStatusBannerText(getString(R.string.in_call_incoming))
        isCallActive = false
        isIncoming = true
        showIncomingOverlay()
        return false
    }

    private fun setStatusBannerText(text: String, color: Int = themeColors.onSurfaceVariant) {
        if (!::statusText.isInitialized) return
        if (text.isEmpty()) {
            statusText.text = ""
            statusText.visibility = View.GONE
        } else {
            statusText.text = text
            statusText.setTextColor(color)
            statusText.visibility = View.VISIBLE
        }
    }

    private fun updateUI(call: Call, state: Int) {
        if (GlyphInCallService.isRingingState(state) && boundCall !== call) {
            if (GlyphInCallService.instance?.hasOtherLiveCall(call) == true) return
            presentIncomingCall(call)
            return
        }
        if (boundCall != null && boundCall !== call) {
            // A stale callback from a call we already left must not reset the
            // timer of the call now on screen.
            if (state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING) {
                val service = GlyphInCallService.instance
                val ongoing = service?.liveCalls()?.firstOrNull {
                    it !== call && !GlyphInCallService.isRingingState(it.state)
                }
                if (ongoing != null) {
                    bindToCurrentCall(ongoing)
                    return
                }
                val waiting = service?.ringingCall()
                if (waiting != null && waiting !== call) {
                    presentIncomingCall(waiting)
                    return
                }
                val current = GlyphInCallService.currentCall
                if (current != null && current !== call) bindToCurrentCall(current)
            }
            return
        }
        when (state) {
            Call.STATE_SELECT_PHONE_ACCOUNT -> {
                handler.removeCallbacks(finishRunnable)
                isIncoming = false
                hideIncomingOverlay()
                setStatusBannerText(getString(R.string.in_call_select_sim))
                isCallActive = false
                showNativeSimPicker()
            }
            Call.STATE_CONNECTING, Call.STATE_DIALING -> {
                handler.removeCallbacks(finishRunnable)
                isIncoming = false
                hideIncomingOverlay()
                setStatusBannerText(getString(R.string.in_call_calling))
                isCallActive = false
            }
            Call.STATE_RINGING -> {
                handler.removeCallbacks(finishRunnable)
                dismissActiveDialog()
                if (isKeypadVisible) {
                    isKeypadVisible = false
                    keypadContainer.visibility = View.GONE
                }
                if (showRingingUi(call)) return
            }
            Call.STATE_HOLDING -> {
                handler.removeCallbacks(finishRunnable)
                setStatusBannerText(getString(R.string.in_call_on_hold), Color.parseColor("#F9AB00"))
                isCallActive = true
                isIncoming = false
                hideIncomingOverlay()
            }
            Call.STATE_ACTIVE -> {
                handler.removeCallbacks(finishRunnable)
                setStatusBannerText("")
                isCallActive = true
                isIncoming = false
                hideIncomingOverlay()
            }
            Call.STATE_DISCONNECTED, Call.STATE_DISCONNECTING -> {
                val service = GlyphInCallService.instance
                val ongoing = service?.liveCalls()?.firstOrNull {
                    it !== call && !GlyphInCallService.isRingingState(it.state)
                }
                if (ongoing != null) {
                    bindToCurrentCall(ongoing)
                    return
                }
                val waiting = service?.ringingCall()
                if (waiting != null && waiting !== call) {
                    presentIncomingCall(waiting)
                    return
                }
                val replacement = service?.liveCalls()?.firstOrNull { it !== call }
                if (replacement != null) {
                    bindToCurrentCall(replacement)
                    return
                }
                val activeCurrentCall = GlyphInCallService.currentCall
                if (activeCurrentCall != null && activeCurrentCall !== call) {
                    bindToCurrentCall(activeCurrentCall)
                    return
                }
                if (incomingOverlay.visibility != View.VISIBLE) {
                    isIncoming = false
                    hideIncomingOverlay()
                } else {
                    isIncoming = false
                    (btnDeclineLayout?.background as? GradientDrawable)?.setColor(Color.parseColor("#49454f"))
                    (btnDeclineLayout?.getChildAt(0) as? ImageView)?.setColorFilter(Color.parseColor("#938F99"))
                    (btnAnswerLayout?.background as? GradientDrawable)?.setColor(Color.parseColor("#49454f"))
                    (btnAnswerLayout?.getChildAt(0) as? ImageView)?.setColorFilter(Color.parseColor("#938F99"))
                }
                setStatusBannerText(
                    if (isChangingSim) getString(R.string.in_call_switching_sim)
                    else getString(R.string.in_call_call_ended)
                )
                isCallActive = false
                handler.removeCallbacks(finishRunnable)
                val stillUp = service?.liveCalls()?.any { it !== call } == true
                if (!isChangingSim && !stillUp && GlyphInCallService.currentCall == null) {
                    dismissActiveDialog()
                    handler.postDelayed({
                        if (!isChangingSim && GlyphInCallService.instance?.liveCalls().isNullOrEmpty()) {
                            finish()
                        }
                    }, 1200)
                }
            }
            else -> if (GlyphInCallService.isRingingState(state) && showRingingUi(call)) return
        }
        syncCallTimer(call, state)
        applyCallDisplayPrivacy(state)
        updateControlStates()
        updateSecondaryCallBanner()
        updateConferenceUi()
        syncVideoCallState()
        if (isIncoming) {
            updateIncomingMultiCallUi()
        }
        updateProximityWakeLock(state)
    }

    private fun ensureCallUiOverKeyguard() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON,
            )
        }
    }

    private fun wakeScreenForIncoming() {
        ensureCallUiOverKeyguard()
        try {
            val pm = getSystemService(POWER_SERVICE) as PowerManager
            @Suppress("DEPRECATION")
            val wake = pm.newWakeLock(
                PowerManager.SCREEN_BRIGHT_WAKE_LOCK or PowerManager.ACQUIRE_CAUSES_WAKEUP,
                "NothingDialer:IncomingCall"
            )
            wake.acquire(4_000L)
        } catch (e: Exception) {
            Log.w(TAG, "Failed to wake screen for incoming call", e)
        }
    }

    private fun showNativeSimPicker() {
        val call = boundCall ?: GlyphInCallService.currentCall ?: return
        val tm = getSystemService(TELECOM_SERVICE) as TelecomManager
        val accounts: List<PhoneAccountHandle> = tm.callCapablePhoneAccounts
        if (accounts.isEmpty()) {
            call.disconnect()
            if (!GlyphInCallService.hasOtherLiveCalls(excluding = call)) finish()
            return
        }
        if (accounts.size == 1) {
            call.phoneAccountSelected(accounts[0], false)
            return
        }

        val labels = accounts.mapIndexed { index, account ->
            try {
                tm.getPhoneAccount(account)?.label?.toString()
                    ?: getString(R.string.in_call_sim_slot, index + 1)
            } catch (_: Exception) {
                getString(R.string.in_call_sim_slot, index + 1)
            }
        }

        simSheetCancelsCallOnDismiss = true
        showStyledSimSheet(getString(R.string.in_call_choose_sim), labels, call) { which ->
            call.phoneAccountSelected(accounts[which], false)
            selectedSimLabel = labels[which]
            applyCallDisplayPrivacy(call.state)
        }
    }

    private fun formatSimLabel(simName: String): android.text.Spanned {
        return android.text.Html.fromHtml(
            getString(R.string.in_call_calling_via_html, simName),
            android.text.Html.FROM_HTML_MODE_LEGACY
        )
    }

    // ── Change SIM ────────────────────────────────────────────────────────────

    private fun changeSim() {
        val call = boundCall ?: GlyphInCallService.currentCall ?: return
        if (GlyphInCallService.getTopLevelCalls().size > 1) return
        val handle = call.details?.handle
        val number = handle?.schemeSpecificPart ?: return

        val tm = getSystemService(TELECOM_SERVICE) as TelecomManager
        val accounts: List<PhoneAccountHandle> = tm.callCapablePhoneAccounts
        if (accounts.size < 2) return

        val labels = accounts.mapIndexed { index, account ->
            try {
                tm.getPhoneAccount(account)?.label?.toString()
                    ?: getString(R.string.in_call_sim_slot, index + 1)
            } catch (_: Exception) {
                getString(R.string.in_call_sim_slot, index + 1)
            }
        }

        simSheetCancelsCallOnDismiss = false
        showStyledSimSheet(getString(R.string.in_call_change_sim), labels, call) { which ->
            isChangingSim = true
            setStatusBannerText(getString(R.string.in_call_switching_sim))
            call.disconnect()
            finish()
            simSwitchHandler.postDelayed({
                val uri = TelUris.fromNumber(number)
                val extras = Bundle().apply {
                    putParcelable(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, accounts[which])
                }
                try {
                    tm.placeCall(uri, extras)
                } catch (e: SecurityException) {
                    Log.e(TAG, "Failed to redial on new SIM", e)
                }
            }, 500)
        }
    }

    private fun showStyledSimSheet(
        title: String,
        labels: List<String>,
        targetCall: Call?,
        onSelect: (Int) -> Unit,
    ) {
        dismissActiveDialog()
        val dialog = Dialog(this)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        activeDialog = dialog

        val sheet = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                setColor(themeColors.background)
                cornerRadii = floatArrayOf(dp(28).toFloat(), dp(28).toFloat(), dp(28).toFloat(), dp(28).toFloat(), 0f, 0f, 0f, 0f)
            }
        }

        sheet.addView(View(this).apply {
            background = GradientDrawable().apply { setColor(Color.parseColor("#49454F")); cornerRadius = dp(2).toFloat() }
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(4)).apply {
                gravity = Gravity.CENTER_HORIZONTAL; topMargin = dp(16); bottomMargin = dp(8)
            }
        })

        sheet.addView(TextView(this).apply {
            text = title
            setTextColor(themeColors.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 24f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.pageTitle)
            setPadding(dp(24), dp(16), dp(24), dp(8))
        })

        for (i in labels.indices) {
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
                isClickable = true; isFocusable = true
                setPadding(dp(24), dp(16), dp(24), dp(16))

                setOnClickListener {
                    simSheetCancelsCallOnDismiss = false
                    dialog.dismiss()
                    onSelect(i)
                }
            }

            val resolved = SimIconColors.resolve(
                this,
                i,
                !themeColors.isLight,
                themeColors.onSurfaceVariant,
            )
            val iconContainer = FrameLayout(this).apply {
                layoutParams = LinearLayout.LayoutParams(dp(40), dp(40)).apply { marginEnd = dp(16) }
            }
            val simIcon = ImageView(this).apply {
                setImageResource(R.drawable.ic_sim_card)
                layoutParams = FrameLayout.LayoutParams(dp(20), dp(20)).apply { gravity = Gravity.CENTER }
            }
            SimIconColors.applySimRowIcon(iconContainer, simIcon, resolved, strokeDp = 2)
            iconContainer.addView(simIcon)
            row.addView(iconContainer)

            val textCol = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
            textCol.addView(TextView(this).apply {
                text = labels[i]
                setTextColor(themeColors.onSurface)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
                DialerTypefaces.apply(this, DialerTypefaces.Role.button)
            })
            textCol.addView(TextView(this).apply {
                text = getString(R.string.in_call_sim_slot, i + 1)
                setTextColor(themeColors.onSurfaceVariant)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            })
            row.addView(textCol)

            sheet.addView(row)
        }

        sheet.addView(View(this).apply {
            layoutParams = LinearLayout.LayoutParams(0, dp(16))
        })

        dialog.setContentView(sheet)
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.BOTTOM); setBackgroundDrawableResource(android.R.color.transparent)
            attributes = attributes.also { it.windowAnimations = android.R.style.Animation_InputMethod }
        }
        dialog.setCancelable(true)
        dialog.setOnCancelListener {
            if (simSheetCancelsCallOnDismiss) {
                simSheetCancelsCallOnDismiss = false
                targetCall?.disconnect()
                if (!GlyphInCallService.hasOtherLiveCalls(excluding = targetCall)) {
                    finish()
                }
            }
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        if (!isFinishing && !isDestroyed) {
            dialog.show()
        }
    }

    private fun dismissActiveDialog() {
        try {
            activeDialog?.dismiss()
        } catch (_: Exception) {
        }
        activeDialog = null
    }

    // ── Call Controls ─────────────────────────────────────────────────────────

    private fun toggleMute() {
        isMuted = !isMuted
        GlyphInCallService.instance?.setMuted(isMuted)
        updateControlStates()
    }

    private fun toggleHold() {
        val call = boundCall ?: GlyphInCallService.currentCall ?: return
        when (call.state) {
            Call.STATE_HOLDING -> call.unhold()
            Call.STATE_ACTIVE -> {
                if (call.details?.can(Call.Details.CAPABILITY_HOLD) == true) {
                    call.hold()
                }
            }
        }
    }

    private fun onContextActionClicked() {
        val call = boundCall ?: GlyphInCallService.currentCall ?: return
        val secondary = getSecondaryCall()
        if (secondary != null) {
            if (GlyphInCallService.canMergeCalls(call, secondary)) {
                GlyphInCallService.mergeCalls(call, secondary)
            } else if (GlyphInCallService.canSwapCalls(call, secondary)) {
                GlyphInCallService.swapCalls(call, secondary)
            }
        } else if (call.details?.can(Call.Details.CAPABILITY_SWAP_CONFERENCE) == true) {
            call.swapConference()
        } else if (canAddCallNow()) {
            launchAddCallDialpad()
        }
    }

    private fun canAddCallNow(): Boolean {
        val call = boundCall ?: return false
        val state = call.state
        if (state != Call.STATE_ACTIVE && state != Call.STATE_HOLDING) return false
        return GlyphInCallService.instance?.canAddAnotherCall()
            ?: (GlyphInCallService.getTopLevelCalls().size < 2)
    }

    private fun showAudioPicker() {
        val audioState = GlyphInCallService.latestAudioState ?: GlyphInCallService.instance?.callAudioState
        val supported = audioState?.supportedRouteMask ?: CallAudioState.ROUTE_EARPIECE
        val hasBluetooth = (supported and CallAudioState.ROUTE_BLUETOOTH) != 0

        if (!hasBluetooth) {
            val nextRoute = when (currentRoute) {
                CallAudioState.ROUTE_EARPIECE -> CallAudioState.ROUTE_SPEAKER
                else -> CallAudioState.ROUTE_EARPIECE
            }
            applyAudioRoute(nextRoute)
            return
        }

        dismissActiveDialog()
        val dialog = Dialog(this)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        activeDialog = dialog

        val sheet = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                setColor(themeColors.surfaceContainer)
                cornerRadii = floatArrayOf(dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), 0f, 0f, 0f, 0f)
            }
            setPadding(dp(24), dp(16), dp(24), dp(24))
        }

        sheet.addView(View(this).apply {
            background = GradientDrawable().apply { setColor(Color.parseColor("#49454F")); cornerRadius = dp(2).toFloat() }
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(4)).apply { gravity = Gravity.CENTER_HORIZONTAL; bottomMargin = dp(20) }
        })

        fun option(label: String, route: Int) {
            val isSelected = currentRoute == route
            sheet.addView(TextView(this).apply {
                text = if (isSelected) getString(R.string.in_call_audio_route_current, label) else label
                setTextColor(if (isSelected) themeColors.onSurface else themeColors.onSurfaceVariant)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
                DialerTypefaces.apply(this, DialerTypefaces.Role.button)
                setPadding(dp(20), dp(16), dp(20), dp(16))
                background = GradientDrawable().apply { setColor(themeColors.surfaceContainerHigh); cornerRadius = dp(12).toFloat() }
                layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { bottomMargin = dp(8) }
                setOnClickListener {
                    applyAudioRoute(route)
                    dialog.dismiss()
                }
            })
        }

        option(getString(R.string.in_call_phone), CallAudioState.ROUTE_EARPIECE)
        option(getString(R.string.in_call_speaker), CallAudioState.ROUTE_SPEAKER)
        option(getString(R.string.in_call_bluetooth), CallAudioState.ROUTE_BLUETOOTH)

        dialog.setContentView(sheet)
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.BOTTOM); setBackgroundDrawableResource(android.R.color.transparent)
            attributes = attributes.also { it.windowAnimations = android.R.style.Animation_InputMethod }
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        if (!isFinishing && !isDestroyed) {
            dialog.show()
        }
    }

    private fun applyAudioRoute(route: Int) {
        currentRoute = route
        GlyphInCallService.instance?.setAudioRoute(route)
        updateControlStates()
        val call = boundCall ?: GlyphInCallService.currentCall
        if (call != null) updateProximityWakeLock(call.state)
    }

    private fun updateSpeakerButtonUi() {
        when (currentRoute) {
            CallAudioState.ROUTE_BLUETOOTH -> {
                speakerIcon.setImageResource(R.drawable.ic_bluetooth)
                speakerLabel.text = getString(R.string.in_call_bluetooth)
            }
            else -> {
                speakerIcon.setImageResource(R.drawable.ic_volume_up)
                speakerLabel.text = getString(R.string.in_call_speaker)
            }
        }
    }

    private fun sendDtmf(digit: Char) {
        val call = boundCall ?: GlyphInCallService.currentCall ?: return
        call.playDtmfTone(digit)
        call.stopDtmfTone()
        dtmfBuffer.append(digit)
        dtmfDisplay?.text = dtmfBuffer.toString()
    }

    private fun hangUp() {
        (boundCall ?: GlyphInCallService.currentCall)?.disconnect()
    }

    private fun updateControlStates() {
        if (!::muteBtn.isInitialized) return
        val onBg = if (themeColors.isLight) themeColors.onSurface else Color.WHITE
        val offBg = themeColors.surfaceContainer
        val onIcon = if (themeColors.isLight) themeColors.background else Color.parseColor("#141218")
        val offIcon = themeColors.onSurface

        fun setState(
            btn: LinearLayout,
            icon: ImageView,
            label: TextView,
            active: Boolean,
            enabled: Boolean = true,
        ) {
            (btn.background as GradientDrawable).setColor(if (active) onBg else offBg)
            icon.setColorFilter(if (active) onIcon else offIcon)
            btn.isEnabled = enabled
            btn.isClickable = enabled
            val alpha = if (enabled) 1f else 0.38f
            btn.alpha = alpha
            label.alpha = alpha
        }

        val call = boundCall
        val state = call?.state ?: Call.STATE_DISCONNECTED
        val isEnded = state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING

        setState(muteBtn, muteIcon, muteLabel, isMuted, enabled = !isEnded)
        setState(
            speakerBtn,
            speakerIcon,
            speakerLabel,
            currentRoute != CallAudioState.ROUTE_EARPIECE,
            enabled = !isEnded,
        )
        setState(
            keypadBtn,
            keypadIcon,
            keypadLabel,
            isKeypadVisible,
            enabled = !isEnded && state != Call.STATE_RINGING && state != Call.STATE_SELECT_PHONE_ACCOUNT,
        )
        updateSpeakerButtonUi()

        val isHeld = state == Call.STATE_HOLDING
        val canHold = state == Call.STATE_ACTIVE && (call?.details?.can(Call.Details.CAPABILITY_HOLD) == true)
        holdIcon.setImageResource(if (isHeld) R.drawable.ic_play_arrow else R.drawable.ic_pause)
        holdLabel.text = getString(if (isHeld) R.string.in_call_unhold else R.string.in_call_hold)
        setState(holdBtn, holdIcon, holdLabel, active = isHeld, enabled = !isEnded && (isHeld || canHold))

        val secondary = getSecondaryCall()
        if (secondary != null) {
            if (GlyphInCallService.canMergeCalls(call, secondary)) {
                contextActionIcon.setImageResource(R.drawable.ic_call_merge)
                contextActionLabel.text = getString(R.string.in_call_merge)
                setState(contextActionBtn, contextActionIcon, contextActionLabel, active = false, enabled = !isEnded)
            } else {
                contextActionIcon.setImageResource(R.drawable.ic_swap_calls)
                contextActionLabel.text = getString(R.string.in_call_swap)
                val swappable = GlyphInCallService.canSwapCalls(call, secondary)
                setState(contextActionBtn, contextActionIcon, contextActionLabel, active = false, enabled = !isEnded && swappable)
            }
        } else if (call?.details?.can(Call.Details.CAPABILITY_SWAP_CONFERENCE) == true) {
            contextActionIcon.setImageResource(R.drawable.ic_swap_calls)
            contextActionLabel.text = getString(R.string.in_call_swap)
            setState(contextActionBtn, contextActionIcon, contextActionLabel, active = false, enabled = !isEnded)
        } else {
            contextActionIcon.setImageResource(R.drawable.ic_add_call)
            contextActionLabel.text = getString(R.string.in_call_add_call)
            setState(contextActionBtn, contextActionIcon, contextActionLabel, active = false, enabled = !isEnded && canAddCallNow())
        }

        setState(moreBtn, moreIcon, moreLabel, active = false, enabled = !isEnded)
    }

    override fun onDestroy() {
        unregisterHardwareCallKeys()
        globalLayoutListener?.let { listener ->
            if (::rootLayout.isInitialized && rootLayout.viewTreeObserver.isAlive) {
                rootLayout.viewTreeObserver.removeOnGlobalLayoutListener(listener)
            }
        }
        globalLayoutListener = null
        dismissActiveDialog()
        contactPhotoLoadGeneration++
        loadingContactPhotoKey = null
        loadedContactPhotoKey = null
        loadedContactPhoto = null
        loadedContactPhotoSyncGeneration = -1L
        isUiResumed = false
        if (activeInstance === this) activeInstance = null
        if (!isChangingConfigurations) {
            expectingUi = false
            userLeftCallUi = false
        }
        timerRunning = false
        handler.removeCallbacksAndMessages(null)
        try { boundCall?.unregisterCallback(callCallback) } catch (_: Exception) {}
        if (::videoController.isInitialized) {
            videoController.detach()
        }
        GlyphInCallService.currentCallListeners.remove(currentCallListener)
        GlyphInCallService.callsChangedListeners.remove(callsChangedListener)
        GlyphInCallService.audioStateListeners.remove(audioStateListener)
        releaseProximityWakeLock()
        GlyphInCallService.instance?.refreshForegroundNotification()
        super.onDestroy()
    }

    override fun onResume() {
        ensureCallUiOverKeyguard()
        super.onResume()
        LockscreenPopupActivity.dismissIfShowing()
        isUiResumed = true
        expectingUi = false
        userLeftCallUi = false
        MainActivity.isAppInForeground = true
        if (!GlyphInCallService.currentCallListeners.contains(currentCallListener)) {
            GlyphInCallService.currentCallListeners.add(currentCallListener)
        }
        if (!GlyphInCallService.callsChangedListeners.contains(callsChangedListener)) {
            GlyphInCallService.callsChangedListeners.add(callsChangedListener)
        }
        if (!GlyphInCallService.audioStateListeners.contains(audioStateListener)) {
            GlyphInCallService.audioStateListeners.add(audioStateListener)
        }
        currentCallListener(GlyphInCallService.currentCall)
        val latestAudio = GlyphInCallService.latestAudioState ?: GlyphInCallService.instance?.callAudioState
        if (latestAudio != null) {
            isMuted = latestAudio.isMuted
            currentRoute = latestAudio.route
            updateControlStates()
        }
        val call = boundCall ?: GlyphInCallService.currentCall
        if (call != null) {
            updateProximityWakeLock(call.state)
        }
        // Notification taps and the in-app card must open the incoming screen
        // that matches Answer method, not the ongoing-call controls.
        val ringing = GlyphInCallService.instance?.ringingCall()
        if (ringing != null && GlyphInCallService.isRingingState(ringing.state)) {
            presentIncomingCall(ringing)
        }
        syncEndCallKeepScreenOn()
        if (isIncoming) focusForVolumeAnswer()
        // Full-screen UI is up — drop the incoming CallStyle heads-up card.
        GlyphInCallService.instance?.refreshForegroundNotification()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus && ::themeColors.isInitialized) {
            applyEdgeToEdge(themeColors)
            if (::rootLayout.isInitialized) {
                ViewCompat.requestApplyInsets(rootLayout)
            }
            if (isIncoming) focusForVolumeAnswer()
        }
    }

    override fun onPause() {
        super.onPause()
        isUiResumed = false
        if (!isChangingSim) {
            MainActivity.isAppInForeground = false
        }
    }

    override fun onNewIntent(intent: Intent?) {
        super.onNewIntent(intent)
        setIntent(intent)
        userLeftCallUi = false
        val answerFromNotification = intent?.getBooleanExtra(EXTRA_ANSWER_CALL, false) == true
        val ringing = GlyphInCallService.instance?.ringingCall()
        if (!answerFromNotification &&
            ringing != null &&
            GlyphInCallService.isRingingState(ringing.state)
        ) {
            presentIncomingCall(ringing)
        } else {
            currentCallListener(GlyphInCallService.currentCall)
        }
        applyLaunchExtras(intent)
    }

    /** Notification Answer and Telecom "return to call" land here, not in another dialer. */
    private fun applyLaunchExtras(intent: Intent?) {
        if (intent == null) return
        val answer = intent.getBooleanExtra(EXTRA_ANSWER_CALL, false)
        val showDialpad = intent.getBooleanExtra(EXTRA_SHOW_IN_CALL_DIALPAD, false)
        if (!answer && !showDialpad) return
        intent.removeExtra(EXTRA_ANSWER_CALL)
        intent.removeExtra(EXTRA_SHOW_IN_CALL_DIALPAD)
        if (answer) answerCall()
        if (showDialpad && ::keypadContainer.isInitialized && !isKeypadVisible) {
            toggleKeypad()
        }
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val isVolume = event.keyCode == KeyEvent.KEYCODE_VOLUME_UP ||
            event.keyCode == KeyEvent.KEYCODE_VOLUME_DOWN
        // Nothing often delivers only the key-up while the ringtone owns the key-down.
        if (isVolume &&
            event.repeatCount == 0 &&
            (event.action == KeyEvent.ACTION_DOWN || event.action == KeyEvent.ACTION_UP) &&
            handleVolumeAnswerKey()
        ) {
            return true
        }
        if (event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 0) {
            when (event.keyCode) {
                KeyEvent.KEYCODE_POWER, KeyEvent.KEYCODE_ENDCALL -> {
                    val service = GlyphInCallService.instance
                    if (service != null && HardwareCallKeys.endWithPower(this)) {
                        HardwareCallKeys.endFromPower(service)
                        return true
                    }
                }
            }
        }
        return super.dispatchKeyEvent(event)
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        if (isVolumeAnswerKey(keyCode) && event.repeatCount == 0 && handleVolumeAnswerKey()) {
            return true
        }
        return super.onKeyDown(keyCode, event)
    }

    override fun onKeyUp(keyCode: Int, event: KeyEvent): Boolean {
        if (isVolumeAnswerKey(keyCode) && handleVolumeAnswerKey()) return true
        return super.onKeyUp(keyCode, event)
    }

    private fun isVolumeAnswerKey(keyCode: Int): Boolean =
        keyCode == KeyEvent.KEYCODE_VOLUME_UP || keyCode == KeyEvent.KEYCODE_VOLUME_DOWN

    /**
     * Answers only while a call is still incoming. A connected call keeps the
     * volume rocker for call volume.
     */
    private fun handleVolumeAnswerKey(): Boolean {
        val service = GlyphInCallService.instance ?: return false
        if (!HardwareCallKeys.answerWithVolume(this)) return false
        if (service.incomingCallForHardware() == null) return false
        HardwareCallKeys.answerFromVolume(service, fromUserKey = true)
        return true
    }

    private fun focusForVolumeAnswer() {
        val decor = window.decorView
        decor.isFocusable = true
        decor.isFocusableInTouchMode = true
        decor.requestFocus()
    }

    /**
     * Keeps the screen awake while the end-call key is on and the phone is not
     * against the ear, so a timeout is not mistaken for the power button.
     * The flag is cleared when the sensor reports near — [FLAG_KEEP_SCREEN_ON]
     * would otherwise block the proximity wake lock from blanking the screen.
     */
    private fun syncEndCallKeepScreenOn() {
        val videoKeepOn = CallVideoController.isVideoCall(boundCall)
        val hardwareKeyKeep = hasProximitySensor &&
            !proximityNear &&
            HardwareCallKeys.endWithPower(this)
        if (videoKeepOn || hardwareKeyKeep) {
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        }
    }

    private fun registerHardwareCallKeys() {
        val sensorManager = getSystemService(SENSOR_SERVICE) as SensorManager
        proximitySensorManager = sensorManager
        val sensor = sensorManager.getDefaultSensor(Sensor.TYPE_PROXIMITY)
        hasProximitySensor = sensor != null
        if (sensor != null) {
            sensorManager.registerListener(
                proximityListener,
                sensor,
                SensorManager.SENSOR_DELAY_NORMAL,
            )
        }
        if (!screenOffRegistered) {
            val filter = IntentFilter(Intent.ACTION_SCREEN_OFF)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(screenOffReceiver, filter, RECEIVER_NOT_EXPORTED)
            } else {
                registerReceiver(screenOffReceiver, filter)
            }
            screenOffRegistered = true
        }
    }

    private fun unregisterHardwareCallKeys() {
        proximitySensorManager?.unregisterListener(proximityListener)
        proximitySensorManager = null
        if (screenOffRegistered) {
            try {
                unregisterReceiver(screenOffReceiver)
            } catch (_: Exception) {
            }
            screenOffRegistered = false
        }
        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    override fun onBackPressed() {
        if (isIncoming) {
            /* ignore back during ringing */
        } else if (isKeypadVisible) {
            toggleKeypad()
        } else {
            finish()
        }
    }
    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (tryEnterVideoPip()) {
            return
        }
        // True navigation away (Home / Recents / another app) — not proximity blank.
        userLeftCallUi = true
        expectingUi = false
        GlyphInCallService.instance?.refreshForegroundNotification()
        finish()
    }

    private fun tryEnterVideoPip(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val call = boundCall ?: return false
        if (call.state != Call.STATE_ACTIVE || !CallVideoController.isVideoCall(call)) return false
        if (!packageManager.hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)) return false
        return try {
            val pw = if (::videoController.isInitialized && videoController.peerWidth > 0) {
                videoController.peerWidth
            } else {
                9
            }
            val ph = if (::videoController.isInitialized && videoController.peerHeight > 0) {
                videoController.peerHeight
            } else {
                16
            }
            // Android PiP requires aspect ratio within [1/2.39, 2.39].
            val rawRatio = pw.toFloat() / ph.toFloat()
            val aspect = when {
                rawRatio < 0.45f -> Rational(9, 20)
                rawRatio > 2.2f -> Rational(20, 9)
                else -> Rational(pw, ph)
            }
            enterPictureInPictureMode(
                PictureInPictureParams.Builder()
                    .setAspectRatio(aspect)
                    .build(),
            )
        } catch (e: Exception) {
            Log.w(TAG, "enterPictureInPictureMode failed: ${e.message}")
            false
        }
    }

    override fun onPictureInPictureModeChanged(
        isInPictureInPictureMode: Boolean,
        newConfig: Configuration,
    ) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        isInPipMode = isInPictureInPictureMode
        updateVideoUiState()
        if (::videoStageContainer.isInitialized && ::videoController.isInitialized) {
            videoStageContainer.post {
                if (!isDestroyed) {
                    updateRemoteVideoAspect(videoController.peerWidth, videoController.peerHeight)
                }
            }
        }
    }

    // ── Incoming Call Overlay ─────────────────────────────────────────────────

    private fun buildIncomingOverlay(theme: ThemeColors) {
        incomingOverlay = FrameLayout(this).apply {
            setBackgroundColor(theme.background)
            visibility = View.GONE
            isClickable = true
        }

        incomingPhotoBackgroundView = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            scaleType = ImageView.ScaleType.CENTER_CROP
            visibility = View.GONE
        }
        incomingPhotoScrimView = View(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            setBackgroundColor(
                Color.parseColor(if (theme.isLight) "#99FFFFFF" else "#99000000")
            )
            visibility = View.GONE
        }
        incomingOverlay.addView(incomingPhotoBackgroundView)
        incomingOverlay.addView(incomingPhotoScrimView)

        val content = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
        }
        incomingContent = content

        // Call-waiting ongoing call banner (shown only when another call is active/held)
        incomingOngoingBanner = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainerHigh)
                cornerRadius = dp(18).toFloat()
                setStroke(dp(1), theme.handle)
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                leftMargin = dp(20)
                rightMargin = dp(20)
                topMargin = dp(8)
                bottomMargin = dp(8)
            }
            setPadding(dp(14), dp(10), dp(14), dp(10))
        }
        incomingOngoingDot = View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#34A853"))
            }
            layoutParams = LinearLayout.LayoutParams(dp(8), dp(8)).apply { marginEnd = dp(10) }
        }
        incomingOngoingBanner.addView(incomingOngoingDot)

        val ongoingTextCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        incomingOngoingTitleText = TextView(this).apply {
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
        }
        incomingOngoingSubtitleText = TextView(this).apply {
            text = getString(R.string.in_call_current_call_will_hold)
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.secondary)
        }
        ongoingTextCol.addView(incomingOngoingTitleText)
        ongoingTextCol.addView(incomingOngoingSubtitleText)
        incomingOngoingBanner.addView(ongoingTextCol)
        content.addView(incomingOngoingBanner)

        // Scrollable top info section so call-waiting banner + long names never push controls off-screen
        val infoScroll = ScrollView(this).apply {
            isFillViewport = true
            overScrollMode = View.OVER_SCROLL_NEVER
            isVerticalScrollBarEnabled = false
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                0,
                1f,
            )
        }
        val infoBox = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(0, dp(12), 0, dp(12))
        }

        val call = GlyphInCallService.currentCall
        val info = resolveCallDisplayInfo(call)
        selectedSimLabel = call?.let { getSimLabelForCall(it) }

        val headerText = if (selectedSimLabel != null) {
            getString(R.string.in_call_call_via_from, selectedSimLabel)
        } else {
            getString(R.string.in_call_call_from)
        }

        incomingHeaderText = TextView(this).apply {
            text = android.text.Html.fromHtml(headerText, android.text.Html.FROM_HTML_MODE_LEGACY)
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
        }
        infoBox.addView(incomingHeaderText)

        val avatarSize = dp(110)
        incomingAvatarContainer = ContactAvatarFrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                setColor(theme.surfaceContainerHigh)
            }
            layoutParams = LinearLayout.LayoutParams(avatarSize, avatarSize).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                topMargin = dp(24)
            }
        }
        incomingAvatarImageView = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            scaleType = ImageView.ScaleType.CENTER_CROP
            visibility = View.GONE
        }
        incomingAvatarText = TextView(this).apply {
            text = if (info.contactName?.isNotEmpty() == true) {
                info.contactName.first().uppercase()
            } else if (info.number.isNotEmpty()) {
                info.number.first().toString()
            } else {
                "?"
            }
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 46f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
            gravity = Gravity.CENTER
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT)
        }
        incomingAvatarContainer?.addView(incomingAvatarImageView)
        incomingAvatarContainer?.addView(incomingAvatarText)
        infoBox.addView(incomingAvatarContainer)

        // Caller name. Kept so call waiting can replace whoever was on screen first.
        incomingNameText = TextView(this).apply {
            text = info.name
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 44f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.pageTitle)
            gravity = Gravity.CENTER
            maxLines = 2
            ellipsize = TextUtils.TruncateAt.END
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(16)
                leftMargin = dp(20)
                rightMargin = dp(20)
            }
        }
        infoBox.addView(incomingNameText)

        incomingNumberText = TextView(this).apply {
            text = if (info.contactName != null) getString(R.string.in_call_mobile_number, info.number) else ""
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
            gravity = Gravity.CENTER
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            visibility = if (info.contactName != null) View.VISIBLE else View.GONE
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(4)
                leftMargin = dp(24)
                rightMargin = dp(24)
            }
        }
        infoBox.addView(incomingNumberText)

        infoScroll.addView(infoBox, FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT,
            FrameLayout.LayoutParams.WRAP_CONTENT,
        ))
        content.addView(infoScroll)

        // ── Secondary Action Row (Message + optional End & Answer) ──
        val secondaryActionsRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                leftMargin = dp(16)
                rightMargin = dp(16)
                bottomMargin = dp(28)
            }
        }

        val msgButton = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(24).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, dp(46)).apply {
                marginEnd = dp(6)
                marginStart = dp(6)
            }
            setPadding(dp(18), 0, dp(20), 0)
            setOnClickListener { showQuickResponseDialog(theme) }
        }
        msgButton.addView(ImageView(this).apply {
            setImageResource(android.R.drawable.sym_action_chat)
            setColorFilter(Color.parseColor("#D0BCFF"))
            layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply { rightMargin = dp(8) }
        })
        msgButton.addView(TextView(this).apply {
            text = getString(R.string.in_call_message)
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
        })
        secondaryActionsRow.addView(msgButton)

        endAndAnswerBtn = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(24).toFloat()
                setStroke(dp(1), Color.parseColor("#EA4335"))
            }
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, dp(46)).apply {
                marginStart = dp(6)
                marginEnd = dp(6)
            }
            setPadding(dp(18), 0, dp(20), 0)
            setOnClickListener { answerWaitingAndEndCurrent() }
        }
        endAndAnswerBtn.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_handset_answer_bold)
            setColorFilter(Color.parseColor("#EA4335"))
            layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply { rightMargin = dp(8) }
        })
        endAndAnswerLabel = TextView(this).apply {
            text = getString(R.string.in_call_end_and_answer)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
        }
        endAndAnswerBtn.addView(endAndAnswerLabel)
        secondaryActionsRow.addView(endAndAnswerBtn)

        val voiceOnlyBtn = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(24).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, dp(46)).apply {
                marginStart = dp(6)
                marginEnd = dp(6)
            }
            setPadding(dp(18), 0, dp(20), 0)
            setOnClickListener { answerVoiceOnlyCall() }
        }
        voiceOnlyBtn.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_handset_answer_bold)
            setColorFilter(theme.onSurfaceVariant)
            layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply { rightMargin = dp(8) }
        })
        voiceOnlyBtn.addView(TextView(this).apply {
            text = getString(R.string.in_call_answer_voice_only)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
        })
        answerVoiceOnlyBtn = voiceOnlyBtn
        secondaryActionsRow.addView(voiceOnlyBtn)

        content.addView(secondaryActionsRow)

        val answerControls = buildIncomingAnswerControls(theme)
        incomingAnswerControls = answerControls
        content.addView(answerControls)
        appliedAnswerMethod = incomingAnswerMethod()

        incomingOverlay.addView(content, FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT
        ))
        rootLayout.addView(incomingOverlay, FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT
        ))
    }

    private fun showQuickResponseDialog(theme: ThemeColors) {
        dismissActiveDialog()
        val dialog = Dialog(this).apply {
            requestWindowFeature(Window.FEATURE_NO_TITLE)
            setContentView(LinearLayout(context).apply {
                orientation = LinearLayout.VERTICAL
                background = GradientDrawable().apply {
                    setColor(theme.surfaceContainer)
                    cornerRadius = dp(16).toFloat()
                }
                val msgs = arrayOf(
                    getString(R.string.quick_reply_in_class),
                    getString(R.string.quick_reply_call_back),
                    getString(R.string.quick_reply_call_later),
                    getString(R.string.quick_reply_in_bus),
                    getString(R.string.quick_reply_write_own),
                )
                msgs.forEachIndexed { index, msg ->
                    addView(TextView(context).apply {
                        text = msg
                        setTextColor(theme.onSurface)
                        setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f)
                        setPadding(dp(24), dp(16), dp(24), dp(16))
                        setOnClickListener {
                            val call = boundCall ?: GlyphInCallService.currentCall
                            if (index < msgs.size - 1) {
                                val target = incomingTarget()
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                                    target?.reject(Call.REJECT_REASON_DECLINED)
                                } else {
                                    @Suppress("DEPRECATION")
                                    target?.reject(true, msg)
                                }
                            } else {
                                val target = incomingTarget()
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                                    target?.reject(Call.REJECT_REASON_DECLINED)
                                } else {
                                    @Suppress("DEPRECATION")
                                    target?.reject(false, null)
                                }
                            }
                            dismiss()
                        }
                    })
                }
            })
        }
        activeDialog = dialog
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.BOTTOM)
            setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        dialog.show()
    }

    private var appliedAnswerMethod: String? = null

    private fun incomingAnswerMethod(): String =
        FlutterPrefs.getString(this, "answer_method") ?: "slide"

    /** Rebuild slide / buttons / drag controls when the setting changed. */
    private fun ensureIncomingAnswerStyle() {
        if (!::incomingContent.isInitialized) return
        val method = incomingAnswerMethod()
        if (appliedAnswerMethod == method && incomingAnswerControls != null) return
        rebuildIncomingAnswerControls()
    }

    private fun buildIncomingAnswerControls(theme: ThemeColors): View =
        when (incomingAnswerMethod()) {
            "huawei" -> buildHuaweiDragToAnswer(theme)
            "button" -> buildAnswerDeclineButtons(theme)
            else -> buildSlideToAnswer(theme)
        }

    fun rebuildIncomingAnswerControls() {
        if (!::incomingContent.isInitialized) return
        appliedAnswerMethod = incomingAnswerMethod()
        btnDeclineLayout = null
        btnAnswerLayout = null
        btnAnswerLabel = null
        incomingAnswerControls?.let { incomingContent.removeView(it) }
        val controls = buildIncomingAnswerControls(themeColors)
        incomingAnswerControls = controls
        incomingContent.addView(controls)
        updateIncomingMultiCallUi()
    }

    private fun buildSlideToAnswer(theme: ThemeColors): FrameLayout {
        val container = FrameLayout(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(88)
            ).apply { leftMargin = dp(24); rightMargin = dp(24); bottomMargin = dp(52) }
        }

        val trackBg = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(44).toFloat()
            }
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT)
        }

        trackBg.addView(TextView(this).apply {
            text = getString(R.string.in_call_decline)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
            gravity = Gravity.CENTER_VERTICAL or Gravity.START
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.MATCH_PARENT).apply {
                leftMargin = dp(32)
            }
        })

        trackBg.addView(TextView(this).apply {
            text = getString(R.string.in_call_answer)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
            gravity = Gravity.CENTER_VERTICAL or Gravity.END
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.MATCH_PARENT).apply {
                rightMargin = dp(32)
                gravity = Gravity.END
            }
        })

        container.addView(trackBg)

        val handleSize = dp(72)
        val slideHandle = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(theme.onSurface)
            }
            layoutParams = FrameLayout.LayoutParams(handleSize, handleSize).apply {
                gravity = Gravity.CENTER
            }
        }
        val phoneIcon = ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end)
            setColorFilter(if (theme.isLight) theme.background else Color.parseColor("#34A853"))
            rotation = 135f
            layoutParams = FrameLayout.LayoutParams(dp(34), dp(34)).apply { gravity = Gravity.CENTER }
        }
        slideHandle.addView(phoneIcon)
        container.addView(slideHandle)

        var startX = 0f
        var answered = false
        var isDragging = false
        container.setOnTouchListener { view, event ->
            val trackW = view.width.toFloat()
            if (trackW <= 0f) return@setOnTouchListener true
            val maxSlide = ((trackW / 2f) - (handleSize / 2f) - dp(8).toFloat()).coerceAtLeast(1f)
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    startX = event.rawX
                    answered = false
                    isDragging = true
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    if (answered || !isDragging) return@setOnTouchListener true
                    val deltaX = event.rawX - startX
                    val clamped = deltaX.coerceIn(-maxSlide, maxSlide)
                    slideHandle.translationX = clamped

                    if (clamped < -maxSlide * 0.8f) { answered = true; declineCall() }
                    if (clamped > maxSlide * 0.8f) { answered = true; answerCall() }
                    true
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    isDragging = false
                    if (!answered) {
                        slideHandle.animate().translationX(0f).setDuration(200).start()
                    }
                    true
                }
                else -> false
            }
        }

        return container
    }

    private fun buildHuaweiDragToAnswer(theme: ThemeColors): FrameLayout {
        val endpointSize = dp(60)
        val handleSize = dp(76)
        val endpointInset = dp(24)
        val trackHeight = dp(96)
        val snapThreshold = dp(24).toFloat()
        val handleStrokeColor = if (theme.isLight) theme.onSurface else Color.WHITE

        val track = FrameLayout(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                trackHeight
            ).apply { leftMargin = dp(24); rightMargin = dp(24); bottomMargin = dp(52) }
        }

        val endpointOuter = endpointInset + endpointSize / 2f + dp(10)

        val guideLines = HuaweiOutwardGuideLinesView(this).apply {
            setDotColor(handleStrokeColor)
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
            setGapFromCenter(handleSize / 2f + dp(32))
            setGapFromEdge(endpointOuter)
        }

        val declineTarget = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#EA4335"))
            }
            layoutParams = FrameLayout.LayoutParams(
                endpointSize,
                endpointSize,
                Gravity.START or Gravity.CENTER_VERTICAL
            ).apply { leftMargin = endpointInset }
        }
        declineTarget.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end)
            setColorFilter(Color.WHITE)
            scaleType = ImageView.ScaleType.FIT_CENTER
            layoutParams = FrameLayout.LayoutParams(dp(30), dp(30), Gravity.CENTER)
        })

        val answerTarget = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#34A853"))
            }
            layoutParams = FrameLayout.LayoutParams(
                endpointSize,
                endpointSize,
                Gravity.END or Gravity.CENTER_VERTICAL
            ).apply { rightMargin = endpointInset }
        }
        answerTarget.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end)
            setColorFilter(Color.WHITE)
            rotation = 135f
            scaleType = ImageView.ScaleType.FIT_CENTER
            layoutParams = FrameLayout.LayoutParams(dp(30), dp(30), Gravity.CENTER)
        })

        val dragHandle = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.TRANSPARENT)
                setStroke(dp(2), handleStrokeColor)
            }
            layoutParams = FrameLayout.LayoutParams(handleSize, handleSize, Gravity.CENTER)
            elevation = dp(4).toFloat()
        }

        track.addView(guideLines)
        track.addView(declineTarget)
        track.addView(answerTarget)
        track.addView(dragHandle)

        track.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
            override fun onViewAttachedToWindow(v: View) {
                guideLines.start()
            }
            override fun onViewDetachedFromWindow(v: View) {
                guideLines.stop()
            }
        })

        var answered = false
        var touchStartRawX = 0f
        var translationAtDown = 0f

        dragHandle.setOnTouchListener { view, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    touchStartRawX = event.rawX
                    translationAtDown = view.translationX
                    answered = false
                    guideLines.pause()
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    if (answered) return@setOnTouchListener true
                    val trackW = track.width.toFloat()
                    if (trackW <= 0f) return@setOnTouchListener true
                    val endpointCenterInset = endpointInset + endpointSize / 2f
                    val txMin = endpointCenterInset - trackW / 2f
                    val txMax = trackW / 2f - endpointCenterInset
                    val delta = event.rawX - touchStartRawX
                    view.translationX = (translationAtDown + delta).coerceIn(txMin, txMax)
                    true
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    if (answered) return@setOnTouchListener true
                    val trackW = track.width.toFloat()
                    if (trackW <= 0f) return@setOnTouchListener true
                    val handleCenterX = trackW / 2f + view.translationX
                    val endpointCenterInset = endpointInset + endpointSize / 2f
                    val leftCenter = endpointCenterInset
                    val rightCenter = trackW - endpointCenterInset
                    when {
                        kotlin.math.abs(handleCenterX - rightCenter) <= snapThreshold -> {
                            answered = true
                            guideLines.stop()
                            answerCall()
                        }
                        kotlin.math.abs(handleCenterX - leftCenter) <= snapThreshold -> {
                            answered = true
                            guideLines.stop()
                            declineCall()
                        }
                        else -> {
                            view.animate().translationX(0f).setDuration(200).start()
                            guideLines.resume()
                        }
                    }
                    true
                }
                else -> false
            }
        }

        return track
    }

    private class HuaweiOutwardGuideLinesView(context: Context) : View(context) {
        private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.FILL
        }
        private var phase = 0f
        private var gapFromCenter = 0f
        private var gapFromEdge = 0f
        private var dotRadius = 0f
        private var dotSpacing = 0f
        private var animator: ValueAnimator? = null

        init {
            val dm = resources.displayMetrics
            dotRadius = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, 2.5f, dm)
            dotSpacing = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, 10f, dm)
        }

        fun setDotColor(color: Int) {
            paint.color = color
        }

        fun setGapFromCenter(px: Float) {
            gapFromCenter = px
        }

        fun setGapFromEdge(px: Float) {
            gapFromEdge = px
        }

        fun start() {
            if (animator?.isRunning == true) return
            animator = ValueAnimator.ofFloat(0f, 1f).apply {
                duration = 2800L
                repeatCount = ValueAnimator.INFINITE
                interpolator = LinearInterpolator()
                addUpdateListener {
                    phase = it.animatedValue as Float
                    invalidate()
                }
                start()
            }
        }

        fun pause() {
            animator?.pause()
            visibility = INVISIBLE
        }

        fun resume() {
            visibility = VISIBLE
            val a = animator
            if (a == null) start() else a.resume()
        }

        fun stop() {
            animator?.cancel()
            animator = null
            visibility = INVISIBLE
        }

        override fun onDetachedFromWindow() {
            stop()
            super.onDetachedFromWindow()
        }

        override fun onDraw(canvas: Canvas) {
            val w = width.toFloat()
            val h = height.toFloat()
            if (w <= 0f || h <= 0f) return

            val cy = h / 2f
            val centerX = w / 2f
            val minGap = dotSpacing * 0.5f

            fun drawSide(toLeft: Boolean) {
                val inner = if (toLeft) centerX - gapFromCenter else centerX + gapFromCenter
                val outer = if (toLeft) gapFromEdge else w - gapFromEdge
                val span = if (toLeft) inner - outer else outer - inner
                if (span <= minGap) return

                val dotCount = (span / dotSpacing).toInt().coerceAtLeast(2)
                val travelOffset = phase * span * 0.85f
                val twoPi = (2f * kotlin.math.PI).toFloat()
                for (i in 0 until dotCount) {
                    val along = (i * dotSpacing + travelOffset) % span
                    val x = if (toLeft) inner - along else inner + along
                    val norm = along / span
                    val shimmer = 0.5f + 0.5f * kotlin.math.cos(
                        twoPi * (phase * 0.9f + norm * 0.55f)
                    )
                    val alpha = 0.26f + 0.54f * shimmer
                    paint.alpha = (alpha * 255).toInt().coerceIn(0, 255)
                    canvas.drawCircle(x, cy, dotRadius, paint)
                }
            }

            drawSide(toLeft = true)
            drawSide(toLeft = false)
        }
    }

    private fun buildAnswerDeclineButtons(theme: ThemeColors): LinearLayout {
        val row = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = dp(52) }
        }

        val declineCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        val decIcon = ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end); setColorFilter(Color.WHITE)
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(32))
        }
        val decBtn = LinearLayout(this).apply {
            background = GradientDrawable().apply { shape = GradientDrawable.OVAL; setColor(Color.parseColor("#EA4335")) }
            gravity = Gravity.CENTER; addView(decIcon)
            layoutParams = LinearLayout.LayoutParams(dp(80), dp(80))
            setOnClickListener { declineCall() }
        }
        btnDeclineLayout = decBtn
        declineCol.addView(decBtn)
        declineCol.addView(TextView(this).apply {
            text = getString(R.string.in_call_decline); setTextColor(Color.parseColor("#EA4335"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f); gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { topMargin = dp(10) }
        })
        row.addView(declineCol)

        val answerCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        val ansIcon = ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end); setColorFilter(Color.WHITE)
            rotation = 135f
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(32))
        }
        val ansBtn = LinearLayout(this).apply {
            background = GradientDrawable().apply { shape = GradientDrawable.OVAL; setColor(Color.parseColor("#34A853")) }
            gravity = Gravity.CENTER; addView(ansIcon)
            layoutParams = LinearLayout.LayoutParams(dp(80), dp(80))
            setOnClickListener { answerCall() }
        }
        btnAnswerLayout = ansBtn
        answerCol.addView(ansBtn)
        val ansLbl = TextView(this).apply {
            text = getString(R.string.in_call_answer); setTextColor(Color.parseColor("#34A853"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f); gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { topMargin = dp(10) }
        }
        btnAnswerLabel = ansLbl
        answerCol.addView(ansLbl)
        row.addView(answerCol)

        return row
    }

    private fun showIncomingOverlay() {
        if (::incomingOverlay.isInitialized) {
            // Rebuild answer controls cleanly so handles are reset from any previous ringing call.
            rebuildIncomingAnswerControls()
            applyCallDisplayPrivacy(Call.STATE_RINGING)
            incomingOverlay.bringToFront()
            updateIncomingMultiCallUi()
            incomingOverlay.visibility = View.VISIBLE
            incomingUiVisible = true
            focusForVolumeAnswer()
            GlyphInCallService.instance?.refreshForegroundNotification()
        }
    }

    private fun hideIncomingOverlay() {
        if (::incomingOverlay.isInitialized) incomingOverlay.visibility = View.GONE
        incomingUiVisible = false
    }

    private fun answerCall() {
        val target = incomingTarget()
        if (CallVideoController.isVideoCall(target) && !CallVideoController.hasCameraPermission(this)) {
            pendingAnswerVideoAfterCameraPerm = true
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.CAMERA),
                REQUEST_CAMERA_PERMISSION,
            )
            return
        }
        val service = GlyphInCallService.instance
        if (service != null) {
            service.answerCall(target)
        } else {
            val videoState = if (CallVideoController.isVideoCall(target) && CallVideoController.hasCameraPermission(this)) {
                VideoProfile.STATE_BIDIRECTIONAL
            } else {
                VideoProfile.STATE_AUDIO_ONLY
            }
            target?.answer(videoState)
        }
    }

    private fun answerVoiceOnlyCall() {
        val target = incomingTarget() ?: return
        val service = GlyphInCallService.instance
        if (service != null) {
            service.answerCall(target, VideoProfile.STATE_AUDIO_ONLY)
        } else {
            target.answer(VideoProfile.STATE_AUDIO_ONLY)
        }
    }

    private fun answerWaitingAndEndCurrent() {
        val ringing = incomingTarget() ?: return
        val videoState = if (CallVideoController.isVideoCall(ringing) && CallVideoController.hasCameraPermission(this)) {
            VideoProfile.STATE_BIDIRECTIONAL
        } else {
            VideoProfile.STATE_AUDIO_ONLY
        }
        GlyphInCallService.instance?.answerWaitingAndEndCurrent(ringing, videoState)
            ?: ringing.answer(videoState)
    }

    private fun declineCall() {
        val service = GlyphInCallService.instance
        if (service != null) {
            service.rejectCall(incomingTarget())
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            incomingTarget()?.reject(Call.REJECT_REASON_DECLINED)
        } else {
            @Suppress("DEPRECATION")
            incomingTarget()?.reject(false, null)
        }
    }

    // ── Keypad toggle ────────────────────────────────────────────────────────

    private fun toggleKeypad() {
        isKeypadVisible = !isKeypadVisible
        keypadContainer.visibility = if (isKeypadVisible) View.VISIBLE else View.GONE
        if (isKeypadVisible && videoControlsHidden) {
            videoControlsHidden = false
            updateVideoUiState()
        }
        updateKeypadBottomMargin()
        updateControlStates()
        updateVideoUiState()
    }

    private fun updateKeypadBottomMargin() {
        if (!::keypadContainer.isInitialized || !::bottomControlsContainer.isInitialized) return
        val lp = keypadContainer.layoutParams as? FrameLayout.LayoutParams ?: return
        val bottomHeight = bottomControlsContainer.height
        val targetMargin = if (bottomHeight > 0) {
            bottomHeight + lastBottomInset + dp(10)
        } else {
            dp(296)
        }
        if (lp.bottomMargin != targetMargin) {
            lp.bottomMargin = targetMargin
            keypadContainer.layoutParams = lp
        }
    }

    private fun buildKeypadSection(theme: ThemeColors): LinearLayout {
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            visibility = View.GONE
            isClickable = true
            background = GradientDrawable().apply {
                setColor(theme.background)
                cornerRadii = floatArrayOf(
                    dp(32).toFloat(), dp(32).toFloat(),
                    dp(32).toFloat(), dp(32).toFloat(),
                    dp(24).toFloat(), dp(24).toFloat(),
                    dp(24).toFloat(), dp(24).toFloat(),
                )
                setStroke(dp(1), theme.handle)
            }
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                gravity = Gravity.BOTTOM
                leftMargin = dp(8)
                rightMargin = dp(8)
                bottomMargin = dp(296)
            }
            setPadding(dp(16), dp(12), dp(16), dp(12))
        }

        val topBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { bottomMargin = dp(10) }
        }

        val closeBtn = TextView(this).apply {
            text = "✕"
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 22f)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(dp(44), dp(44))
            setOnClickListener { toggleKeypad() }
        }
        topBar.addView(closeBtn)

        val dtmfTv = TextView(this).apply {
            text = ""
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 22f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.dialKey)
            gravity = Gravity.END or Gravity.CENTER_VERTICAL
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.START
            layoutParams = LinearLayout.LayoutParams(0, dp(44), 1f).apply {
                marginStart = dp(12)
                marginEnd = dp(8)
            }
        }
        dtmfDisplay = dtmfTv
        topBar.addView(dtmfTv)
        container.addView(topBar)

        val keysInfo = listOf(
            listOf("1" to "oo", "2" to "ABC", "3" to "DEF"),
            listOf("4" to "GHI", "5" to "JKL", "6" to "MNO"),
            listOf("7" to "PQRS", "8" to "TUV", "9" to "WXYZ"),
            listOf("*" to "", "0" to "+", "#" to "")
        )

        // Phone keypads stay LTR worldwide — do not mirror in RTL locales.
        val keysContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutDirection = View.LAYOUT_DIRECTION_LTR
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
        }

        for (row in keysInfo) {
            val rowLayout = LinearLayout(this@InCallActivity).apply {
                orientation = LinearLayout.HORIZONTAL
                layoutDirection = View.LAYOUT_DIRECTION_LTR
                layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
            }
            for ((key, sub) in row) {
                val keyBtn = LinearLayout(this@InCallActivity).apply {
                    orientation = LinearLayout.VERTICAL
                    gravity = Gravity.CENTER
                    background = GradientDrawable().apply {
                        shape = GradientDrawable.RECTANGLE
                        cornerRadius = dp(32).toFloat()
                        setColor(theme.surfaceContainer)
                    }
                    layoutParams = LinearLayout.LayoutParams(0, dp(60), 1f).apply {
                        setMargins(dp(5), dp(5), dp(5), dp(5))
                    }

                    addView(TextView(this@InCallActivity).apply {
                        text = key; setTextColor(theme.onSurface)
                        setTextSize(TypedValue.COMPLEX_UNIT_SP, 26f)
                        DialerTypefaces.apply(this, DialerTypefaces.Role.dialKey)
                        gravity = Gravity.CENTER
                    })
                    if (sub.isNotEmpty()) {
                        addView(TextView(this@InCallActivity).apply {
                            text = sub; setTextColor(theme.onSurfaceVariant)
                            setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f)
                            letterSpacing = 0.05f
                            gravity = Gravity.CENTER
                        })
                    }
                    setOnClickListener { sendDtmf(key[0]) }
                }
                rowLayout.addView(keyBtn)
            }
            keysContainer.addView(rowLayout)
        }

        container.addView(keysContainer)
        return container
    }

    // ── Build UI ──────────────────────────────────────────────────────────────

    private fun buildUI(theme: ThemeColors) {
        rootLayout = FrameLayout(this).apply {
            setBackgroundColor(theme.background)
            layoutDirection = View.LAYOUT_DIRECTION_LTR
        }

        callPhotoBackgroundView = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            scaleType = ImageView.ScaleType.CENTER_CROP
            visibility = View.GONE
        }
        callPhotoScrimView = View(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            setBackgroundColor(
                Color.parseColor(if (theme.isLight) "#99FFFFFF" else "#99000000")
            )
            visibility = View.GONE
        }
        rootLayout.addView(callPhotoBackgroundView)
        rootLayout.addView(callPhotoScrimView)

        buildVideoStage(theme)

        mainContent = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
        }

        // ── Secondary Call Card (visible only when a 2nd call exists) ──
        secondaryCallBanner = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainerHigh)
                cornerRadius = dp(20).toFloat()
                setStroke(dp(1), theme.handle)
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                leftMargin = dp(16)
                rightMargin = dp(16)
                topMargin = dp(8)
                bottomMargin = dp(4)
            }
            setPadding(dp(14), dp(10), dp(12), dp(10))
        }

        secondaryStatusDot = View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#F9AB00"))
            }
            layoutParams = LinearLayout.LayoutParams(dp(8), dp(8)).apply { marginEnd = dp(10) }
        }
        secondaryCallBanner.addView(secondaryStatusDot)

        secondaryTextCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f).apply {
                marginEnd = dp(8)
            }
            setOnClickListener {
                val sec = getSecondaryCall() ?: return@setOnClickListener
                if (GlyphInCallService.canSwapCalls(boundCall, sec)) {
                    GlyphInCallService.swapCalls(boundCall, sec)
                }
            }
        }
        secondaryCallNameText = TextView(this).apply {
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
        }
        secondaryCallStatusText = TextView(this).apply {
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.secondary)
        }
        secondaryTextCol.addView(secondaryCallNameText)
        secondaryTextCol.addView(secondaryCallStatusText)
        secondaryCallBanner.addView(secondaryTextCol)

        secondarySwapBtn = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(16).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                dp(34),
            ).apply { marginEnd = dp(8) }
            setPadding(dp(12), 0, dp(12), 0)
            setOnClickListener {
                val sec = getSecondaryCall() ?: return@setOnClickListener
                GlyphInCallService.swapCalls(boundCall, sec)
            }
        }
        secondarySwapBtn.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_swap_calls)
            setColorFilter(theme.onSurface)
            layoutParams = LinearLayout.LayoutParams(dp(16), dp(16)).apply { marginEnd = dp(5) }
        })
        secondarySwapLabel = TextView(this).apply {
            text = getString(R.string.in_call_swap)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
        }
        secondarySwapBtn.addView(secondarySwapLabel)
        secondaryCallBanner.addView(secondarySwapBtn)

        secondaryEndBtn = LinearLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#EA4335"))
            }
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(dp(34), dp(34))
            setOnClickListener {
                getSecondaryCall()?.disconnect()
            }
        }
        secondaryEndBtn.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end)
            setColorFilter(Color.WHITE)
            layoutParams = LinearLayout.LayoutParams(dp(16), dp(16))
        })
        secondaryCallBanner.addView(secondaryEndBtn)
        mainContent.addView(secondaryCallBanner)

        // ── Top Section (avatar + info inside weight-1 ScrollView so bottom controls never clip) ──
        topScrollView = ScrollView(this).apply {
            isFillViewport = true
            overScrollMode = View.OVER_SCROLL_NEVER
            isVerticalScrollBarEnabled = false
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f)
        }

        topSection = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(0, dp(8), 0, dp(12))
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT)
        }

        simLabel = TextView(this).apply {
            setTextColor(theme.onSurfaceVariant); setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            gravity = Gravity.CENTER; visibility = View.GONE
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
        }
        topSection.addView(simLabel)

        val avatarSize = dp(104)
        avatarContainer = ContactAvatarFrameLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                setColor(theme.surfaceContainerHigh)
            }
            layoutParams = LinearLayout.LayoutParams(avatarSize, avatarSize).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                topMargin = dp(20)
            }
        }
        avatarImageView = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            scaleType = ImageView.ScaleType.CENTER_CROP
            visibility = View.GONE
        }
        avatarGroupIcon = ImageView(this).apply {
            setImageResource(R.drawable.ic_group)
            setColorFilter(theme.onSurface)
            layoutParams = FrameLayout.LayoutParams(dp(44), dp(44), Gravity.CENTER)
            visibility = View.GONE
        }
        avatarText = TextView(this).apply {
            setTextColor(theme.onSurface); setTextSize(TypedValue.COMPLEX_UNIT_SP, 44f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary); gravity = Gravity.CENTER
            layoutParams = FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT)
        }
        avatarContainer.addView(avatarImageView)
        avatarContainer.addView(avatarGroupIcon)
        avatarContainer.addView(avatarText)
        topSection.addView(avatarContainer)

        nameText = TextView(this).apply {
            setTextColor(theme.onSurface); setTextSize(TypedValue.COMPLEX_UNIT_SP, 38f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.pageTitle); gravity = Gravity.CENTER
            maxLines = 2
            ellipsize = TextUtils.TruncateAt.END
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(14)
                leftMargin = dp(20)
                rightMargin = dp(20)
            }
        }
        topSection.addView(nameText)

        numberText = TextView(this).apply {
            setTextColor(theme.onSurfaceVariant); setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            gravity = Gravity.CENTER; visibility = View.GONE
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(4)
                leftMargin = dp(24)
                rightMargin = dp(24)
            }
        }
        topSection.addView(numberText)

        statusText = TextView(this).apply {
            text = getString(R.string.in_call_calling)
            setTextColor(theme.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { topMargin = dp(8) }
        }
        topSection.addView(statusText)

        durationText = TextView(this).apply {
            setTextColor(theme.onSurfaceVariant); setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.secondary); gravity = Gravity.CENTER
            visibility = View.GONE
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { topMargin = dp(4) }
        }
        topSection.addView(durationText)

        manageConferenceBtn = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadius = dp(18).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                dp(36),
            ).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                topMargin = dp(12)
            }
            setPadding(dp(14), 0, dp(16), 0)
            setOnClickListener { showManageConferenceSheet() }
        }
        manageConferenceBtn.addView(ImageView(this).apply {
            setImageResource(R.drawable.ic_group)
            setColorFilter(theme.onSurface)
            layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply { marginEnd = dp(8) }
        })
        manageConferenceLabel = TextView(this).apply {
            text = getString(R.string.in_call_manage_conference)
            setTextColor(theme.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
        }
        manageConferenceBtn.addView(manageConferenceLabel)
        topSection.addView(manageConferenceBtn)

        topScrollView.addView(topSection)
        topSection.setOnClickListener { toggleVideoControlsVisibility() }
        mainContent.addView(topScrollView)

        videoActionBar = buildVideoActionBar(theme)
        mainContent.addView(videoActionBar)

        // ── Bottom Controls Container (3x2 grid + End Call) ──
        bottomControlsContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            )
            setPadding(0, dp(8), 0, dp(4))
        }
        bottomControlsContainer.addOnLayoutChangeListener { _, _, _, _, _, _, _, _, _ ->
            updateKeypadBottomMargin()
        }

        bottomControlsContainer.addView(buildControlsGrid(theme))
        bottomControlsContainer.addView(View(this).apply { layoutParams = LinearLayout.LayoutParams(0, dp(18)) })
        bottomControlsContainer.addView(buildEndCallButton(theme))
        mainContent.addView(bottomControlsContainer)

        rootLayout.addView(mainContent, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT))

        keypadContainer = buildKeypadSection(theme)
        rootLayout.addView(keypadContainer)

        setContentView(rootLayout)
    }

    private fun buildControlsGrid(theme: ThemeColors): LinearLayout {
        val grid = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { leftMargin = dp(20); rightMargin = dp(20) }
        }

        val row1 = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { bottomMargin = dp(12) }
        }

        val m = makeBtn(R.drawable.ic_mic_off, getString(R.string.in_call_mute), theme) { toggleMute() }
        muteBtn = m.first; muteIcon = m.second; muteLabel = m.third
        row1.addView(wrap(muteBtn, muteLabel))

        val k = makeBtn(R.drawable.ic_dialpad, getString(R.string.in_call_keypad), theme) { toggleKeypad() }
        keypadBtn = k.first; keypadIcon = k.second; keypadLabel = k.third
        row1.addView(wrap(keypadBtn, keypadLabel))

        val s = makeBtn(R.drawable.ic_volume_up, getString(R.string.in_call_speaker), theme) { showAudioPicker() }
        speakerBtn = s.first; speakerIcon = s.second; speakerLabel = s.third
        row1.addView(wrap(speakerBtn, speakerLabel))

        val row2 = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            )
        }

        val h = makeBtn(R.drawable.ic_pause, getString(R.string.in_call_hold), theme) { toggleHold() }
        holdBtn = h.first; holdIcon = h.second; holdLabel = h.third
        row2.addView(wrap(holdBtn, holdLabel))

        val c = makeBtn(R.drawable.ic_add_call, getString(R.string.in_call_add_call), theme) { onContextActionClicked() }
        contextActionBtn = c.first; contextActionIcon = c.second; contextActionLabel = c.third
        row2.addView(wrap(contextActionBtn, contextActionLabel))

        val mo = makeBtn(R.drawable.ic_more_vert, getString(R.string.in_call_more), theme) { showMoreMenu(theme) }
        moreBtn = mo.first; moreIcon = mo.second; moreLabel = mo.third
        row2.addView(wrap(moreBtn, moreLabel))

        grid.addView(row1)
        grid.addView(row2)
        return grid
    }

    private fun makeBtn(iconRes: Int, label: String, theme: ThemeColors, onClick: () -> Unit): Triple<LinearLayout, ImageView, TextView> {
        val icon = ImageView(this).apply {
            setImageResource(iconRes); setColorFilter(theme.onSurface)
            layoutParams = LinearLayout.LayoutParams(dp(26), dp(26))
        }
        val btn = LinearLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(22).toFloat()
                setColor(theme.surfaceContainer)
            }
            gravity = Gravity.CENTER; addView(icon)
            layoutParams = LinearLayout.LayoutParams(dp(66), dp(66))
            setOnClickListener { onClick() }
        }
        val lbl = TextView(this).apply {
            text = label; setTextColor(theme.onSurfaceVariant); setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            gravity = Gravity.CENTER
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { topMargin = dp(5) }
        }
        return Triple(btn, icon, lbl)
    }

    private fun wrap(btn: LinearLayout, lbl: TextView): LinearLayout {
        return LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
            addView(btn); addView(lbl)
        }
    }

    private fun buildEndCallButton(theme: ThemeColors): LinearLayout {
        val icon = ImageView(this).apply {
            setImageResource(R.drawable.ic_call_end); setColorFilter(Color.WHITE)
            layoutParams = LinearLayout.LayoutParams(dp(30), dp(30))
        }
        return LinearLayout(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#EA4335"))
            }
            gravity = Gravity.CENTER; addView(icon)
            layoutParams = LinearLayout.LayoutParams(
                dp(76), dp(76)
            ).apply {
                gravity = Gravity.CENTER_HORIZONTAL
            }
            setOnClickListener { hangUp() }
        }
    }

    private fun showManageConferenceSheet() {
        val call = boundCall ?: return
        val children = call.children.toList()
        if (children.isEmpty()) return

        dismissActiveDialog()
        val dialog = Dialog(this)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        activeDialog = dialog

        val sheet = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                setColor(themeColors.surfaceContainer)
                cornerRadii = floatArrayOf(dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), 0f, 0f, 0f, 0f)
            }
            setPadding(dp(24), dp(16), dp(24), dp(28))
        }

        sheet.addView(View(this).apply {
            background = GradientDrawable().apply { setColor(Color.parseColor("#49454F")); cornerRadius = dp(2).toFloat() }
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(4)).apply { gravity = Gravity.CENTER_HORIZONTAL; bottomMargin = dp(16) }
        })

        sheet.addView(TextView(this).apply {
            text = getString(R.string.in_call_manage_conference)
            setTextColor(themeColors.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.pageTitle)
            setPadding(0, 0, 0, dp(12))
        })

        for (child in children) {
            val info = resolveCallDisplayInfo(child)
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
                background = GradientDrawable().apply {
                    setColor(themeColors.surfaceContainerHigh)
                    cornerRadius = dp(14).toFloat()
                }
                layoutParams = LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                ).apply { bottomMargin = dp(8) }
                setPadding(dp(16), dp(12), dp(12), dp(12))
            }

            val textCol = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
            }
            textCol.addView(TextView(this).apply {
                text = info.name
                setTextColor(themeColors.onSurface)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
                maxLines = 1
                ellipsize = TextUtils.TruncateAt.END
                DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
            })
            if (info.contactName != null && info.contactName != info.number) {
                textCol.addView(TextView(this).apply {
                    text = info.number
                    setTextColor(themeColors.onSurfaceVariant)
                    setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
                    maxLines = 1
                    ellipsize = TextUtils.TruncateAt.END
                    DialerTypefaces.apply(this, DialerTypefaces.Role.secondary)
                })
            }
            row.addView(textCol)

            if (child.details?.can(Call.Details.CAPABILITY_SEPARATE_FROM_CONFERENCE) == true) {
                val splitBtn = TextView(this).apply {
                    text = getString(R.string.in_call_split)
                    setTextColor(themeColors.onSurface)
                    setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
                    DialerTypefaces.apply(this, DialerTypefaces.Role.button)
                    background = GradientDrawable().apply {
                        setColor(themeColors.surfaceContainer)
                        cornerRadius = dp(14).toFloat()
                    }
                    setPadding(dp(12), dp(6), dp(12), dp(6))
                    layoutParams = LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.WRAP_CONTENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT,
                    ).apply { marginEnd = dp(8) }
                    setOnClickListener {
                        child.splitFromConference()
                        dialog.dismiss()
                    }
                }
                row.addView(splitBtn)
            }

            if (child.details?.can(Call.Details.CAPABILITY_DISCONNECT_FROM_CONFERENCE) == true) {
                val endBtn = LinearLayout(this).apply {
                    background = GradientDrawable().apply {
                        shape = GradientDrawable.OVAL
                        setColor(Color.parseColor("#EA4335"))
                    }
                    gravity = Gravity.CENTER
                    layoutParams = LinearLayout.LayoutParams(dp(34), dp(34))
                    setOnClickListener {
                        child.disconnect()
                        dialog.dismiss()
                    }
                }
                endBtn.addView(ImageView(this).apply {
                    setImageResource(R.drawable.ic_call_end)
                    setColorFilter(Color.WHITE)
                    layoutParams = LinearLayout.LayoutParams(dp(16), dp(16))
                })
                row.addView(endBtn)
            }

            sheet.addView(row)
        }

        dialog.setContentView(sheet)
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.BOTTOM)
            setBackgroundDrawableResource(android.R.color.transparent)
            attributes = attributes.also { it.windowAnimations = android.R.style.Animation_InputMethod }
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        dialog.show()
    }

    private fun showMoreMenu(theme: ThemeColors) {
        dismissActiveDialog()
        val dialog = Dialog(this)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        activeDialog = dialog

        val sheet = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                setColor(theme.surfaceContainer)
                cornerRadii = floatArrayOf(dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), dp(24).toFloat(), 0f, 0f, 0f, 0f)
            }
            setPadding(dp(24), dp(16), dp(24), dp(32))
        }

        sheet.addView(View(this).apply {
            background = GradientDrawable().apply { setColor(Color.parseColor("#49454F")); cornerRadius = dp(2).toFloat() }
            layoutParams = LinearLayout.LayoutParams(dp(32), dp(4)).apply { gravity = Gravity.CENTER_HORIZONTAL; bottomMargin = dp(20) }
        })

        fun opt(txt: String, enabled: Boolean = true, onClick: () -> Unit) {
            sheet.addView(TextView(this@InCallActivity).apply {
                text = txt
                setTextColor(if (enabled) theme.onSurface else theme.onSurfaceVariant)
                alpha = if (enabled) 1f else 0.5f
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
                DialerTypefaces.apply(this, DialerTypefaces.Role.button)
                setPadding(dp(20), dp(16), dp(20), dp(16))
                background = GradientDrawable().apply { setColor(theme.surfaceContainerHigh); cornerRadius = dp(12).toFloat() }
                layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { bottomMargin = dp(8) }
                isClickable = enabled
                isEnabled = enabled
                if (enabled) {
                    setOnClickListener {
                        dialog.dismiss()
                        onClick()
                    }
                }
            })
        }

        val call = boundCall
        val secondary = getSecondaryCall()
        val isHeld = call?.state == Call.STATE_HOLDING
        val canHold = call?.state == Call.STATE_ACTIVE && (call.details?.can(Call.Details.CAPABILITY_HOLD) == true)
        if (isHeld || canHold) {
            opt(getString(if (isHeld) R.string.in_call_unhold else R.string.in_call_hold)) {
                toggleHold()
            }
        }

        if (secondary != null && GlyphInCallService.canSwapCalls(call, secondary)) {
            opt(getString(R.string.in_call_swap_calls)) {
                GlyphInCallService.swapCalls(call, secondary)
            }
        }

        if (secondary != null && GlyphInCallService.canMergeCalls(call, secondary)) {
            opt(getString(R.string.in_call_merge_calls)) {
                GlyphInCallService.mergeCalls(call, secondary)
            }
        }

        if (GlyphInCallService.isConferenceCall(call) && (call?.children?.isNotEmpty() == true)) {
            opt(getString(R.string.in_call_manage_conference)) {
                showManageConferenceSheet()
            }
        }

        opt(getString(R.string.in_call_add_call), enabled = canAddCallNow()) {
            launchAddCallDialpad()
        }

        val tm = getSystemService(TELECOM_SERVICE) as TelecomManager
        val simCount = try { tm.callCapablePhoneAccounts.size } catch (_: Exception) { 0 }
        if (simCount >= 2 && GlyphInCallService.getTopLevelCalls().size <= 1) {
            opt(getString(R.string.in_call_change_sim)) { changeSim() }
        }

        if (!CallVideoController.isVideoCall(call) && !GlyphInCallService.isConferenceCall(call)) {
            opt(
                getString(R.string.in_call_video_call),
                enabled = CallVideoController.canUpgradeToVideo(call),
            ) {
                videoController.requestUpgradeToVideo()
            }
        }

        dialog.setContentView(sheet)
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.BOTTOM); setBackgroundDrawableResource(android.R.color.transparent)
            attributes = attributes.also { it.windowAnimations = android.R.style.Animation_InputMethod }
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        if (!isFinishing && !isDestroyed) {
            dialog.show()
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            REQUEST_CAMERA_PERMISSION -> {
                val granted = grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
                val pendingAns = pendingAnswerVideoAfterCameraPerm
                pendingAnswerVideoAfterCameraPerm = false
                if (pendingAns) {
                    val target = incomingTarget()
                    val videoState = if (granted) VideoProfile.STATE_BIDIRECTIONAL else VideoProfile.STATE_AUDIO_ONLY
                    GlyphInCallService.instance?.answerCall(target, videoState) ?: target?.answer(videoState)
                    if (!granted) {
                        Toast.makeText(
                            this,
                            getString(R.string.in_call_camera_permission_required),
                            Toast.LENGTH_SHORT,
                        ).show()
                    }
                    return
                }
                if (::videoController.isInitialized) {
                    videoController.onCameraPermissionResult(granted)
                }
                if (!granted) {
                    Toast.makeText(
                        this,
                        getString(R.string.in_call_camera_permission_required),
                        Toast.LENGTH_SHORT,
                    ).show()
                }
            }
        }
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        if (::videoController.isInitialized) {
            videoController.setDisplayRotation(currentDisplayRotation())
            updateRemoteVideoAspect(videoController.peerWidth, videoController.peerHeight)
        }
    }

    private fun currentDisplayRotation(): Int {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            display?.rotation ?: Surface.ROTATION_0
        } else {
            @Suppress("DEPRECATION")
            windowManager.defaultDisplay.rotation
        }
    }

    private fun requestCameraPermissionForVideo() {
        if (CallVideoController.hasCameraPermission(this)) return
        ActivityCompat.requestPermissions(
            this,
            arrayOf(Manifest.permission.CAMERA),
            REQUEST_CAMERA_PERMISSION,
        )
    }

    private fun buildVideoStage(theme: ThemeColors) {
        videoStageContainer = FrameLayout(this).apply {
            setBackgroundColor(Color.BLACK)
            visibility = View.GONE
            setOnClickListener { toggleVideoControlsVisibility() }
        }

        remoteVideoView = TextureView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
                Gravity.CENTER,
            )
            surfaceTextureListener = object : TextureView.SurfaceTextureListener {
                override fun onSurfaceTextureAvailable(surface: SurfaceTexture, width: Int, height: Int) {
                    if (::videoController.isInitialized) {
                        videoController.setDisplayTexture(surface)
                        updateRemoteVideoAspect(videoController.peerWidth, videoController.peerHeight)
                    }
                }

                override fun onSurfaceTextureSizeChanged(surface: SurfaceTexture, width: Int, height: Int) {}

                override fun onSurfaceTextureDestroyed(surface: SurfaceTexture): Boolean {
                    if (::videoController.isInitialized) {
                        videoController.setDisplayTexture(null)
                    }
                    return true
                }

                override fun onSurfaceTextureUpdated(surface: SurfaceTexture) {}
            }
        }
        videoStageContainer.addView(remoteVideoView)

        videoTopScrim = View(this).apply {
            background = GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                intArrayOf(Color.parseColor("#B3000000"), Color.TRANSPARENT),
            )
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                dp(160),
                Gravity.TOP,
            )
        }
        videoStageContainer.addView(videoTopScrim)

        videoBottomScrim = View(this).apply {
            background = GradientDrawable(
                GradientDrawable.Orientation.BOTTOM_TOP,
                intArrayOf(Color.parseColor("#CC000000"), Color.TRANSPARENT),
            )
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                dp(260),
                Gravity.BOTTOM,
            )
        }
        videoStageContainer.addView(videoBottomScrim)

        localPreviewCard = FrameLayout(this).apply {
            visibility = View.GONE
            background = GradientDrawable().apply {
                setColor(Color.parseColor("#1C1B1F"))
                cornerRadius = dp(16).toFloat()
                setStroke(dp(1), Color.parseColor("#55FFFFFF"))
            }
            clipToOutline = true
            outlineProvider = object : ViewOutlineProvider() {
                override fun getOutline(view: View, outline: Outline) {
                    outline.setRoundRect(0, 0, view.width, view.height, dp(16).toFloat())
                }
            }
            layoutParams = FrameLayout.LayoutParams(dp(104), dp(156), Gravity.TOP or Gravity.END).apply {
                topMargin = dp(48)
                rightMargin = dp(16)
            }
            setOnClickListener {
                if (::videoController.isInitialized) {
                    videoController.swapCamera()
                }
            }
        }

        localVideoView = TextureView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            surfaceTextureListener = object : TextureView.SurfaceTextureListener {
                override fun onSurfaceTextureAvailable(surface: SurfaceTexture, width: Int, height: Int) {
                    if (::videoController.isInitialized) {
                        videoController.setPreviewTexture(surface)
                    }
                }

                override fun onSurfaceTextureSizeChanged(surface: SurfaceTexture, width: Int, height: Int) {}

                override fun onSurfaceTextureDestroyed(surface: SurfaceTexture): Boolean {
                    if (::videoController.isInitialized) {
                        videoController.setPreviewTexture(null)
                    }
                    return true
                }

                override fun onSurfaceTextureUpdated(surface: SurfaceTexture) {}
            }
        }
        localPreviewCard.addView(localVideoView)
        videoStageContainer.addView(localPreviewCard)

        rootLayout.addView(
            videoStageContainer,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            ),
        )
    }

    private fun buildVideoActionBar(theme: ThemeColors): LinearLayout {
        val bar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            visibility = View.GONE
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                bottomMargin = dp(10)
            }
        }

        fun makeVideoChip(iconRes: Int, text: String, onClick: () -> Unit): Triple<LinearLayout, ImageView, TextView> {
            val icon = ImageView(this).apply {
                setImageResource(iconRes)
                setColorFilter(Color.WHITE)
                layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply { marginEnd = dp(8) }
            }
            val label = TextView(this).apply {
                this.text = text
                setTextColor(Color.WHITE)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
                maxLines = 1
                ellipsize = TextUtils.TruncateAt.END
                DialerTypefaces.apply(this, DialerTypefaces.Role.button)
            }
            val pill = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER
                background = GradientDrawable().apply {
                    setColor(Color.parseColor("#991C1B1F"))
                    cornerRadius = dp(22).toFloat()
                    setStroke(dp(1), Color.parseColor("#44FFFFFF"))
                }
                setPadding(dp(14), dp(10), dp(16), dp(10))
                addView(icon)
                addView(label)
                setOnClickListener { onClick() }
            }
            return Triple(pill, icon, label)
        }

        val cam = makeVideoChip(R.drawable.ic_videocam, getString(R.string.in_call_video_off)) {
            if (::videoController.isInitialized) {
                videoController.toggleLocalCamera()
            }
        }
        videoCameraToggleBtn = cam.first
        videoCameraToggleIcon = cam.second
        videoCameraToggleLabel = cam.third
        (videoCameraToggleBtn.layoutParams as? LinearLayout.LayoutParams)?.marginEnd = dp(10)
        bar.addView(videoCameraToggleBtn)

        val swap = makeVideoChip(R.drawable.ic_flip_camera_android, getString(R.string.in_call_swap_camera)) {
            if (::videoController.isInitialized) {
                videoController.swapCamera()
            }
        }
        swapCameraBtn = swap.first
        swapCameraIcon = swap.second
        swapCameraLabel = swap.third
        bar.addView(swapCameraBtn)

        return bar
    }

    private fun syncVideoCallState() {
        if (!::videoController.isInitialized) return
        val call = boundCall
        videoController.syncCall(call)
        updateVideoUiState()
    }

    private fun updateVideoUiState() {
        if (!::videoStageContainer.isInitialized) return
        val call = boundCall
        val state = call?.state ?: Call.STATE_DISCONNECTED
        val isEnded = state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING
        val isRinging = GlyphInCallService.isRingingState(state)
        val isVideo = CallVideoController.isVideoCall(call) && !isRinging && !isEnded

        if (!isVideo) {
            videoControlsHidden = false
            if (videoStageContainer.visibility != View.GONE) {
                videoStageContainer.visibility = View.GONE
            }
            videoActionBar.visibility = View.GONE
            localPreviewCard.visibility = View.GONE
            topScrollView.visibility = View.VISIBLE
            bottomControlsContainer.visibility = View.VISIBLE
            nameText.setTextColor(themeColors.onSurface)
            nameText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 38f)
            numberText.setTextColor(themeColors.onSurfaceVariant)
            simLabel.setTextColor(themeColors.onSurfaceVariant)
            durationText.setTextColor(themeColors.onSurfaceVariant)
            applyCallDisplayPrivacy(state)
            updateProximityWakeLock(state)
            return
        }

        if (videoStageContainer.visibility != View.VISIBLE) {
            videoStageContainer.visibility = View.VISIBLE
        }
        avatarContainer.visibility = View.GONE
        callPhotoBackgroundView.visibility = View.GONE
        callPhotoScrimView.visibility = View.GONE

        val txEnabled = CallVideoController.isTxEnabled(call)
        val showLocalPreview = !isInPipMode && txEnabled && !isKeypadVisible && state != Call.STATE_HOLDING
        localPreviewCard.visibility = if (showLocalPreview) View.VISIBLE else View.GONE

        val canToggleControls = state == Call.STATE_ACTIVE && !isKeypadVisible
        if (!canToggleControls) videoControlsHidden = false

        val hideChrome = isInPipMode || videoControlsHidden
        val chromeVis = if (hideChrome) View.INVISIBLE else View.VISIBLE
        topScrollView.visibility = chromeVis
        bottomControlsContainer.visibility = chromeVis
        videoActionBar.visibility = if (hideChrome) View.GONE else View.VISIBLE
        videoTopScrim.visibility = if (isInPipMode) View.GONE else View.VISIBLE
        videoBottomScrim.visibility = if (isInPipMode) View.GONE else View.VISIBLE

        nameText.setTextColor(Color.WHITE)
        nameText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 24f)
        numberText.setTextColor(Color.parseColor("#E0E0E0"))
        simLabel.setTextColor(Color.parseColor("#E0E0E0"))
        durationText.setTextColor(Color.parseColor("#E0E0E0"))

        videoCameraToggleIcon.setImageResource(
            if (txEnabled) R.drawable.ic_videocam else R.drawable.ic_videocam_off,
        )
        videoCameraToggleLabel.text = getString(
            if (txEnabled) R.string.in_call_video_off else R.string.in_call_video_on,
        )
        val canSwap = txEnabled && videoController.canSwapCamera()
        swapCameraBtn.isEnabled = canSwap
        swapCameraBtn.isClickable = canSwap
        swapCameraBtn.alpha = if (canSwap) 1f else 0.42f

        updateProximityWakeLock(state)
    }

    private fun toggleVideoControlsVisibility() {
        val call = boundCall ?: return
        if (!CallVideoController.isVideoCall(call) || call.state != Call.STATE_ACTIVE || isKeypadVisible) return
        videoControlsHidden = !videoControlsHidden
        updateVideoUiState()
    }

    private fun updateRemoteVideoAspect(peerW: Int, peerH: Int) {
        if (!::remoteVideoView.isInitialized || !::videoStageContainer.isInitialized) return
        val containerW = videoStageContainer.width
        val containerH = videoStageContainer.height
        if (containerW <= 0 || containerH <= 0 || peerW <= 0 || peerH <= 0) return

        val containerRatio = containerW.toFloat() / containerH.toFloat()
        val videoRatio = peerW.toFloat() / peerH.toFloat()
        val targetW: Int
        val targetH: Int
        if (videoRatio > containerRatio) {
            targetW = containerW
            targetH = (containerW / videoRatio).toInt().coerceAtLeast(1)
        } else {
            targetH = containerH
            targetW = (containerH * videoRatio).toInt().coerceAtLeast(1)
        }
        val lp = remoteVideoView.layoutParams as? FrameLayout.LayoutParams ?: return
        if (lp.width != targetW || lp.height != targetH) {
            lp.width = targetW
            lp.height = targetH
            lp.gravity = Gravity.CENTER
            remoteVideoView.layoutParams = lp
        }
    }

    private fun handleIncomingVideoSessionRequest(requestedProfile: VideoProfile) {
        val call = boundCall ?: return
        val requestedVideo = VideoProfile.isVideo(requestedProfile.videoState)
        if (!requestedVideo) {
            videoController.respondToUpgradeRequest(requestedProfile, acceptVideo = true)
            updateVideoUiState()
            return
        }
        if (CallVideoController.isVideoCall(call)) {
            // Mirror/camera pause-resume update on an active video session.
            videoController.respondToUpgradeRequest(requestedProfile, acceptVideo = true)
            updateVideoUiState()
            return
        }

        dismissActiveDialog()
        val dialog = Dialog(this)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        activeDialog = dialog

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                setColor(themeColors.surfaceContainer)
                cornerRadius = dp(24).toFloat()
            }
            setPadding(dp(24), dp(22), dp(24), dp(20))
        }
        card.addView(TextView(this).apply {
            text = getString(R.string.in_call_video_upgrade_title)
            setTextColor(themeColors.onSurface)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.pageTitle)
        })
        card.addView(TextView(this).apply {
            text = getString(R.string.in_call_video_upgrade_message)
            setTextColor(themeColors.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(8)
                bottomMargin = dp(20)
            }
        })

        val btnRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.END
        }
        btnRow.addView(TextView(this).apply {
            text = getString(R.string.in_call_decline)
            setTextColor(themeColors.onSurfaceVariant)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
            setPadding(dp(16), dp(10), dp(16), dp(10))
            setOnClickListener {
                dialog.dismiss()
                videoController.respondToUpgradeRequest(requestedProfile, acceptVideo = false)
            }
        })
        btnRow.addView(TextView(this).apply {
            text = getString(R.string.in_call_accept)
            setTextColor(Color.parseColor("#34A853"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            DialerTypefaces.apply(this, DialerTypefaces.Role.button)
            setPadding(dp(16), dp(10), dp(16), dp(10))
            setOnClickListener {
                dialog.dismiss()
                if (!CallVideoController.hasCameraPermission(this@InCallActivity)) {
                    requestCameraPermissionForVideo()
                }
                videoController.respondToUpgradeRequest(requestedProfile, acceptVideo = true)
                updateVideoUiState()
            }
        })
        card.addView(btnRow)

        dialog.setContentView(card)
        dialog.window?.apply {
            setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            setGravity(Gravity.CENTER)
            setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
        }
        dialog.setOnCancelListener {
            videoController.respondToUpgradeRequest(requestedProfile, acceptVideo = false)
        }
        dialog.setOnDismissListener {
            if (activeDialog === dialog) activeDialog = null
        }
        if (!isFinishing && !isDestroyed) dialog.show()
    }

    private fun launchAddCallDialpad() {
        try {
            val intent = Intent(this, MainActivity::class.java).apply {
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT
                )
                putExtra("EXTRA_SHOW_DIALPAD", true)
            }
            startActivity(intent)
        } catch (e: Exception) {
            Log.e(TAG, "Failed to launch dialpad for add call: ${e.message}")
        }
    }

    private fun applyEdgeToEdge(theme: ThemeColors) {
        @Suppress("DEPRECATION")
        window.apply {
            clearFlags(
                WindowManager.LayoutParams.FLAG_FULLSCREEN or
                    WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS or
                    WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION
            )
            addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
        }
        WindowCompat.setDecorFitsSystemWindows(window, false)
        window.setBackgroundDrawable(ColorDrawable(theme.background))
        window.statusBarColor = Color.TRANSPARENT
        window.navigationBarColor = Color.TRANSPARENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes = window.attributes.apply {
                layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            window.isNavigationBarContrastEnforced = false
            window.isStatusBarContrastEnforced = false
        }
        WindowInsetsControllerCompat(window, window.decorView).apply {
            isAppearanceLightStatusBars = theme.isLight
            isAppearanceLightNavigationBars = theme.isLight
            show(WindowInsetsCompat.Type.statusBars() or WindowInsetsCompat.Type.navigationBars())
        }
    }

    private fun applyCallScreenInsets() {
        ViewCompat.setOnApplyWindowInsetsListener(rootLayout) { _, insets ->
            val bars = insets.getInsets(
                WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout()
            )
            val bottomExtra = dp(8)
            lastBottomInset = bars.bottom + bottomExtra
            mainContent.setPadding(0, bars.top, 0, lastBottomInset)
            if (::incomingContent.isInitialized) {
                incomingContent.setPadding(0, bars.top, 0, lastBottomInset)
            }
            if (::localPreviewCard.isInitialized) {
                val previewLp = localPreviewCard.layoutParams as? FrameLayout.LayoutParams
                if (previewLp != null && previewLp.topMargin != bars.top + dp(12)) {
                    previewLp.topMargin = bars.top + dp(12)
                    localPreviewCard.layoutParams = previewLp
                }
            }
            if (::videoController.isInitialized) {
                updateRemoteVideoAspect(videoController.peerWidth, videoController.peerHeight)
            }
            updateKeypadBottomMargin()
            WindowInsetsCompat.CONSUMED
        }
        ViewCompat.requestApplyInsets(rootLayout)
    }

    private fun dp(v: Int): Int = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()

    data class ThemeColors(
        val background: Int,
        val onSurface: Int,
        val onSurfaceVariant: Int,
        val surfaceContainer: Int,
        val surfaceContainerHigh: Int,
        val handle: Int,
        val isLight: Boolean
    ) {
        companion object {
            private const val DEFAULT_CALL_BG = 0xFF000000.toInt()

            fun get(context: Context): ThemeColors {
                val background = FlutterPrefs.getInt(context, "call_bg_color") ?: DEFAULT_CALL_BG
                val isLight = ColorUtils.calculateLuminance(background) > 0.5

                return if (isLight) {
                    ThemeColors(
                        background = background,
                        onSurface = Color.parseColor("#1C1B1F"),
                        onSurfaceVariant = Color.parseColor("#49454F"),
                        surfaceContainer = Color.parseColor("#E6E1E5"),
                        surfaceContainerHigh = Color.parseColor("#DADCE0"),
                        handle = Color.parseColor("#CAC4D0"),
                        isLight = true
                    )
                } else {
                    ThemeColors(
                        background = background,
                        onSurface = Color.parseColor("#E6E1E5"),
                        onSurfaceVariant = Color.parseColor("#B0B0B0"),
                        surfaceContainer = Color.parseColor("#2B2930"),
                        surfaceContainerHigh = Color.parseColor("#3D3548"),
                        handle = Color.parseColor("#49454F"),
                        isLight = false
                    )
                }
            }
        }
    }
}
