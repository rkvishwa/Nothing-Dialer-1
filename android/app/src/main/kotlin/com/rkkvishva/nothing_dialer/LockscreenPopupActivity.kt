package com.rkkvishva.nothing_dialer

import android.app.Activity
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.telecom.Call
import android.telecom.TelecomManager
import android.text.TextUtils
import android.util.Log
import android.util.TypedValue
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.view.animation.DecelerateInterpolator
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import kotlin.concurrent.thread

/**
 * Floating incoming-call popup displayed in front of the lock screen when the
 * user chooses "Popup" for locked incoming calls.
 *
 * Android's SystemUI suppresses floating notification heads-up banners over
 * the keyguard and requires unlocking before launching an activity from a
 * lock-screen notification tap. Showing this compact wallpaper-backed popup
 * over the lock screen keeps the notification visible before unlocking;
 * tapping the card expands directly into full-screen [InCallActivity],
 * Answer answers and opens [InCallActivity], and Decline rejects the call.
 */
class LockscreenPopupActivity : Activity() {

    companion object {
        private const val TAG = "LockscreenPopupActivity"

        @Volatile
        var activeInstance: LockscreenPopupActivity? = null

        /** Set when the user explicitly dismisses or expands the popup for the current ring. */
        @Volatile
        var userDismissed: Boolean = false

        fun isShowing(): Boolean {
            val inst = activeInstance ?: return false
            return !inst.isFinishing && inst.isResumedState
        }

        fun dismissIfShowing() {
            val inst = activeInstance ?: return
            if (!inst.isFinishing) {
                inst.runOnUiThread {
                    if (!inst.isFinishing) {
                        inst.finishSilently()
                    }
                }
            }
        }
    }

    private var boundCall: Call? = null
    private var isResumedState = false
    private var hasActed = false
    private var photoLoadGeneration = 0

    private lateinit var rootLayout: FrameLayout
    private lateinit var cardContainer: LinearLayout
    private lateinit var avatarContainer: ContactAvatarFrameLayout
    private lateinit var avatarImage: ImageView
    private lateinit var avatarInitial: TextView
    private lateinit var nameText: TextView
    private lateinit var subtitleText: TextView

    private val mainHandler = Handler(Looper.getMainLooper())

    private val callCallback = object : Call.Callback() {
        override fun onStateChanged(call: Call, state: Int) {
            runOnUiThread {
                if (!GlyphInCallService.isRingingState(state)) {
                    finishSilently()
                } else {
                    refreshCallerInfo(call)
                }
            }
        }
    }

    private val currentCallListener: (Call?) -> Unit = { call ->
        runOnUiThread {
            val ringing = GlyphInCallService.instance?.ringingCall()
                ?: call?.takeIf { GlyphInCallService.isRingingState(it.state) }
            if (ringing == null) {
                finishSilently()
            } else {
                bindToCall(ringing)
            }
        }
    }

