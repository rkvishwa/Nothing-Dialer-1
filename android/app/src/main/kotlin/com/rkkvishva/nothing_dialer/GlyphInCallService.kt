package com.rkkvishva.nothing_dialer

import android.app.KeyguardManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.telecom.Call
import android.telecom.CallAudioState
import android.telecom.DisconnectCause
import android.telecom.InCallService
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import android.util.Log
import android.widget.Toast
import com.rkkvishva.nothing_dialer.shizuku.ShizukuRecorderBridge
import java.util.IdentityHashMap
import kotlin.concurrent.thread
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodChannel

/**
 * GlyphInCallService
 *
 * Runs whenever an active call exists. Because the app is the Default Dialer,
 * Android grants granular call states:
 *   - Call.STATE_DIALING  → outgoing call ringing on the other end → Glyphs ON
 *   - Call.STATE_ACTIVE   → call answered                          → Glyphs OFF
 *   - Call.STATE_DISCONNECTED → call ended                        → Glyphs OFF
 *
 * Manages single calls, call waiting, hold/unhold, swap, merge/conference,
 * and launches/updates [InCallActivity].
 */
class GlyphInCallService : InCallService() {

    companion object {
        const val TAG = "GlyphInCallService"
        const val ENGINE_ID = "nothing_dialer_engine"
        const val GLYPH_CHANNEL = "nothing_dialer/glyph"
        private const val ONGOING_NOTIFICATION_ID = 101
        /** Heads-up for a caller who rings while another call is already up. */
        private const val CALL_WAITING_NOTIFICATION_ID = 102
        /** Peeking incoming CallStyle, posted as the FGS notification on Android 14+. */
        private const val INCOMING_POPUP_NOTIFICATION_ID = 103
        private const val INCOMING_CALL_CHANNEL_ID = "incoming_call_alert"

        var currentCall: Call? = null
            private set

        var instance: GlyphInCallService? = null
            private set

        var latestAudioState: CallAudioState? = null
            private set

        val audioStateListeners = mutableListOf<(CallAudioState) -> Unit>()
        val currentCallListeners = mutableListOf<(Call?) -> Unit>()
        val callsChangedListeners = mutableListOf<() -> Unit>()

        /**
         * Wall-clock time the call was actually answered. Kept for the life of
         * the call so the in-call screen and the status-bar chronometer survive
         * leaving the UI. Ringing and dialing never get an anchor.
         */
        private val connectedAtByCall = IdentityHashMap<Call, Long>()

        /** How long a late callback may trail the platform connect time. */
        private const val ANSWER_GRACE_MS = 5_000L

        fun connectedAtMillis(call: Call): Long = connectedAtByCall[call] ?: 0L

        fun noteCallTiming(call: Call, state: Int) {
            when (state) {
                Call.STATE_ACTIVE, Call.STATE_HOLDING -> {
                    val observedAt = System.currentTimeMillis()
                    val existing = connectedAtByCall[call]
                    val answerAt = bestAnswerTime(call, observedAt)
                    if (existing == null) {
                        connectedAtByCall[call] = answerAt
                    } else if (answerAt < existing && existing - answerAt <= ANSWER_GRACE_MS) {
                        // Callback landed a little late. Do not jump back to ringback.
                        connectedAtByCall[call] = answerAt
                    }
                }
                Call.STATE_DIALING,
                Call.STATE_CONNECTING,
                Call.STATE_RINGING,
                Call.STATE_SELECT_PHONE_ACCOUNT -> connectedAtByCall.remove(call)
            }
        }

        fun forgetCallTiming(call: Call) {
            connectedAtByCall.remove(call)
        }

        /** Ringing, including call-waiting's simulated ring on API 30+. */
        fun isRingingState(state: Int): Boolean {
            if (state == Call.STATE_RINGING) return true
            // Call.STATE_SIMULATED_RINGING == 13. Avoid the field so older APIs don't crash.
            return Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && state == 13
        }

        private fun bestAnswerTime(call: Call, observedAt: Long): Long {
            val connect = platformConnectTime(call) ?: return observedAt
            val delta = observedAt - connect
            return if (delta in 0..ANSWER_GRACE_MS) connect else observedAt
        }

        /** Platform connect time, when it means "answered" and not "dial started". */
        private fun platformConnectTime(call: Call): Long? {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return null
            val details = call.details ?: return null
            val connect = details.connectTimeMillis
            if (connect <= 0L) return null
            val created = details.creationTimeMillis
            if (created > 0L && connect <= created + 400L) return null
            if (connect > System.currentTimeMillis() + 2_000L) return null
            return connect
        }

        fun isConferenceCall(call: Call?): Boolean {
            if (call == null) return false
            return call.details?.hasProperty(Call.Details.PROPERTY_CONFERENCE) == true ||
                call.children.isNotEmpty()
        }

        fun getTopLevelCalls(): List<Call> = instance?.topLevelCallsInternal().orEmpty()

        fun getSecondaryCall(primary: Call?): Call? = instance?.getSecondaryCallInternal(primary)

        fun getLiveOngoingCalls(excluding: Call? = null): List<Call> =
            instance?.getLiveOngoingCallsInternal(excluding).orEmpty()

        fun hasOtherLiveCalls(excluding: Call?): Boolean =
            instance?.hasOtherLiveCallsInternal(excluding) == true

        fun getCallConnectTimeMillis(call: Call?): Long =
            call?.let { connectedAtMillis(it) } ?: 0L

        fun focusCall(call: Call) {
            instance?.focusCallInternal(call)
        }

        fun canSwapCalls(primary: Call?, secondary: Call?): Boolean {
            if (primary != null && secondary != null) {
                val s1 = primary.state
                val s2 = secondary.state
                return (s1 == Call.STATE_ACTIVE && s2 == Call.STATE_HOLDING) ||
                    (s1 == Call.STATE_HOLDING && s2 == Call.STATE_ACTIVE) ||
                    (s1 == Call.STATE_HOLDING && s2 == Call.STATE_HOLDING)
            }
            return primary?.details?.can(Call.Details.CAPABILITY_SWAP_CONFERENCE) == true
        }

        fun swapCalls(primary: Call?, secondary: Call?) {
            if (primary != null && secondary != null) {
                when {
                    secondary.state == Call.STATE_HOLDING -> {
                        secondary.unhold()
                        instance?.focusCallInternal(secondary)
                    }
                    primary.state == Call.STATE_HOLDING && secondary.state == Call.STATE_ACTIVE -> {
                        primary.unhold()
                        instance?.focusCallInternal(primary)
                    }
                }
                return
            }
            if (primary?.details?.can(Call.Details.CAPABILITY_SWAP_CONFERENCE) == true) {
                primary.swapConference()
            }
        }

        fun canMergeCalls(primary: Call?, secondary: Call?): Boolean {
            if (primary == null || secondary == null || primary === secondary) return false
            if (primary.conferenceableCalls.contains(secondary) ||
                secondary.conferenceableCalls.contains(primary)
            ) {
                return true
            }
            val bothLive =
                (primary.state == Call.STATE_ACTIVE || primary.state == Call.STATE_HOLDING) &&
                    (secondary.state == Call.STATE_ACTIVE || secondary.state == Call.STATE_HOLDING)
            return bothLive &&
                (primary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true ||
                    secondary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true)
        }

        fun mergeCalls(primary: Call?, secondary: Call?) {
            if (!canMergeCalls(primary, secondary) || primary == null || secondary == null) return
            if (primary.conferenceableCalls.contains(secondary)) {
                primary.conference(secondary)
                return
            }
            if (secondary.conferenceableCalls.contains(primary)) {
                secondary.conference(primary)
                return
            }
            if (primary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) {
                primary.mergeConference()
                return
            }
            if (secondary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) {
                secondary.mergeConference()
            }
        }

        fun buildFlutterCallState(context: Context): Map<String, Any?>? {
            val call = currentCall ?: return null
            val topCalls = getTopLevelCalls()
            val callCount = topCalls.size.coerceAtLeast(1)
            val isConf = isConferenceCall(call)
            val handle = call.details?.handle
            val number = if (isConf) {
                context.getString(R.string.in_call_conference)
            } else {
                handle?.schemeSpecificPart?.trim().orEmpty()
                    .ifEmpty { context.getString(R.string.in_call_unknown) }
            }
            val baseContactName = if (isConf) {
                context.getString(R.string.in_call_conference)
            } else {
                ContactLookup.peekName(number)
                    ?: call.details?.callerDisplayName?.takeIf { it.isNotBlank() }
            }
            val displayWithCount = if (callCount > 1) {
                val base = baseContactName?.takeIf { it.isNotBlank() } ?: number
                "$base (+${callCount - 1})"
            } else {
                baseContactName
            }
            val simLabel = if (isConf) null else instance?.getSimLabelForCall(call)
            return mapOf(
                "state" to call.state,
                "number" to number,
                "contactName" to displayWithCount,
                "simLabel" to simLabel,
                "callCount" to callCount,
            )
        }
    }

