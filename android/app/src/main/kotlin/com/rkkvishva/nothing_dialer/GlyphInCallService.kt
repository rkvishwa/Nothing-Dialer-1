package com.rkkvishva.nothing_dialer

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
import android.telecom.Call
import android.telecom.CallAudioState
import android.telecom.DisconnectCause
import android.telecom.InCallService
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import android.util.Log
import android.widget.Toast
import com.rkkvishva.nothing_dialer.shizuku.ShizukuRecorderBridge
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

        var currentCall: Call? = null
            private set

        var instance: GlyphInCallService? = null
            private set

        var latestAudioState: CallAudioState? = null
            private set

        val audioStateListeners = mutableListOf<(CallAudioState) -> Unit>()
        val currentCallListeners = mutableListOf<(Call?) -> Unit>()
        val callsChangedListeners = mutableListOf<() -> Unit>()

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
            instance?.getCallConnectTimeInternal(call) ?: 0L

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
            if (primary == null) return false
            if (primary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) return true
            if (secondary?.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) return true
            if (secondary != null &&
                (primary.conferenceableCalls.contains(secondary) ||
                    secondary.conferenceableCalls.contains(primary))
            ) {
                return true
            }
            return primary.conferenceableCalls.isNotEmpty()
        }

        fun mergeCalls(primary: Call?, secondary: Call?) {
            if (primary == null) return
            if (primary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) {
                primary.mergeConference()
                return
            }
            if (secondary != null && secondary.details?.can(Call.Details.CAPABILITY_MERGE_CONFERENCE) == true) {
                secondary.mergeConference()
                return
            }
            if (secondary != null && primary.conferenceableCalls.contains(secondary)) {
                primary.conference(secondary)
                return
            }
            if (secondary != null && secondary.conferenceableCalls.contains(primary)) {
                secondary.conference(primary)
                return
            }
            primary.conferenceableCalls.firstOrNull()?.let { primary.conference(it) }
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
                ContactLookup.getContactName(context, number)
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
                "Ongoing Calls",
                NotificationManager.IMPORTANCE_LOW
            )
            manager.createNotificationChannel(ongoingChannel)

            val incomingChannel = NotificationChannel(
                "incoming_call",
                "Incoming Calls",
                NotificationManager.IMPORTANCE_HIGH
            )
            incomingChannel.setSound(null, null)
            manager.createNotificationChannel(incomingChannel)
        }
    }

    override fun onDestroy() {
        Log.d(TAG, "onDestroy")
        CallRecorder.removeStateListener(recorderStateListener)
        CallRecorder.removeErrorListener(recorderErrorListener)
        pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
        pendingEndAndAnswerFallback = null
        pendingEndAndAnswerTarget = null
        ShizukuRecorderBridge.unbindAndDestroy(this)
        instance = null
        super.onDestroy()
    }

    private val callCallbacks = mutableMapOf<Call, Call.Callback>()
    private val activeCalls = mutableListOf<Call>()
    private val pendingMmiCalls = mutableSetOf<Call>()
    private val callConnectTimes = mutableMapOf<Call, Long>()
    private val autoRecordAttemptedCalls = mutableSetOf<Call>()
    private val manualRecordArmedCalls = mutableSetOf<Call>()
    private val mainHandler = Handler(Looper.getMainLooper())

    fun isManualRecordArmed(call: Call?): Boolean = call != null && call in manualRecordArmedCalls

    fun setManualRecordArmed(call: Call?, armed: Boolean) {
        if (call == null) return
        if (armed) manualRecordArmedCalls.add(call) else manualRecordArmedCalls.remove(call)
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
        if (ringingCall.state == Call.STATE_RINGING) {
            try {
                ringingCall.answer(VideoProfile.STATE_AUDIO_ONLY)
            } catch (e: Exception) {
                Log.e(TAG, "Failed to answer waiting call after disconnect: ${e.message}")
            }
        }
    }

    private var incomingFallbackRunnable: Runnable? = null
    private var pendingAutoRecordRunnable: Runnable? = null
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
        if (call.state != Call.STATE_ACTIVE) return
        val systemConnect = call.details?.connectTimeMillis ?: 0L
        if (systemConnect > 0L) {
            callConnectTimes[call] = systemConnect
        } else {
            callConnectTimes.putIfAbsent(call, System.currentTimeMillis())
        }
    }

    private fun getCallConnectTimeInternal(call: Call?): Long {
        if (call == null) return 0L
        val systemConnect = call.details?.connectTimeMillis ?: 0L
        if (systemConnect > 0L) {
            callConnectTimes[call] = systemConnect
            return systemConnect
        }
        return callConnectTimes[call] ?: 0L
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
            UssdHelper.isUssdOrMmiCode(raw) &&
            call.state != Call.STATE_ACTIVE &&
            call.state != Call.STATE_RINGING
    }

    // ─── InCallService lifecycle ─────────────────────────────────────────────

    override fun onCallAdded(call: Call) {
        super.onCallAdded(call)
        Log.d(TAG, "onCallAdded: state=${call.state}, parent=${call.parent != null}")

        if (isPendingMmiCall(call)) {
            Log.d(TAG, "Deferring UI for transient MMI/USSD call")
            pendingMmiCalls.add(call)
            val callback = buildCallback()
            callCallbacks[call] = callback
            call.registerCallback(callback)
            return
        }

        if (!activeCalls.contains(call)) {
            activeCalls.add(call)
        }
        recordConnectTimeIfActive(call)

        val shouldBecomeCurrent = call.parent == null && (
            currentCall == null ||
                currentCall?.state == Call.STATE_DISCONNECTED ||
                currentCall?.state == Call.STATE_DISCONNECTING ||
                call.state == Call.STATE_RINGING ||
                call.state == Call.STATE_CONNECTING ||
                call.state == Call.STATE_DIALING ||
                call.state == Call.STATE_SELECT_PHONE_ACCOUNT ||
                (call.state == Call.STATE_ACTIVE && currentCall?.state != Call.STATE_RINGING)
            )
        if (shouldBecomeCurrent) {
            setCurrentCall(call)
        }

        callRingMeta[call] = CallRingMeta(
            everRang = call.state == Call.STATE_RINGING,
            everActive = call.state == Call.STATE_ACTIVE,
        )

        val callback = buildCallback()
        callCallbacks[call] = callback
        call.registerCallback(callback)

        if (ShizukuRecorderBridge.isReady()) {
            ShizukuRecorderBridge.warmUpAsync(this)
        }

        if (call === currentCall) {
            incomingFallbackRunnable?.let { mainHandler.removeCallbacks(it) }
            incomingFallbackRunnable = null

            val isRinging = call.state == Call.STATE_RINGING
            val appVisible = MainActivity.isAppInForeground || InCallActivity.isCurrentlyResumed()
            val callUiVisible = InCallActivity.isCallScreenShowing()

            if (isRinging && !appVisible && !callUiVisible) {
                InCallActivity.expectingUi = false
                handleCallState(call, call.state)
                launchInCallActivity(setExpectingUi = false)
            } else if (isRinging && callUiVisible) {
                // InCallActivity is already open (e.g. Call 1 active or proximity-blanked):
                // bind/update immediately and bring activity forward without posting heads-up.
                launchInCallActivity(setExpectingUi = false)
                handleCallState(call, call.state)
            } else {
                launchInCallActivity(setExpectingUi = true)
                handleCallState(call, call.state)

                if (isRinging) {
                    val fallback = Runnable {
                        InCallActivity.expectingUi = false
                        if (currentCall === call &&
                            call.state == Call.STATE_RINGING &&
                            shouldShowIncomingPopup()
                        ) {
                            updateForegroundNotification(Call.STATE_RINGING)
                        }
                    }
                    incomingFallbackRunnable = fallback
                    mainHandler.postDelayed(fallback, 500L)
                }
            }
        } else {
            refreshForegroundNotification()
        }
        notifyCallsChanged()
    }

    fun prepareForRecording() {
        pendingMicFgsForRecording = true
        refreshForegroundNotification()
        pendingMicFgsForRecording = false
    }

    fun refreshForegroundNotification() {
        val call = currentCall ?: return
        updateForegroundNotification(call.state)
    }

    /**
     * Heads-up CallStyle card only when the user is outside both the full-screen
     * call UI and the main dialer (which already shows the green ongoing-call bar).
     */
    private fun shouldShowIncomingPopup(): Boolean {
        return !InCallActivity.isCallScreenShowing() && !MainActivity.isAppInForeground
    }

    private fun resolveCallerTitleAndNumber(call: Call): Pair<String, String> {
        if (isConferenceCall(call)) {
            val conf = getString(R.string.in_call_conference)
            return conf to conf
        }
        val handle = call.details?.handle
        val number = handle?.schemeSpecificPart?.trim().orEmpty()
            .ifEmpty { getString(R.string.in_call_unknown) }
        val contactName = ContactLookup.getContactName(this, number)?.takeIf { it.isNotBlank() }
            ?: call.details?.callerDisplayName?.takeIf { it.isNotBlank() }
        return (contactName ?: number) to number
    }

    private fun updateForegroundNotification(state: Int) {
        val call = currentCall ?: return
        val isMuted = latestAudioState?.isMuted ?: callAudioState?.isMuted ?: false
        val muteIconRes = if (isMuted) R.drawable.ic_mic_on else R.drawable.ic_mic_off
        val muteLabel = if (isMuted) "Unmute" else "Mute"

        val intent = Intent(this, InCallActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_REORDER_TO_FRONT
        }
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val showIncomingPopup =
            state == Call.STATE_RINGING && shouldShowIncomingPopup()

        val channelId = if (showIncomingPopup) "incoming_call" else "ongoing_call"

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, channelId)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }

        builder.setSmallIcon(android.R.drawable.sym_action_call)
            .setOngoing(true)
            .setCategory(Notification.CATEGORY_CALL)

        val (title, number) = resolveCallerTitleAndNumber(call)

        if (state == Call.STATE_RINGING) {
            val text = if (title != number) "Incoming call from $number" else "Incoming call"

            builder.setContentTitle(title)
                .setContentText(text)
                .setContentIntent(pendingIntent)

            val answerIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_ANSWER
            }
            val answerPendingIntent = PendingIntent.getBroadcast(
                this, 1, answerIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            val declineIntent = Intent(this, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_DECLINE
            }
            val declinePendingIntent = PendingIntent.getBroadcast(
                this, 2, declineIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            if (showIncomingPopup) {
                builder.setFullScreenIntent(pendingIntent, true)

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
                        R.drawable.ic_call_end, "Answer", answerPendingIntent
                    ).build()
                    val declineAction = Notification.Action.Builder(
                        R.drawable.ic_call_end, "Decline", declinePendingIntent
                    ).build()
                    builder.addAction(declineAction)
                    builder.addAction(answerAction)
                } else {
                    @Suppress("DEPRECATION")
                    builder.addAction(R.drawable.ic_call_end, "Decline", declinePendingIntent)
                    @Suppress("DEPRECATION")
                    builder.addAction(R.drawable.ic_call_end, "Answer", answerPendingIntent)
                }
            } else {
                if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        builder.addAction(
                            Notification.Action.Builder(
                                R.drawable.ic_call_end, "Decline", declinePendingIntent
                            ).build()
                        )
                        builder.addAction(
                            Notification.Action.Builder(
                                R.drawable.ic_call_end, "Answer", answerPendingIntent
                            ).build()
                        )
                    } else {
                        @Suppress("DEPRECATION")
                        builder.addAction(R.drawable.ic_call_end, "Decline", declinePendingIntent)
                        @Suppress("DEPRECATION")
                        builder.addAction(R.drawable.ic_call_end, "Answer", answerPendingIntent)
                    }
                }
            }
        } else {
            val route = latestAudioState?.route ?: callAudioState?.route ?: CallAudioState.ROUTE_EARPIECE
            val (routeIconRes, routeLabel) = when (route) {
                CallAudioState.ROUTE_SPEAKER -> R.drawable.ic_volume_up to "Speaker"
                CallAudioState.ROUTE_BLUETOOTH -> R.drawable.ic_bluetooth to "Bluetooth"
                else -> R.drawable.ic_phone_in_talk to "Phone"
            }

            val otherCallsCount = topLevelCallsInternal().count { it !== call }
            val text = when {
                state == Call.STATE_DIALING || state == Call.STATE_CONNECTING -> getString(R.string.in_call_calling)
                state == Call.STATE_HOLDING && otherCallsCount == 0 -> "${getString(R.string.in_call_on_hold)} · Tap to return"
                otherCallsCount > 0 -> "${otherCallsCount + 1} calls · Tap to return"
                else -> "Tap to return to call"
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

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val person = android.app.Person.Builder()
                    .setName(title)
                    .setImportant(true)
                    .build()
                builder.style = Notification.CallStyle.forOngoingCall(person, hangupPendingIntent)
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val hangupAction = Notification.Action.Builder(
                    R.drawable.ic_call_end, "End", hangupPendingIntent
                ).build()
                builder.addAction(hangupAction)
            } else {
                @Suppress("DEPRECATION")
                builder.addAction(R.drawable.ic_call_end, "End", hangupPendingIntent)
            }

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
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

        val notification = builder.build()

        val needsMicFgs = (CallRecorder.isRecording || pendingMicFgsForRecording) &&
            CallRecorder.hasRecordPermission(this)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val fgsTypes = if (needsMicFgs) {
                ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL or ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE
            } else {
                ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL
            }
            try {
                startForeground(101, notification, fgsTypes)
            } catch (e: Exception) {
                Log.w(TAG, "startForeground($fgsTypes) failed, falling back to PHONE_CALL: ${e.message}")
                try {
                    startForeground(101, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL)
                } catch (e2: Exception) {
                    Log.e(TAG, "startForeground fallback failed: ${e2.message}")
                }
            }
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                startForeground(101, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL)
            } catch (e: Exception) {
                Log.e(TAG, "startForeground failed: ${e.message}")
            }
        } else {
            startForeground(101, notification)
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
                    val cname = ContactLookup.getContactName(this, number)
                    MissedCallNotifier.show(this, number, cname, 1)
                    Log.d(TAG, "Posted missed call (fallback) for $number")
                }
            }
        }

        callCallbacks.remove(call)?.let { call.unregisterCallback(it) }
        activeCalls.remove(call)
        callConnectTimes.remove(call)
        autoRecordAttemptedCalls.remove(call)
        manualRecordArmedCalls.remove(call)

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
            if (nextCall.state == Call.STATE_RINGING && !InCallActivity.isCurrentlyResumed()) {
                launchInCallActivity(setExpectingUi = false)
            }
            notifyCallsChanged()
        } else {
            incomingFallbackRunnable?.let { mainHandler.removeCallbacks(it) }
            incomingFallbackRunnable = null
            pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
            pendingAutoRecordRunnable = null
            pendingEndAndAnswerFallback?.let { mainHandler.removeCallbacks(it) }
            pendingEndAndAnswerFallback = null
            pendingEndAndAnswerTarget = null
            pendingMicFgsForRecording = false
            CallRecorder.stopRecording(this)
            ShizukuRecorderBridge.unbindAndDestroy(this)
            setCurrentCall(null)
            notifyCallsChanged()
            sendGlyphCommand("lightsOff")
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                stopForeground(STOP_FOREGROUND_REMOVE)
            } else {
                @Suppress("DEPRECATION")
                stopForeground(true)
            }
        }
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
            if (state == Call.STATE_ACTIVE) {
                recordConnectTimeIfActive(call)
            }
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
                }
                notifyCallsChanged()
                refreshForegroundNotification()
                return
            }

            if (call === currentCall) {
                when (state) {
                    Call.STATE_DISCONNECTED,
                    Call.STATE_DISCONNECTING -> {
                        val nextCall = pickNextCall(excluding = call)
                        if (nextCall != null) {
                            pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
                            pendingAutoRecordRunnable = null
                            setCurrentCall(nextCall)
                            handleCallState(nextCall, nextCall.state)
                            if (nextCall.state == Call.STATE_RINGING && !InCallActivity.isCallScreenShowing()) {
                                launchInCallActivity(setExpectingUi = false)
                            }
                        } else {
                            handleCallState(call, state)
                        }
                    }
                    Call.STATE_HOLDING -> {
                        val betterCall = topLevelCallsInternal().firstOrNull {
                            it !== call && it.state == Call.STATE_RINGING
                        } ?: topLevelCallsInternal().firstOrNull {
                            it !== call && it.state == Call.STATE_ACTIVE
                        }
                        if (betterCall != null) {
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
                    Call.STATE_RINGING -> {
                        setCurrentCall(call)
                        handleCallState(call, state)
                        launchInCallActivity(setExpectingUi = false)
                    }
                    Call.STATE_DIALING,
                    Call.STATE_CONNECTING,
                    Call.STATE_SELECT_PHONE_ACCOUNT -> {
                        if (currentCall?.state != Call.STATE_RINGING) {
                            setCurrentCall(call)
                            handleCallState(call, state)
                            launchInCallActivity(setExpectingUi = true)
                        } else {
                            refreshForegroundNotification()
                        }
                    }
                    Call.STATE_ACTIVE -> {
                        val curState = currentCall?.state
                        if (curState != Call.STATE_RINGING &&
                            curState != Call.STATE_DIALING &&
                            curState != Call.STATE_CONNECTING
                        ) {
                            setCurrentCall(call)
                            handleCallState(call, state)
                        } else {
                            refreshForegroundNotification()
                        }
                    }
                    else -> refreshForegroundNotification()
                }
            }
            notifyCallsChanged()
        }

        override fun onDetailsChanged(call: Call, details: Call.Details) {
            if (details.connectTimeMillis > 0L) {
                callConnectTimes[call] = details.connectTimeMillis
            }
            notifyCallsChanged()
            if (call === currentCall) {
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
                if (autoRecordAttemptedCalls.add(call)) {
                    val number = call.details?.handle?.schemeSpecificPart ?: ""
                    pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
                    val recordTask = Runnable {
                        pendingAutoRecordRunnable = null
                        if (currentCall === call && call.state == Call.STATE_ACTIVE) {
                            val shouldRecord = manualRecordArmedCalls.remove(call) ||
                                AutoRecordRuleEvaluator.shouldAutoRecord(this@GlyphInCallService, number)
                            if (shouldRecord) {
                                prepareForRecording()
                                CallRecorder.startRecording(this@GlyphInCallService, number)
                                refreshForegroundNotification()
                            }
                        }
                    }
                    pendingAutoRecordRunnable = recordTask
                    mainHandler.postDelayed(recordTask, 350L)
                }
            }

            Call.STATE_DISCONNECTED,
            Call.STATE_DISCONNECTING -> {
                if (!hasOtherLiveCallsInternal(excluding = call)) {
                    Log.d(TAG, "handleCallState: state=$state -> lightsOff")
                    pendingAutoRecordRunnable?.let { mainHandler.removeCallbacks(it) }
                    pendingAutoRecordRunnable = null
                    pendingMicFgsForRecording = false
                    sendGlyphCommand("lightsOff")
                    CallRecorder.stopRecording(this)
                    updateForegroundNotification(state)
                }
            }
        }
        pushCallStateToFlutter()
    }

    // ─── Launch the in-call UI ───────────────────────────────────────────────

    private fun launchInCallActivity(setExpectingUi: Boolean = true) {
        try {
            if (setExpectingUi) {
                InCallActivity.expectingUi = true
            }
            InCallActivity.userLeftCallUi = false
            val intent = Intent(this, InCallActivity::class.java).apply {
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT
                )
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