    private val unlockReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == Intent.ACTION_USER_PRESENT) {
                // Device unlocked: hand back to the system CallStyle notification.
                finishSilently()
                GlyphInCallService.instance?.refreshForegroundNotification()
            }
        }
    }
    private var unlockReceiverRegistered = false

    override fun attachBaseContext(newBase: Context) {
        super.attachBaseContext(DialerLocale.wrap(newBase))
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        ensureOverKeyguard()
        window.addFlags(
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON or
                WindowManager.LayoutParams.FLAG_SHOW_WALLPAPER,
        )

        activeInstance = this
        hasActed = false

        val call = resolveRingingCall()
        if (call == null) {
            finishSilently()
            return
        }

        buildUi()
        configureSystemBars()
        bindToCall(call)
        registerUnlockReceiver()

        // Slide-down heads-up entrance
        cardContainer.alpha = 0f
        cardContainer.translationY = -dp(32).toFloat()
        cardContainer.animate()
            .alpha(1f)
            .translationY(0f)
            .setDuration(220L)
            .setInterpolator(DecelerateInterpolator())
            .start()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        ensureOverKeyguard()
        hasActed = false
        val call = resolveRingingCall()
        if (call == null) {
            finishSilently()
            return
        }
        bindToCall(call)
    }

    override fun onResume() {
        super.onResume()
        isResumedState = true
        activeInstance = this
        ensureOverKeyguard()
        if (!GlyphInCallService.currentCallListeners.contains(currentCallListener)) {
            GlyphInCallService.currentCallListeners.add(currentCallListener)
        }
        val call = resolveRingingCall()
        if (call == null) {
            finishSilently()
            return
        }
        bindToCall(call)
        focusForHardwareKeys()
    }

    override fun onPause() {
        super.onPause()
        isResumedState = false
    }

    override fun onDestroy() {
        super.onDestroy()
        isResumedState = false
        if (activeInstance === this) activeInstance = null
        GlyphInCallService.currentCallListeners.remove(currentCallListener)
        boundCall?.let {
            try {
                it.unregisterCallback(callCallback)
            } catch (_: Exception) {
            }
        }
        boundCall = null
        unregisterUnlockReceiver()
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        userDismissed = true
        finishSilently()
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val isVolume = event.keyCode == KeyEvent.KEYCODE_VOLUME_UP ||
            event.keyCode == KeyEvent.KEYCODE_VOLUME_DOWN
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

    private fun handleVolumeAnswerKey(): Boolean {
        val service = GlyphInCallService.instance ?: return false
        if (!HardwareCallKeys.answerWithVolume(this)) return false
        if (service.incomingCallForHardware() == null) return false
        HardwareCallKeys.answerFromVolume(service, fromUserKey = true)
        return true
    }

    private fun focusForHardwareKeys() {
        val decor = window.decorView
        decor.isFocusable = true
        decor.isFocusableInTouchMode = true
        decor.requestFocus()
    }

    private fun ensureOverKeyguard() {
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

    private fun configureSystemBars() {
        WindowCompat.setDecorFitsSystemWindows(window, false)
        @Suppress("DEPRECATION")
        window.statusBarColor = Color.TRANSPARENT
        @Suppress("DEPRECATION")
        window.navigationBarColor = Color.TRANSPARENT
        val controller = WindowInsetsControllerCompat(window, window.decorView)
        controller.isAppearanceLightStatusBars = false
        controller.isAppearanceLightNavigationBars = false

        ViewCompat.setOnApplyWindowInsetsListener(rootLayout) { _, insets ->
            val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            val lp = cardContainer.layoutParams as FrameLayout.LayoutParams
            lp.topMargin = bars.top + dp(12)
            cardContainer.layoutParams = lp
            insets
        }
        ViewCompat.requestApplyInsets(rootLayout)
    }

    private fun resolveRingingCall(): Call? {
        val service = GlyphInCallService.instance
        service?.ringingCall()?.let { return it }
        val current = GlyphInCallService.currentCall
        return current?.takeIf { GlyphInCallService.isRingingState(it.state) }
    }

    private fun bindToCall(call: Call) {
        if (boundCall !== call) {
            boundCall?.let {
                try {
                    it.unregisterCallback(callCallback)
                } catch (_: Exception) {
                }
            }
            boundCall = call
            call.registerCallback(callCallback)
        }
        refreshCallerInfo(call)
    }

    private fun buildUi() {
        val isDark = (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
            Configuration.UI_MODE_NIGHT_YES

        val cardBgColor = if (isDark) Color.parseColor("#1D1D20") else Color.parseColor("#F8F8FA")
        val cardStrokeColor = if (isDark) Color.parseColor("#2EFFFFFF") else Color.parseColor("#18000000")
        val primaryTextColor = if (isDark) Color.WHITE else Color.parseColor("#1C1B1F")
        val secondaryTextColor = if (isDark) Color.parseColor("#B8B8BE") else Color.parseColor("#5A5A62")
        val avatarBgColor = if (isDark) Color.parseColor("#2E3138") else Color.parseColor("#E3E5EA")
        val avatarTextColor = if (isDark) Color.WHITE else Color.parseColor("#1C1B1F")

        rootLayout = FrameLayout(this).apply {
            layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            )
            // Subtle lock-screen scrim over the live wallpaper so the card stands out cleanly.
            setBackgroundColor(Color.argb(115, 0, 0, 0))
        }

        val cardBackground = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(24).toFloat()
            setColor(cardBgColor)
            setStroke(dp(1), cardStrokeColor)
        }

        val maxCardWidth = minOf(resources.displayMetrics.widthPixels - dp(24), dp(420))
        cardContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = cardBackground
            elevation = dp(14).toFloat()
            setPadding(dp(16), dp(14), dp(16), dp(14))
            isClickable = true
            isFocusable = true
            layoutParams = FrameLayout.LayoutParams(
                maxCardWidth,
                FrameLayout.LayoutParams.WRAP_CONTENT,
                Gravity.TOP or Gravity.CENTER_HORIZONTAL,
            ).apply {
                topMargin = dp(44)
            }
            setOnClickListener { openFullScreen(answerCall = false) }
            setOnTouchListener { v, event ->
                when (event.action) {
                    MotionEvent.ACTION_DOWN -> {
                        v.animate().scaleX(0.985f).scaleY(0.985f).setDuration(90L).start()
                    }
                    MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                        v.animate().scaleX(1f).scaleY(1f).setDuration(120L).start()
                    }
                }
                false
            }
        }

        // ── Header row: Avatar + Name / Subtitle ──
        val headerRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            )
        }

        val avatarSize = dp(46)
        avatarContainer = ContactAvatarFrameLayout(this).apply {
            layoutParams = LinearLayout.LayoutParams(avatarSize, avatarSize)
            setBackgroundColor(avatarBgColor)
            avatarShape = ContactPhotoHelper.getAvatarShape(this@LockscreenPopupActivity)
            avatarStyle = ContactPhotoHelper.getAvatarStyle(this@LockscreenPopupActivity)
        }

        avatarInitial = TextView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            gravity = Gravity.CENTER
            setTextColor(avatarTextColor)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f)
            typeface = Typeface.DEFAULT_BOLD
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
        }

        avatarImage = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT,
            )
            scaleType = ImageView.ScaleType.CENTER_CROP
            visibility = View.GONE
        }

        avatarContainer.addView(avatarInitial)
        avatarContainer.addView(avatarImage)

        val textColumn = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                0,
                LinearLayout.LayoutParams.WRAP_CONTENT,
                1f,
            ).apply {
                marginStart = dp(12)
            }
        }

        nameText = TextView(this).apply {
            setTextColor(primaryTextColor)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f)
            typeface = Typeface.DEFAULT_BOLD
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            DialerTypefaces.apply(this, DialerTypefaces.Role.primary)
        }

        subtitleText = TextView(this).apply {
            setTextColor(secondaryTextColor)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(2)
            }
            DialerTypefaces.apply(this, DialerTypefaces.Role.secondary)
        }

        textColumn.addView(nameText)
        textColumn.addView(subtitleText)

        headerRow.addView(avatarContainer)
        headerRow.addView(textColumn)

        // ── Action buttons row: Decline + Answer pills ──
        val actionsRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(14)
            }
        }

        val declineButton = buildPillButton(
            label = getString(R.string.in_call_decline),
            iconRes = R.drawable.ic_handset_decline_bold,
            fillColor = Color.parseColor("#D93025"),
            onClick = { declineCall() },
        ).apply {
            layoutParams = LinearLayout.LayoutParams(0, dp(44), 1f).apply {
                marginEnd = dp(6)
            }
        }

        val answerButton = buildPillButton(
            label = getString(R.string.in_call_answer),
            iconRes = R.drawable.ic_handset_answer_bold,
            fillColor = Color.parseColor("#1E8E3E"),
            onClick = { openFullScreen(answerCall = true) },
        ).apply {
            layoutParams = LinearLayout.LayoutParams(0, dp(44), 1f).apply {
                marginStart = dp(6)
            }
        }

        actionsRow.addView(declineButton)
        actionsRow.addView(answerButton)

        cardContainer.addView(headerRow)
        cardContainer.addView(actionsRow)
        rootLayout.addView(cardContainer)
        setContentView(rootLayout)
    }

    private fun buildPillButton(
        label: String,
        iconRes: Int,
        fillColor: Int,
        onClick: () -> Unit,
    ): LinearLayout {
        val pillBg = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(22).toFloat()
            setColor(fillColor)
        }
        return LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            background = pillBg
            isClickable = true
            isFocusable = true
            setPadding(dp(12), 0, dp(12), 0)
            setOnClickListener { onClick() }
            setOnTouchListener { v, event ->
                when (event.action) {
                    MotionEvent.ACTION_DOWN -> v.alpha = 0.85f
                    MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> v.alpha = 1f
                }
                false
            }

            val icon = ImageView(this@LockscreenPopupActivity).apply {
                layoutParams = LinearLayout.LayoutParams(dp(18), dp(18)).apply {
                    marginEnd = dp(8)
                }
                setImageResource(iconRes)
                setColorFilter(Color.WHITE)
            }

            val text = TextView(this@LockscreenPopupActivity).apply {
                text = label
                setTextColor(Color.WHITE)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
                typeface = Typeface.DEFAULT_BOLD
                maxLines = 1
                ellipsize = TextUtils.TruncateAt.END
                DialerTypefaces.apply(this, DialerTypefaces.Role.button)
            }

            addView(icon)
            addView(text)
        }
    }

    private fun refreshCallerInfo(call: Call) {
        val number = call.details?.handle?.schemeSpecificPart?.takeIf { it.isNotBlank() }
            ?: getString(R.string.in_call_unknown)
        val cachedName = ContactLookup.peekName(number)
        applyCallerTexts(call, number, cachedName)

        val generation = ++photoLoadGeneration
        val needsNameLookup = !ContactLookup.isResolved(number)
        val wantsPhoto = ContactPhotoHelper.shouldShowPhotos(this)

        if (!needsNameLookup && !wantsPhoto) return

        val appContext = applicationContext
        thread(name = "lockscreen-popup-lookup", isDaemon = true) {
            val resolvedName = if (needsNameLookup) {
                ContactLookup.getContactName(appContext, number)
            } else {
                cachedName
            }
            val photoBitmap = if (wantsPhoto && number.isNotBlank()) {
                val uri = ContactPhotoHelper.loadContactPhotoUri(appContext, number)
                if (uri != null) ContactPhotoHelper.loadBitmap(appContext, uri, 256) else null
            } else {
                null
            }
            mainHandler.post {
                if (isFinishing || generation != photoLoadGeneration) return@post
                applyCallerTexts(call, number, resolvedName)
                if (photoBitmap != null) {
                    avatarImage.setImageBitmap(photoBitmap)
                    avatarImage.visibility = View.VISIBLE
                    avatarInitial.visibility = View.GONE
                } else {
                    avatarImage.setImageDrawable(null)
                    avatarImage.visibility = View.GONE
                    avatarInitial.visibility = View.VISIBLE
                }
            }
        }
    }

    private fun applyCallerTexts(call: Call, number: String, contactName: String?) {
        val hideNumber = FlutterPrefs.getBool(this, "hide_contact_number_incoming") == true
        val hideSim = FlutterPrefs.getBool(this, "hide_calling_sim_incoming") == true
        val simLabel = if (hideSim) null else getSimLabelForCall(call)

        val displayTitle = contactName ?: number
        nameText.text = displayTitle

        val incomingLabel = getString(R.string.in_call_incoming)
        val parts = mutableListOf(incomingLabel)
        if (contactName != null && !hideNumber && number.isNotBlank()) {
            parts.add(number)
        }
        if (!simLabel.isNullOrBlank()) {
            parts.add(simLabel)
        }
        subtitleText.text = parts.joinToString(" · ")

        val firstChar = displayTitle.firstOrNull { it.isLetterOrDigit() }?.uppercaseChar()
        avatarInitial.text = firstChar?.toString() ?: "?"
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

    private fun openFullScreen(answerCall: Boolean) {
        if (hasActed) return
        hasActed = true
        userDismissed = true
        try {
            InCallActivity.expectingUi = true
            InCallActivity.userLeftCallUi = false
            val intent = Intent(Intent.ACTION_MAIN).apply {
                setClass(this@LockscreenPopupActivity, InCallActivity::class.java)
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT,
                )
                if (answerCall) {
                    putExtra(InCallActivity.EXTRA_ANSWER_CALL, true)
                }
            }
            startActivity(intent)
        } catch (e: Exception) {
            InCallActivity.expectingUi = false
            Log.e(TAG, "Failed to open full-screen InCallActivity", e)
        }
        finishSilently()
    }

    private fun declineCall() {
        if (hasActed) return
        hasActed = true
        userDismissed = true
        val service = GlyphInCallService.instance
        if (service != null) {
            service.rejectCall(boundCall)
        } else {
            try {
                boundCall?.reject(false, null)
            } catch (e: Exception) {
                Log.w(TAG, "Direct reject failed", e)
            }
        }
        finishSilently()
    }

    private fun finishSilently() {
        if (!isFinishing) {
            finish()
            @Suppress("DEPRECATION")
            overridePendingTransition(0, 0)
        }
    }

    private fun registerUnlockReceiver() {
        if (unlockReceiverRegistered) return
        val filter = IntentFilter(Intent.ACTION_USER_PRESENT)
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(unlockReceiver, filter, RECEIVER_NOT_EXPORTED)
            } else {
                registerReceiver(unlockReceiver, filter)
            }
            unlockReceiverRegistered = true
        } catch (e: Exception) {
            Log.w(TAG, "Failed to register unlock receiver", e)
        }
    }

    private fun unregisterUnlockReceiver() {
        if (!unlockReceiverRegistered) return
        unlockReceiverRegistered = false
        try {
            unregisterReceiver(unlockReceiver)
        } catch (_: Exception) {
        }
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_DIP,
            value.toFloat(),
            resources.displayMetrics,
        ).toInt()
}