    private val recorderStateListener: () -> Unit = {
        refreshForegroundNotification()
    }

    private val recorderErrorListener: (String) -> Unit = { message ->
        Toast.makeText(this, message, Toast.LENGTH_LONG).show()
    }

    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "onCreate")
        instance = this
        createNotificationChannel()
        CallRecorder.addStateListener(recorderStateListener)
        CallRecorder.addErrorListener(recorderErrorListener)
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

            val ongoingChannel = NotificationChannel(
                "ongoing_call",
                getString(R.string.notif_channel_ongoing_calls),
                NotificationManager.IMPORTANCE_LOW
            )
            manager.createNotificationChannel(ongoingChannel)
            // Channel for incoming calls (high importance + lock-screen visibility).
            val incomingChannel = NotificationChannel(
                INCOMING_CALL_CHANNEL_ID,
                getString(R.string.notif_channel_incoming_calls),
                NotificationManager.IMPORTANCE_HIGH,
            )
            incomingChannel.setSound(null, null) // System / Telecom plays ringtone for the default dialer.
            incomingChannel.lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            incomingChannel.setBypassDnd(true)
            manager.createNotificationChannel(incomingChannel)
        }
    }

    override fun onDestroy() {
        Log.d(TAG, "onDestroy")
        HardwareCallKeys.release()
        connectedAtByCall.clear()
        activeForegroundId = null
        CallRecorder.removeStateListener(recorderStateListener)
        CallRecorder.removeErrorListener(recorderErrorListener)
        pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
        pendingEndAndAnswerFallback = null
        pendingEndAndAnswerTarget = null
        pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
        pendingAutoRecordRunnable = null
        pendingAutoRecordTargetCall = null
        pendingAutoRecordGeneration++
        recordingOwnerCall = null
        CallRecorder.stopRecording(this) {
            ShizukuRecorderBridge.unbindAndDestroy(applicationContext)
        }
        instance = null
        super.onDestroy()
    }

    private val callCallbacks = mutableMapOf<Call, Call.Callback>()
    private val activeCalls = mutableListOf<Call>()
    /** Ringing call we already forced a heads-up for, so later updates stay quiet. */
    private var alertedIncomingCall: Call? = null
    /** Call-waiting caller currently shown as a popup, not on the full-screen UI. */
    private var waitingPopupCall: Call? = null
    /** Active foreground notification ID (101 ongoing, 102 waiting, 103 incoming popup). */
    private var activeForegroundId: Int? = null

    private val pendingMmiCalls = mutableSetOf<Call>()
    private val autoRecordAttemptedCalls = mutableSetOf<Call>()
    private val manualRecordArmedCalls = mutableSetOf<Call>()
    private val mainHandler = Handler(Looper.getMainLooper())

    fun ringingCall(): Call? = activeCalls.lastOrNull { isRingingState(it.state) }

    /**
     * Call a volume press should answer. [ringingCall] misses some devices
     * where the on-screen incoming call's [Call.getState] is not RINGING
     * while [Call.Details.getState] or the incoming screen still is.
     */
    fun incomingCallForHardware(): Call? {
        ringingCall()?.let { return it }
        val byDetails = activeCalls.lastOrNull { call ->
            val detailsState = try {
                call.details?.state
            } catch (_: Exception) {
                null
            } ?: return@lastOrNull false
            isRingingState(detailsState)
        }
        if (byDetails != null) return byDetails
        return InCallActivity.callShownAsIncoming()
    }

    fun liveCalls(): List<Call> = activeCalls.filter { isLiveState(it.state) }

    fun hasOtherLiveCall(call: Call): Boolean =
        activeCalls.any { it !== call && isLiveState(it.state) }

    private fun isLiveState(state: Int): Boolean = when (state) {
        Call.STATE_DISCONNECTED, Call.STATE_DISCONNECTING -> false
        else -> true
    }

    /**
     * Answer [call], or the ringing call if omitted. An already-connected call
     * is put on hold first — answering call waiting without that drops the
     * new call on most networks.
     */
    fun answerCall(call: Call? = null) {
        val target = call ?: ringingCall() ?: currentCall ?: return
        for (other in activeCalls.toList()) {
            if (other === target) continue
            when (other.state) {
                Call.STATE_ACTIVE, Call.STATE_DIALING, Call.STATE_CONNECTING -> {
                    try {
                        other.hold()
                    } catch (e: Exception) {
                        Log.w(TAG, "hold before answer failed", e)
                    }
                }
            }
        }
        try {
            target.answer(VideoProfile.STATE_AUDIO_ONLY)
        } catch (e: Exception) {
            Log.e(TAG, "answer failed", e)
        }
    }

    fun rejectCall(call: Call? = null) {
        val target = call ?: ringingCall() ?: currentCall ?: return
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                target.reject(Call.REJECT_REASON_DECLINED)
            } else {
                @Suppress("DEPRECATION")
                target.reject(false, null)
            }
        } catch (e: Exception) {
            Log.e(TAG, "reject failed", e)
        }
    }

    /**
     * Power button. A ringing call is declined so call waiting does not drop
     * the person already on the line. Otherwise the call on screen is hung up.
     */
    fun endCallFromHardware() {
        val ringing = ringingCall()
        if (ringing != null) {
            rejectCall(ringing)
            return
        }
        val target = currentCall?.takeIf { isLiveState(it.state) }
            ?: activeCalls.lastOrNull { isLiveState(it.state) }
            ?: return
        try {
            target.disconnect()
        } catch (e: Exception) {
            Log.e(TAG, "hardware end failed", e)
        }
    }

    fun isManualRecordArmed(call: Call?): Boolean = call != null && call in manualRecordArmedCalls

    fun setManualRecordArmed(call: Call?, armed: Boolean) {
        if (call == null) return
        if (armed) manualRecordArmedCalls.add(call) else manualRecordArmedCalls.remove(call)
    }

    fun startRecordingForCall(call: Call?, numberOverride: String? = null): Boolean {
        val target = call ?: currentCall
        if (target != null && target.state != Call.STATE_ACTIVE) {
            manualRecordArmedCalls.add(target)
            return false
        }
        if (CallRecorder.isRecording) {
            return target != null && recordingOwnerCall === target
        }
        val number = numberOverride ?: target?.details?.handle?.schemeSpecificPart ?: ""
        prepareForRecording()
        val ok = CallRecorder.startRecording(this, number)
        if (ok) {
            recordingOwnerCall = target
        }
        refreshForegroundNotification()
        return ok
    }

    fun stopActiveRecording(manual: Boolean = true) {
        pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
        pendingAutoRecordRunnable = null
        pendingAutoRecordTargetCall = null
        pendingAutoRecordGeneration++
        if (manual) {
            recordingOwnerCall?.let { manualRecordArmedCalls.remove(it) }
        }
        recordingOwnerCall = null
        pendingMicFgsForRecording = false
        CallRecorder.stopRecording(this)
        refreshForegroundNotification()
    }

    fun canAddAnotherCall(): Boolean {
        return try {
            canAddCall()
        } catch (_: Exception) {
            topLevelCallsInternal().size < 2
        }
    }

    fun answerWaitingAndEndCurrent(ringingCall: Call) {
        val toEnd = topLevelCallsInternal().firstOrNull {
            it !== ringingCall && it.state == Call.STATE_ACTIVE
        } ?: topLevelCallsInternal().firstOrNull {
            it !== ringingCall &&
                it.state != Call.STATE_RINGING &&
                it.state != Call.STATE_DISCONNECTED &&
                it.state != Call.STATE_DISCONNECTING
        }

        if (toEnd == null) {
            ringingCall.answer(VideoProfile.STATE_AUDIO_ONLY)
            return
        }

        pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
        pendingEndAndAnswerTarget = toEnd to ringingCall

        val fallback = Runnable {
            completePendingEndAndAnswer()
        }
        pendingEndAndAnswerFallback = fallback
        mainHandler.postDelayed(fallback, 450L)

        toEnd.disconnect()
    }

    private fun completePendingEndAndAnswer() {
        val target = pendingEndAndAnswerTarget ?: return
        pendingEndAndAnswerTarget = null
        pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
        pendingEndAndAnswerFallback = null

        val ringingCall = target.second
        if (isRingingState(ringingCall.state)) {
            try {
                ringingCall.answer(VideoProfile.STATE_AUDIO_ONLY)
            } catch (e: Exception) {
                Log.e(TAG, "Failed to answer waiting call after disconnect: ${e.message}")
            }
        }
    }

    private var incomingFallbackRunnable: Runnable? = null
    private var pendingAutoRecordRunnable: Runnable? = null
    private var pendingAutoRecordTargetCall: Call? = null
    private var pendingAutoRecordGeneration: Long = 0L
    private var recordingOwnerCall: Call? = null
    private var pendingEndAndAnswerTarget: Pair<Call, Call>? = null
    private var pendingEndAndAnswerFallback: Runnable? = null
    @Volatile
    private var pendingMicFgsForRecording: Boolean = false
    private data class CallRingMeta(var everRang: Boolean, var everActive: Boolean)
    private val callRingMeta = mutableMapOf<Call, CallRingMeta>()

    private fun setCurrentCall(call: Call?) {
        currentCall = call
        for (listener in currentCallListeners.toList()) {
            try {
                listener(call)
            } catch (_: Exception) {
            }
        }
        if (call == null) {
            pushCallStateToFlutter()
        }
    }

    private fun notifyCallsChanged() {
        for (listener in callsChangedListeners.toList()) {
            try {
                listener()
            } catch (_: Exception) {
            }
        }
    }

    private fun topLevelCallsInternal(): List<Call> {
        return activeCalls.filter {
            it.parent == null &&
                it.state != Call.STATE_DISCONNECTED &&
                it.state != Call.STATE_DISCONNECTING
        }
    }

    private fun callPriority(state: Int): Int = when (state) {
        Call.STATE_RINGING -> 0
        Call.STATE_ACTIVE -> 1
        Call.STATE_DIALING, Call.STATE_CONNECTING, Call.STATE_SELECT_PHONE_ACCOUNT -> 2
        Call.STATE_HOLDING -> 3
        else -> 4
    }

    private fun getSecondaryCallInternal(primary: Call?): Call? {
        return topLevelCallsInternal()
            .filter { it !== primary }
            .sortedBy { callPriority(it.state) }
            .firstOrNull()
    }

    private fun getLiveOngoingCallsInternal(excluding: Call?): List<Call> {
        return topLevelCallsInternal().filter {
            it !== excluding && it.state != Call.STATE_RINGING
        }
    }

    private fun hasOtherLiveCallsInternal(excluding: Call?): Boolean {
        return topLevelCallsInternal().any { it !== excluding }
    }

    private fun recordConnectTimeIfActive(call: Call) {
        noteCallTiming(call, call.state)
    }

    private fun focusCallInternal(call: Call) {
        if (call.parent != null ||
            call.state == Call.STATE_DISCONNECTED ||
            call.state == Call.STATE_DISCONNECTING
        ) {
            return
        }
        if (currentCall !== call) {
            setCurrentCall(call)
        }
        handleCallState(call, call.state)
        notifyCallsChanged()
    }

    private fun isPendingMmiCall(call: Call): Boolean {
        val raw = call.details?.handle?.schemeSpecificPart.orEmpty().filterNot { it.isWhitespace() }
        return raw.isNotEmpty() &&
            (TelUris.isUssdOrMmi(raw) || UssdHelper.isUssdOrMmiCode(raw)) &&
            call.state != Call.STATE_ACTIVE &&
            !isRingingState(call.state)
    }

    // ─── InCallService lifecycle ─────────────────────────────────────────────

    override fun onCallAdded(call: Call) {
        super.onCallAdded(call)
        Log.d(TAG, "onCallAdded: state=${call.state}, parent=${call.parent != null}")

        // USSD / MMI is not a voice call. The system phone process shows the
        // carrier session dialog; covering it with the in-call screen makes the
        // code look like a failed normal call.
        if (isPendingMmiCall(call) || TelUris.isUssdOrMmi(call.details?.handle?.schemeSpecificPart.orEmpty())) {
            Log.d(TAG, "onCallAdded: USSD/MMI, leaving the system session dialog in front")
            pendingMmiCalls.add(call)
            val callback = buildCallback()
            callCallbacks[call] = callback
            call.registerCallback(callback)
            return
        }

        if (!activeCalls.contains(call)) {
            activeCalls.add(call)
        }
        noteCallTiming(call, call.state)

        // Call waiting stays a heads-up. Switching currentCall here would replace
        // the call already on screen with the full incoming UI.
        val callWaiting = isRingingState(call.state) && hasOtherLiveCall(call)
        val shouldBecomeCurrent = !callWaiting && call.parent == null && (
            currentCall == null ||
                currentCall?.state == Call.STATE_DISCONNECTED ||
                currentCall?.state == Call.STATE_DISCONNECTING ||
                isRingingState(call.state) ||
                call.state == Call.STATE_CONNECTING ||
                call.state == Call.STATE_DIALING ||
                call.state == Call.STATE_SELECT_PHONE_ACCOUNT ||
                (call.state == Call.STATE_ACTIVE && !isRingingState(currentCall?.state ?: -1))
            )
        if (shouldBecomeCurrent) {
            setCurrentCall(call)
        }

        callRingMeta[call] = CallRingMeta(
            everRang = isRingingState(call.state),
            everActive = call.state == Call.STATE_ACTIVE,
        )

        val callback = buildCallback()
        callCallbacks[call] = callback
        call.registerCallback(callback)

        if (ShizukuRecorderBridge.isReady()) {
            ShizukuRecorderBridge.warmUpAsync(this)
        }

        if (isRingingState(call.state)) {
            LockscreenPopupActivity.userDismissed = false
            if (shouldLaunchIncomingFullScreen(call)) {
                if (isKeyguardLocked()) {
                    wakeScreenForIncomingCall()
                }
            }
            surfaceRingingCall(call)
            Handler(Looper.getMainLooper()).postDelayed({
                if (!isRingingState(call.state)) return@postDelayed
                if (InCallActivity.isIncomingUiVisible()) return@postDelayed
                InCallActivity.expectingUi = false
                updateForegroundNotification(call.state)
            }, 900L)
        } else if (call === currentCall) {
            launchInCallActivity(setExpectingUi = true)
            handleCallState(call, call.state)
        } else {
            refreshForegroundNotification()
        }
        val number = call.details?.handle?.schemeSpecificPart
        if (!number.isNullOrBlank()) {
            thread(name = "in-call-contact", isDaemon = true) {
                ContactLookup.getContactName(this, number)
                Handler(Looper.getMainLooper()).post {
                    if (!activeCalls.contains(call)) return@post
                    if (currentCall === call) {
                        handleCallState(call, call.state)
                    } else if (waitingPopupCall === call) {
                        showCallWaitingPopup(call)
                    } else {
                        refreshForegroundNotification()
                    }
                }
            }
        }
        notifyCallsChanged()
        HardwareCallKeys.sync(this)
    }

    fun prepareForRecording() {
        pendingMicFgsForRecording = true
        refreshForegroundNotification()
        pendingMicFgsForRecording = false
    }

    /**
     * A call that rings while another call is up uses the heads-up card only.
     * The first incoming call still follows the full-screen / popup setting.
     */
    private fun surfaceRingingCall(call: Call) {
        if (!isRingingState(call.state)) return
        if (hasOtherLiveCall(call)) {
            Log.d(TAG, "surfaceRingingCall: call waiting, popup only")
            if (currentCall === call) {
                val ongoing = activeCalls.lastOrNull {
                    it !== call && isLiveState(it.state) && !isRingingState(it.state)
                }
                if (ongoing != null) setCurrentCall(ongoing)
            }
            showCallWaitingPopup(call)
            return
        }
        cancelCallWaitingPopup()
        if (currentCall !== call) setCurrentCall(call)
        val activity = InCallActivity.activeInstance
        val presented = activity?.presentIncomingCall(call) == true
        if (!presented || !InCallActivity.isCallScreenShowing()) {
            if (shouldLaunchIncomingFullScreen(call)) {
                launchInCallActivity()
            } else if (
                shouldLaunchLockscreenPopup(call) &&
                !LockscreenPopupActivity.isShowing() &&
                !LockscreenPopupActivity.userDismissed
            ) {
                wakeScreenForIncomingCall()
                launchLockscreenPopupActivity()
            }
        }
        if (!InCallActivity.isIncomingUiVisible()) {
            updateForegroundNotification(call.state)
        }
    }

    /** Same CallStyle heads-up used for a normal incoming popup. No full-screen intent. */
    private fun showCallWaitingPopup(call: Call) {
        if (!isRingingState(call.state)) {
            if (waitingPopupCall === call) cancelCallWaitingPopup()
            return
        }
        val alertNow = waitingPopupCall !== call
        val handle = call.details?.handle
        val number = handle?.schemeSpecificPart ?: getString(R.string.in_call_unknown)
        val contactName = ContactLookup.peekName(number)
        val title = contactName ?: number
        val text = if (contactName != null) getString(R.string.notif_incoming_call_from, number) else getString(R.string.in_call_incoming)

        val contentIntent = inCallContentPendingIntent()
        val answerPending = inCallAnswerPendingIntent()
        val declinePending = PendingIntent.getBroadcast(
            this,
            2,
            Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_DECLINE
            },
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, INCOMING_CALL_CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        builder.setSmallIcon(android.R.drawable.sym_action_call)
            .setOngoing(true)
            .setOnlyAlertOnce(!alertNow)
            .setCategory(Notification.CATEGORY_CALL)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setContentTitle(title)
            .setContentText(text)
            .setContentIntent(contentIntent)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val person = android.app.Person.Builder()
                .setName(title)
                .setImportant(true)
                .build()
            builder.style = Notification.CallStyle.forIncomingCall(
                person,
                declinePending,
                answerPending,
            )
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            builder.addAction(
                Notification.Action.Builder(R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePending).build()
            )
            builder.addAction(
                Notification.Action.Builder(R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPending).build()
            )
        } else {
            @Suppress("DEPRECATION")
            builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePending)
            @Suppress("DEPRECATION")
            builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPending)
        }

        // Android 14+ requires CallStyle notifications without a fullScreenIntent
        // to be posted via startForeground(), otherwise NotificationManager throws
        // IllegalArgumentException and Telecom falls back to Google Dialer.
        waitingPopupCall = call
        postForegroundNotification(CALL_WAITING_NOTIFICATION_ID, builder.build())
    }

    private fun cancelCallWaitingPopup() {
        val hadWaiting = waitingPopupCall != null
        waitingPopupCall = null
        if (activeForegroundId == CALL_WAITING_NOTIFICATION_ID &&
            currentCall != null &&
            activeCalls.isNotEmpty()
        ) {
            updateForegroundNotification(currentCall!!.state)
            return
        }
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        manager.cancel(CALL_WAITING_NOTIFICATION_ID)
        if (hadWaiting && currentCall != null && activeCalls.isNotEmpty()) {
            updateForegroundNotification(currentCall!!.state)
        }
    }

    private fun cancelIncomingPopupNotification() {
        if (activeForegroundId == INCOMING_POPUP_NOTIFICATION_ID) return
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        manager.cancel(INCOMING_POPUP_NOTIFICATION_ID)
    }

    /**
     * Posts [notification] as the active foreground notification. Switching IDs
     * (101 ongoing <-> 103 incoming popup <-> 102 call waiting) forces a fresh
     * heads-up without dropping foreground state or crashing Android 14+'s
     * CallStyle validation.
     */
    private fun postForegroundNotification(id: Int, notification: Notification) {
        val previousId = activeForegroundId
        val needsMicFgs = (CallRecorder.isRecording || pendingMicFgsForRecording) &&
            CallRecorder.hasRecordPermission(this)
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                val fgsTypes = if (needsMicFgs) {
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL or ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE
                } else {
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL
                }
                try {
                    startForeground(id, notification, fgsTypes)
                } catch (e: Exception) {
                    Log.w(TAG, "startForeground(id=$id, $fgsTypes) failed, falling back to PHONE_CALL: ${e.message}")
                    startForeground(id, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL)
                }
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(
                    id,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL,
                )
            } else {
                startForeground(id, notification)
            }
            activeForegroundId = id
            if (previousId != null && previousId != id) {
                val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                manager.cancel(previousId)
            }
        } catch (e: Exception) {
            Log.e(TAG, "postForegroundNotification(id=$id) failed", e)
        }
    }

    fun refreshForegroundNotification() {
        val call = currentCall ?: return
        updateForegroundNotification(call.state)
    }

    /**
     * Heads-up CallStyle card when the incoming caller is not already on screen.
     * An ongoing call (or the dialer sitting on top of one) used to suppress
     * this, so call waiting never appeared.
     */
    private fun isKeyguardLocked(): Boolean {
        val km = getSystemService(Context.KEYGUARD_SERVICE) as KeyguardManager
        return km.isKeyguardLocked
    }

    /** Launch full-screen incoming UI instead of the heads-up card. */
    private fun shouldLaunchIncomingFullScreen(call: Call): Boolean {
        if (hasOtherLiveCall(call)) return false
        if (IncomingUiPrefs.wantsPopup(this, isKeyguardLocked())) return false
        return true
    }

    /**
     * Launch the compact floating popup activity in front of the lock screen
     * when the device is locked and the user chose Popup mode.
     */
    private fun shouldLaunchLockscreenPopup(call: Call): Boolean {
        if (hasOtherLiveCall(call)) return false
        if (!isKeyguardLocked()) return false
        return IncomingUiPrefs.wantsPopup(this, true)
    }

    private fun shouldShowIncomingPopup(): Boolean {
        if (InCallActivity.isIncomingUiVisible()) return false
        val ringing = ringingCall()
        if (ringing != null && hasOtherLiveCall(ringing)) return true
        if (InCallActivity.userLeftCallUi) return true
        if (IncomingUiPrefs.wantsPopup(this, isKeyguardLocked())) {
            return !InCallActivity.isCallScreenShowing()
        }
        val locked = isKeyguardLocked()
        // Full-screen on lock: post CallStyle + full-screen intent until the UI is up.
        if (locked) {
            return !InCallActivity.isIncomingUiVisible()
        }
        // Unlocked full-screen: heads-up fallback if the activity never appeared.
        return !InCallActivity.isCallScreenShowing() && !InCallActivity.expectingUi
    }

    /**
     * Full-screen intent launches [InCallActivity] (or [LockscreenPopupActivity]
     * in lockscreen popup mode) over the keyguard when startActivity from the
     * service is blocked.
     */
    private fun shouldAttachFullScreenIntent(): Boolean {
        if (MainActivity.isAppInForeground) return false
        if (InCallActivity.userLeftCallUi) return false
        val locked = isKeyguardLocked()
        if (!locked) return false
        if (IncomingUiPrefs.wantsPopup(this, locked)) {
            if (LockscreenPopupActivity.isShowing() || LockscreenPopupActivity.userDismissed) {
                return false
            }
        }
        if (!FullScreenIntentHelper.canUse(this)) {
            Log.w(TAG, "USE_FULL_SCREEN_INTENT not granted; lock-screen UI may not appear")
            return false
        }
        return true
    }

    /** Telecom docs: FSI needs FLAG_ACTIVITY_NO_USER_ACTION and a mutable PendingIntent. */
    private fun inCallContentPendingIntent(): PendingIntent {
        val intent = Intent(Intent.ACTION_MAIN).apply {
            setClass(this@GlyphInCallService, InCallActivity::class.java)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                Intent.FLAG_ACTIVITY_NO_USER_ACTION
        }
        return PendingIntent.getActivity(
            this,
            0,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
    }

    /**
     * Answer must start [InCallActivity] directly. A broadcast that then calls
     * startActivity is a notification trampoline, so Android drops it and the
     * preloaded Phone app (Google Dialer) is what the user sees.
     */
    private fun inCallAnswerPendingIntent(): PendingIntent {
        val intent = Intent(Intent.ACTION_MAIN).apply {
            setClass(this@GlyphInCallService, InCallActivity::class.java)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_REORDER_TO_FRONT
            putExtra(InCallActivity.EXTRA_ANSWER_CALL, true)
        }
        return PendingIntent.getActivity(
            this,
            11,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
    }

    private fun inCallFullScreenPendingIntent(): PendingIntent {
        val intent = Intent(Intent.ACTION_MAIN).apply {
            setClass(this@GlyphInCallService, InCallActivity::class.java)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                Intent.FLAG_ACTIVITY_NO_USER_ACTION
        }
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE
        } else {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        }
        return PendingIntent.getActivity(this, 10, intent, flags)
    }

    private fun lockscreenPopupFullScreenPendingIntent(): PendingIntent {
        val intent = Intent(Intent.ACTION_MAIN).apply {
            setClass(this@GlyphInCallService, LockscreenPopupActivity::class.java)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                Intent.FLAG_ACTIVITY_NO_USER_ACTION
        }
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE
        } else {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        }
        return PendingIntent.getActivity(this, 12, intent, flags)
    }

    private fun launchLockscreenPopupActivity() {
        try {
            val intent = Intent(Intent.ACTION_MAIN).apply {
                setClass(this@GlyphInCallService, LockscreenPopupActivity::class.java)
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                        Intent.FLAG_ACTIVITY_NO_USER_ACTION,
                )
            }
            startActivity(intent)
        } catch (e: Exception) {
            Log.e(TAG, "Failed to launch LockscreenPopupActivity: ${e.message}")
        }
    }

    private fun wakeScreenForIncomingCall() {
        val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
        if (pm.isInteractive) return
        @Suppress("DEPRECATION")
        val wakeLock = pm.newWakeLock(
            PowerManager.SCREEN_BRIGHT_WAKE_LOCK or PowerManager.ACQUIRE_CAUSES_WAKEUP,
            "$TAG:incoming_ring",
        )
        wakeLock.acquire(10_000L)
    }

    private fun resolveCallerTitleAndNumber(call: Call): Pair<String, String> {
        if (isConferenceCall(call)) {
            val conf = getString(R.string.in_call_conference)
            return conf to conf
        }
        val handle = call.details?.handle
        val number = handle?.schemeSpecificPart?.trim().orEmpty()
            .ifEmpty { getString(R.string.in_call_unknown) }
        val contactName = ContactLookup.peekName(number)?.takeIf { it.isNotBlank() }
            ?: call.details?.callerDisplayName?.takeIf { it.isNotBlank() }
        return (contactName ?: number) to number
    }

    private fun updateForegroundNotification(reportedState: Int) {
        val waiting = waitingPopupCall
        if (waiting != null && isRingingState(waiting.state) && activeCalls.contains(waiting)) {
            // Keep the call-waiting CallStyle popup as the active FGS notification
            // while it is still ringing (updates contact name once resolved).
            showCallWaitingPopup(waiting)
            return
        }
        val call = currentCall ?: return
        // The argument can belong to a different call (call waiting). The shade
        // timer must follow the call that is actually current.
        val state = call.state
        if (reportedState != state) {
            Log.d(TAG, "Ignoring notification state $reportedState; current call is $state")
        }
        val isMuted = latestAudioState?.isMuted ?: callAudioState?.isMuted ?: false
        val muteIconRes = if (isMuted) R.drawable.ic_mic_off else R.drawable.ic_mic_on
        val muteLabel = if (isMuted) getString(R.string.in_call_unmute) else getString(R.string.in_call_mute)

        val pendingIntent = inCallContentPendingIntent()
        val fullScreenPendingIntent =
            if (isKeyguardLocked() && IncomingUiPrefs.wantsPopup(this, true)) {
                lockscreenPopupFullScreenPendingIntent()
            } else {
                inCallFullScreenPendingIntent()
            }

        val showIncomingPopup =
            isRingingState(state) && shouldShowIncomingPopup()
        val attachFullScreenIntent =
            showIncomingPopup && shouldAttachFullScreenIntent()

        val channelId = if (showIncomingPopup) INCOMING_CALL_CHANNEL_ID else "ongoing_call"

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, channelId)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }

        // Re-alert only the first time this ringing call is shown. Later
        // updates (mute, route) must not buzz again. onlyAlertOnce on the
        // existing ongoing-call notification would swallow call waiting entirely.
        val alertNow = showIncomingPopup && alertedIncomingCall !== call
        builder.setSmallIcon(android.R.drawable.sym_action_call)
            .setOngoing(true)
            .setOnlyAlertOnce(!alertNow)
            .setCategory(Notification.CATEGORY_CALL)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            @Suppress("DEPRECATION")
            builder.setPriority(Notification.PRIORITY_MAX)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE)
        }

        val timerWhen = if (state == Call.STATE_ACTIVE || state == Call.STATE_HOLDING) {
            noteCallTiming(call, state)
            connectedAtMillis(call)
        } else {
            0L
        }

        val (title, number) = resolveCallerTitleAndNumber(call)

        if (isRingingState(state)) {
            val text = if (title != number) {
                getString(R.string.notif_incoming_call_from, number)
            } else {
                getString(R.string.in_call_incoming)
            }

            builder.setContentTitle(title)
                .setContentText(text)
                .setContentIntent(pendingIntent)

            val answerPendingIntent = inCallAnswerPendingIntent()

            val declineIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_DECLINE
            }
            val declinePendingIntent = PendingIntent.getBroadcast(
                this, 2, declineIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            if (showIncomingPopup) {
                if (attachFullScreenIntent) {
                    builder.setFullScreenIntent(fullScreenPendingIntent, true)
                }

                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    val person = android.app.Person.Builder()
                        .setName(title)
                        .setImportant(true)
                        .build()

                    builder.style = Notification.CallStyle.forIncomingCall(
                        person,
                        declinePendingIntent,
                        answerPendingIntent
                    )
                } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    val answerAction = Notification.Action.Builder(
                        R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPendingIntent
                    ).build()
                    val declineAction = Notification.Action.Builder(
                        R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePendingIntent
                    ).build()
                    builder.addAction(declineAction)
                    builder.addAction(answerAction)
                } else {
                    @Suppress("DEPRECATION")
                    builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePendingIntent)
                    @Suppress("DEPRECATION")
                    builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPendingIntent)
                }
            } else {
                if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        builder.addAction(
                            Notification.Action.Builder(
                                R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePendingIntent
                            ).build()
                        )
                        builder.addAction(
                            Notification.Action.Builder(
                                R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPendingIntent
                            ).build()
                        )
                    } else {
                        @Suppress("DEPRECATION")
                        builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_decline), declinePendingIntent)
                        @Suppress("DEPRECATION")
                        builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_answer), answerPendingIntent)
                    }
                }
            }
        } else {
            val route = latestAudioState?.route ?: callAudioState?.route ?: CallAudioState.ROUTE_EARPIECE
            val (routeIconRes, routeLabel) = when (route) {
                CallAudioState.ROUTE_SPEAKER -> R.drawable.ic_volume_up to getString(R.string.in_call_speaker)
                CallAudioState.ROUTE_BLUETOOTH -> R.drawable.ic_bluetooth to getString(R.string.in_call_bluetooth)
                else -> R.drawable.ic_phone_in_talk to getString(R.string.in_call_phone)
            }

            val otherCallsCount = topLevelCallsInternal().count { it !== call }
            val tapToReturn = getString(R.string.notif_tap_to_return)
            val text = when {
                state == Call.STATE_DIALING || state == Call.STATE_CONNECTING || state == Call.STATE_SELECT_PHONE_ACCOUNT ->
                    getString(R.string.in_call_calling)
                state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING ->
                    getString(R.string.in_call_call_ended)
                state == Call.STATE_HOLDING && otherCallsCount == 0 ->
                    "${getString(R.string.in_call_on_hold)} · $tapToReturn"
                otherCallsCount > 0 ->
                    "${otherCallsCount + 1} · $tapToReturn"
                else -> tapToReturn
            }

            val hangupIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_HANGUP
            }
            val hangupPendingIntent = PendingIntent.getBroadcast(
                this, 3, hangupIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            val toggleMuteIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_TOGGLE_MUTE
            }
            val toggleMutePendingIntent = PendingIntent.getBroadcast(
                this, 4, toggleMuteIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
            val routeIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_CYCLE_AUDIO_ROUTE
            }
            val routePendingIntent = PendingIntent.getBroadcast(
                this, 5, routeIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            builder.setContentTitle(title)
                .setContentText(text)
                .setContentIntent(pendingIntent)

            // CallStyle's ongoing layout always shows a chronometer. Use it only
            // after the call is answered so dialing/ringback does not count.
            if (timerWhen > 0L && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val person = android.app.Person.Builder()
                    .setName(title)
                    .setImportant(true)
                    .build()
                builder.style = Notification.CallStyle.forOngoingCall(person, hangupPendingIntent)
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val hangupAction = Notification.Action.Builder(
                    R.drawable.ic_call_end, getString(R.string.in_call_end), hangupPendingIntent
                ).build()
                builder.addAction(hangupAction)
            } else {
                @Suppress("DEPRECATION")
                builder.addAction(R.drawable.ic_call_end, getString(R.string.in_call_end), hangupPendingIntent)
            }

            if (timerWhen > 0L && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                // Icon-only chips under the large End button (CallStyle).
                val muteAction = Notification.Action.Builder(
                    muteIconRes, "", toggleMutePendingIntent
                ).build()
                val routeAction = Notification.Action.Builder(
                    routeIconRes, "", routePendingIntent
                ).build()
                builder.addAction(muteAction)
                builder.addAction(routeAction)
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val muteAction = Notification.Action.Builder(
                    muteIconRes, muteLabel, toggleMutePendingIntent
                ).build()
                val routeAction = Notification.Action.Builder(
                    routeIconRes, routeLabel, routePendingIntent
                ).build()
                builder.addAction(muteAction)
                builder.addAction(routeAction)
            } else {
                @Suppress("DEPRECATION")
                builder.addAction(muteIconRes, muteLabel, toggleMutePendingIntent)
                @Suppress("DEPRECATION")
                builder.addAction(routeIconRes, routeLabel, routePendingIntent)
            }
        }

        if (timerWhen > 0L) {
            builder.setWhen(timerWhen)
            builder.setShowWhen(true)
            builder.setUsesChronometer(true)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                builder.setChronometerCountDown(false)
            }
        } else {
            builder.setShowWhen(false)
            builder.setUsesChronometer(false)
        }

        val notification = builder.build()

        if (showIncomingPopup) {
            if (alertNow) {
                alertedIncomingCall = call
            }
            // Android 14+ requires CallStyle notifications to be posted through
            // startForeground() when no fullScreenIntent is attached (popup mode).
            // Using a dedicated ID (103) also ensures a fresh heads-up when
            // transitioning from the quiet ongoing notification (101).
            postForegroundNotification(INCOMING_POPUP_NOTIFICATION_ID, notification)
        } else {
            alertedIncomingCall = null
            postForegroundNotification(ONGOING_NOTIFICATION_ID, notification)
            cancelIncomingPopupNotification()
        }
    }

    override fun onCallRemoved(call: Call) {
        super.onCallRemoved(call)
        Log.d(TAG, "onCallRemoved")

        if (pendingMmiCalls.remove(call)) {
            callCallbacks.remove(call)?.let { call.unregisterCallback(it) }
            return
        }

        if (pendingEndAndAnswerTarget?.first === call) {
            completePendingEndAndAnswer()
        }

        val meta = callRingMeta.remove(call)
        val number = call.details?.handle?.schemeSpecificPart?.trim().orEmpty()
        if (meta != null && meta.everRang && !meta.everActive && number.isNotEmpty()) {
            val cause = call.details?.disconnectCause?.code ?: DisconnectCause.UNKNOWN
            if (cause != DisconnectCause.REJECTED) {
                if (MissedCallDedupe.shouldShow(number)) {
                    val appCtx = applicationContext
                    Thread {
                        try {
                            val cname = ContactLookup.getContactName(appCtx, number)
                            MissedCallNotifier.show(appCtx, number, cname, 1)
                            Log.d(TAG, "Posted missed call (fallback) for $number")
                        } catch (e: Exception) {
                            Log.w(TAG, "Failed to post missed call fallback: ${e.message}")
                        }
                    }.apply { isDaemon = true }.start()
                }
            }
        }

        callCallbacks.remove(call)?.let { call.unregisterCallback(it) }
        activeCalls.remove(call)
        if (alertedIncomingCall === call) alertedIncomingCall = null
        val waiting = waitingPopupCall
        if (waiting === call || (waiting != null && !hasOtherLiveCall(waiting))) {
            waitingPopupCall = null
        }
        forgetCallTiming(call)
        if (ringingCall() == null) {
            LockscreenPopupActivity.dismissIfShowing()
            LockscreenPopupActivity.userDismissed = false
        }
        autoRecordAttemptedCalls.remove(call)
        manualRecordArmedCalls.remove(call)

        if (pendingAutoRecordTargetCall === call) {
            pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
            pendingAutoRecordRunnable = null
            pendingAutoRecordTargetCall = null
            pendingAutoRecordGeneration++
        }

        val ownerDisconnected = recordingOwnerCall === call
        if (ownerDisconnected) {
            recordingOwnerCall = null
            pendingMicFgsForRecording = false
            CallRecorder.stopRecording(this) {
                mainHandler.post {
                    val survivor = currentCall
                    if (survivor != null &&
                        survivor !== call &&
                        survivor.state == Call.STATE_ACTIVE &&
                        survivor in activeCalls &&
                        survivor !in autoRecordAttemptedCalls &&
                        !CallRecorder.isRecording
                    ) {
                        handleCallState(survivor, Call.STATE_ACTIVE)
                    } else if (!hasOtherLiveCallsInternal(excluding = null) && !CallRecorder.isRecording) {
                        ShizukuRecorderBridge.unbindAndDestroy(applicationContext)
                    }
                }
            }
        }

        if (call !== currentCall && currentCall != null && currentCall?.state != Call.STATE_DISCONNECTED) {
            refreshForegroundNotification()
            pushCallStateToFlutter()
            notifyCallsChanged()
            return
        }

        val nextCall = pickNextCall()
        if (nextCall != null) {
            setCurrentCall(nextCall)
            handleCallState(nextCall, nextCall.state)
            if (isRingingState(nextCall.state)) {
                surfaceRingingCall(nextCall)
            } else {
                launchInCallActivity(setExpectingUi = false)
            }
            notifyCallsChanged()
        } else {
            incomingFallbackRunnable?.let { mainHandler.removeCallbacks(it) }
            incomingFallbackRunnable = null
            pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
            pendingAutoRecordRunnable = null
            pendingAutoRecordTargetCall = null
            pendingAutoRecordGeneration++
            pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
            pendingEndAndAnswerFallback = null
            pendingEndAndAnswerTarget = null
            pendingMicFgsForRecording = false
            recordingOwnerCall = null
            CallRecorder.stopRecording(this) {
                mainHandler.post {
                    if (!hasOtherLiveCallsInternal(excluding = null) && !CallRecorder.isRecording) {
                        ShizukuRecorderBridge.unbindAndDestroy(applicationContext)
                    }
                }
            }
            setCurrentCall(null)
            notifyCallsChanged()
            sendGlyphCommand("lightsOff")
            activeForegroundId = null
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                stopForeground(STOP_FOREGROUND_REMOVE)
            } else {
                @Suppress("DEPRECATION")
                stopForeground(true)
            }
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            manager.cancel(ONGOING_NOTIFICATION_ID)
            manager.cancel(CALL_WAITING_NOTIFICATION_ID)
            manager.cancel(INCOMING_POPUP_NOTIFICATION_ID)
        }
        HardwareCallKeys.sync(this)
    }

    private fun pickNextCall(excluding: Call? = null): Call? {
        val candidates = activeCalls.filter {
            it !== excluding &&
                it.parent == null &&
                it.state != Call.STATE_DISCONNECTED &&
                it.state != Call.STATE_DISCONNECTING
        }
        return candidates.firstOrNull { it.state == Call.STATE_RINGING }
            ?: candidates.firstOrNull { it.state == Call.STATE_ACTIVE }
            ?: candidates.firstOrNull {
                it.state == Call.STATE_DIALING ||
                    it.state == Call.STATE_CONNECTING ||
                    it.state == Call.STATE_SELECT_PHONE_ACCOUNT
            }
            ?: candidates.firstOrNull { it.state == Call.STATE_HOLDING }
            ?: candidates.lastOrNull()
    }

    // ─── Call state monitoring ───────────────────────────────────────────────

    private fun buildCallback(): Call.Callback = object : Call.Callback() {
        override fun onStateChanged(call: Call, state: Int) {
            Log.d(TAG, "onStateChanged: state=$state (isCurrent=${call === currentCall}, hasParent=${call.parent != null})")
            if (call in pendingMmiCalls) {
                if (state == Call.STATE_ACTIVE) {
                    pendingMmiCalls.remove(call)
                    if (!activeCalls.contains(call)) activeCalls.add(call)
                    recordConnectTimeIfActive(call)
                    setCurrentCall(call)
                    handleCallState(call, state)
                    launchInCallActivity(setExpectingUi = true)
                    notifyCallsChanged()
                }
                return
            }
            callRingMeta[call]?.let { m ->
                if (state == Call.STATE_RINGING) m.everRang = true
                if (state == Call.STATE_ACTIVE) m.everActive = true
            }
            val ussd = TelUris.isUssdOrMmi(
                call.details?.handle?.schemeSpecificPart.orEmpty(),
            )
            if (ussd) return

            noteCallTiming(call, state)
            if (pendingEndAndAnswerTarget?.first === call &&
                (state == Call.STATE_DISCONNECTED || state == Call.STATE_DISCONNECTING)
            ) {
                completePendingEndAndAnswer()
            }

            // Child calls inside a conference shouldn't stay focused as currentCall.
            if (call.parent != null) {
                if (call === currentCall) {
                    val parentOrNext = call.parent ?: pickNextCall(excluding = call)
                    if (parentOrNext != null) {
                        setCurrentCall(parentOrNext)
                        handleCallState(parentOrNext, parentOrNext.state)
                    }
                } else if (
                    state == Call.STATE_ACTIVE &&
                    !InCallActivity.isCallScreenShowing() &&
                    !InCallActivity.userLeftCallUi
                ) {
                    launchInCallActivity()
                }
                notifyCallsChanged()
                refreshForegroundNotification()
                HardwareCallKeys.sync(this@GlyphInCallService)
                return
            }

            if (isRingingState(state)) {
                surfaceRingingCall(call)
            } else if (waitingPopupCall === call) {
                cancelCallWaitingPopup()
                if (state == Call.STATE_ACTIVE) {
                    setCurrentCall(call)
                    launchInCallActivity(setExpectingUi = false)
                }
            }

            if (call === currentCall) {
                when (state) {
                    Call.STATE_DISCONNECTED,
                    Call.STATE_DISCONNECTING -> {
                        handleCallState(call, state)
                        val nextCall = pickNextCall(excluding = call)
                        if (nextCall != null) {
                            setCurrentCall(nextCall)
                            handleCallState(nextCall, nextCall.state)
                            if (isRingingState(nextCall.state)) {
                                surfaceRingingCall(nextCall)
                            }
                        }
                    }
                    Call.STATE_HOLDING -> {
                        val betterCall = topLevelCallsInternal().firstOrNull {
                            it !== call && isRingingState(it.state)
                        } ?: topLevelCallsInternal().firstOrNull {
                            it !== call && it.state == Call.STATE_ACTIVE
                        }
                        if (betterCall != null && (!isRingingState(betterCall.state) || !hasOtherLiveCall(betterCall))) {
                            setCurrentCall(betterCall)
                            handleCallState(betterCall, betterCall.state)
                        } else {
                            handleCallState(call, state)
                        }
                    }
                    else -> handleCallState(call, state)
                }
            } else {
                when (state) {
                    Call.STATE_RINGING -> Unit // Handled by surfaceRingingCall above
                    Call.STATE_DIALING,
                    Call.STATE_CONNECTING,
                    Call.STATE_SELECT_PHONE_ACCOUNT -> {
                        if (!isRingingState(currentCall?.state ?: -1)) {
                            setCurrentCall(call)
                            handleCallState(call, state)
                            launchInCallActivity(setExpectingUi = true)
                        } else {
                            refreshForegroundNotification()
                        }
                    }
                    Call.STATE_ACTIVE -> {
                        val curState = currentCall?.state ?: -1
                        if (!isRingingState(curState) &&
                            curState != Call.STATE_DIALING &&
                            curState != Call.STATE_CONNECTING
                        ) {
                            setCurrentCall(call)
                            handleCallState(call, state)
                        } else {
                            handleCallState(call, state)
                        }
                    }
                    Call.STATE_DISCONNECTED,
                    Call.STATE_DISCONNECTING -> {
                        handleCallState(call, state)
                    }
                    else -> refreshForegroundNotification()
                }
            }
            notifyCallsChanged()
            HardwareCallKeys.sync(this@GlyphInCallService)
        }

        override fun onDetailsChanged(call: Call, details: Call.Details) {
            if (TelUris.isUssdOrMmi(details.handle?.schemeSpecificPart.orEmpty())) return
            val before = connectedAtMillis(call)
            noteCallTiming(call, call.state)
            val after = connectedAtMillis(call)
            notifyCallsChanged()
            if (before != after || call === currentCall) {
                pushCallStateToFlutter()
                refreshForegroundNotification()
            }
        }

        override fun onParentChanged(call: Call, parent: Call?) {
            if (call === currentCall && parent != null) {
                setCurrentCall(parent)
                handleCallState(parent, parent.state)
            }
            notifyCallsChanged()
            refreshForegroundNotification()
        }

        override fun onChildrenChanged(call: Call, children: MutableList<Call>) {
            notifyCallsChanged()
            if (call === currentCall) {
                pushCallStateToFlutter()
                refreshForegroundNotification()
            }
        }

        override fun onConferenceableCallsChanged(call: Call, conferenceableCalls: MutableList<Call>) {
            notifyCallsChanged()
        }
        }
    }

    override fun onSilenceRinger() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            super.onSilenceRinger()
        }
        Log.d(TAG, "onSilenceRinger")
        HardwareCallKeys.onSilenceRinger(this)
    }

    override fun onCallAudioStateChanged(audioState: CallAudioState?) {
        super.onCallAudioStateChanged(audioState)
        if (audioState == null) return
        latestAudioState = audioState
        for (listener in audioStateListeners.toList()) {
            try {
                listener(audioState)
            } catch (_: Exception) {
            }
        }
        currentCall?.let { updateForegroundNotification(it.state) }
    }

    fun cycleAudioRoute() {
        val state = latestAudioState ?: callAudioState ?: return
        val supported = state.supportedRouteMask
        val bluetoothSupported = (supported and CallAudioState.ROUTE_BLUETOOTH) != 0
        val nextRoute = when (state.route) {
            CallAudioState.ROUTE_EARPIECE, CallAudioState.ROUTE_WIRED_HEADSET -> {
                CallAudioState.ROUTE_SPEAKER
            }
            CallAudioState.ROUTE_SPEAKER -> {
                if (bluetoothSupported) CallAudioState.ROUTE_BLUETOOTH else CallAudioState.ROUTE_EARPIECE
            }
            CallAudioState.ROUTE_BLUETOOTH -> CallAudioState.ROUTE_EARPIECE
            else -> CallAudioState.ROUTE_EARPIECE
        }
        setAudioRoute(nextRoute)
    }

    private fun handleCallState(call: Call, state: Int) {
        updateForegroundNotification(state)

        when (state) {
            Call.STATE_CONNECTING,
            Call.STATE_DIALING -> {
                Log.d(TAG, "handleCallState: state=$state -> lightsOnOutgoing")
                sendGlyphCommand("lightsOnOutgoing")
            }
            Call.STATE_RINGING -> {
                Log.d(TAG, "handleCallState: state=$state -> lightsOnIncoming")
                sendGlyphCommand("lightsOnIncoming")
            }

            Call.STATE_ACTIVE -> {
                Log.d(TAG, "handleCallState: state=$state -> lightsOnActiveCall")
                sendGlyphCommand("lightsOnActiveCall")
                if (call !in autoRecordAttemptedCalls && !CallRecorder.isRecording) {
                    val number = call.details?.handle?.schemeSpecificPart ?: ""
                    pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
                    val gen = ++pendingAutoRecordGeneration
                    pendingAutoRecordTargetCall = call
                    val recordTask = Runnable {
                        pendingAutoRecordRunnable = null
                        if (gen != pendingAutoRecordGeneration) return@Runnable
                        if (call !in activeCalls || call.state != Call.STATE_ACTIVE || CallRecorder.isRecording) {
                            return@Runnable
                        }
                        if (manualRecordArmedCalls.remove(call)) {
                            autoRecordAttemptedCalls.add(call)
                            startRecordingForCall(call, numberOverride = number)
                            return@Runnable
                        }
                        AutoRecordRuleEvaluator.evaluateAsync(this@GlyphInCallService, number) { shouldAuto ->
                            if (gen != pendingAutoRecordGeneration) return@evaluateAsync
                            if (call !in activeCalls || call.state != Call.STATE_ACTIVE || CallRecorder.isRecording) {
                                return@evaluateAsync
                            }
                            autoRecordAttemptedCalls.add(call)
                            if (shouldAuto) {
                                startRecordingForCall(call, numberOverride = number)
                            }
                        }
                    }
                    pendingAutoRecordRunnable = recordTask
                    mainHandler.postDelayed(recordTask, 350L)
                }
            }

            Call.STATE_DISCONNECTED,
            Call.STATE_DISCONNECTING -> {
                if (pendingAutoRecordTargetCall === call) {
                    pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
                    pendingAutoRecordRunnable = null
                    pendingAutoRecordTargetCall = null
                    pendingAutoRecordGeneration++
                }
                val ownerDisconnected = recordingOwnerCall === call
                val noOtherLive = !hasOtherLiveCallsInternal(excluding = call)
                if (ownerDisconnected || noOtherLive) {
                    recordingOwnerCall = null
                    pendingMicFgsForRecording = false
                    CallRecorder.stopRecording(this) {
                        mainHandler.post {
                            val survivor = currentCall
                            if (survivor != null &&
                                survivor !== call &&
                                survivor.state == Call.STATE_ACTIVE &&
                                survivor in activeCalls &&
                                survivor !in autoRecordAttemptedCalls &&
                                !CallRecorder.isRecording
                            ) {
                                handleCallState(survivor, Call.STATE_ACTIVE)
                            } else if (!hasOtherLiveCallsInternal(excluding = null) && !CallRecorder.isRecording) {
                                ShizukuRecorderBridge.unbindAndDestroy(applicationContext)
                            }
                        }
                    }
                }
                if (noOtherLive) {
                    Log.d(TAG, "handleCallState: state=$state -> lightsOff")
                    sendGlyphCommand("lightsOff")
                    updateForegroundNotification(state)
                }
            }
        }
        pushCallStateToFlutter()
    }

    // ─── Launch the in-call UI ───────────────────────────────────────────────

    override fun onBringToForeground(showDialpad: Boolean) {
        Log.d(TAG, "onBringToForeground showDialpad=$showDialpad")
        launchInCallActivity(showDialpad = showDialpad)
    }

    private fun launchInCallActivity(
        showDialpad: Boolean = false,
        setExpectingUi: Boolean = true,
    ) {
        try {
            if (setExpectingUi) {
                InCallActivity.expectingUi = true
            }
            InCallActivity.userLeftCallUi = false
            val intent = Intent(Intent.ACTION_MAIN).apply {
                setClass(this@GlyphInCallService, InCallActivity::class.java)
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT,
                )
                if (showDialpad) {
                    putExtra(InCallActivity.EXTRA_SHOW_IN_CALL_DIALPAD, true)
                }
                if (isKeyguardLocked() && Build.VERSION.SDK_INT < Build.VERSION_CODES.O_MR1) {
                    // Removed from newer SDKs. Still the pre-27 show-when-locked / turn-screen-on flags.
                    addFlags(0x00080000 or 0x00200000)
                }
            }
            startActivity(intent)
        } catch (e: Exception) {
            InCallActivity.expectingUi = false
            Log.e(TAG, "Failed to launch InCallActivity: ${e.message}")
        }
    }

    // ─── MethodChannel bridge → Flutter/Dart ─────────────────────────────────

    private fun sendGlyphCommand(command: String) {
        val engine: FlutterEngine? = FlutterEngineCache.getInstance().get(ENGINE_ID)
        if (engine == null) {
            Log.e(TAG, "sendGlyphCommand: Flutter engine NOT CACHED. Cannot send: $command")
            return
        }
        val messenger = engine.dartExecutor.binaryMessenger
        val channel = MethodChannel(messenger, GLYPH_CHANNEL)
        Handler(Looper.getMainLooper()).post {
            try {
                Log.d(TAG, "sendGlyphCommand: Invoking $command via MethodChannel")
                channel.invokeMethod(command, null)
            } catch (e: Exception) {
                Log.e(TAG, "sendGlyphCommand error: ${e.message}")
            }
        }
    }

    private fun getSimLabelForCall(call: Call): String? {
        val accountHandle = call.details?.accountHandle ?: return null
        val tm = getSystemService(TELECOM_SERVICE) as TelecomManager
        return try {
            tm.getPhoneAccount(accountHandle)?.label?.toString()
        } catch (_: Exception) {
            null
        }
    }

    /** Pushes the same payload as MainActivity "getCallState" so the Flutter UI can update without polling. */
    private fun pushCallStateToFlutter() {
        val engine: FlutterEngine? = FlutterEngineCache.getInstance().get(ENGINE_ID)
        if (engine == null) {
            return
        }
        val payload = buildFlutterCallState(this)
        val messenger = engine.dartExecutor.binaryMessenger
        val channel = MethodChannel(messenger, MainActivity.CHANNEL)
        Handler(Looper.getMainLooper()).post {
            try {
                channel.invokeMethod("onCallStateChanged", payload)
            } catch (e: Exception) {
                Log.e(TAG, "pushCallStateToFlutter: ${e.message}")
            }
        }
    }
}
