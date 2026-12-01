package com.rkkvishva.nothing_dialer.shizuku

import android.content.ComponentName
import android.content.Context
import android.content.ServiceConnection
import android.content.pm.PackageManager
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.util.Log
import com.rkkvishva.nothing_dialer.BuildConfig
import rikka.shizuku.Shizuku
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

/**
 * Manages Shizuku availability, permission requests, and binding/unbinding of
 * [ShizukuCallRecorderService].
 */
object ShizukuRecorderBridge {
    private const val TAG = "ShizukuRecorderBridge"
    private const val SHIZUKU_PACKAGE = "moe.shizuku.privileged.api"
    private const val REQUEST_CODE_SHIZUKU = 9101
    private const val SERVICE_TAG = "nothing_dialer_call_audio_capture"
    private const val PROCESS_SUFFIX = "shizuku_recorder"

    private val lock = Any()
    private val mainHandler = Handler(Looper.getMainLooper())

    @Volatile
    private var boundService: ICallAudioCaptureService? = null

    @Volatile
    private var bindingInProgress = false

    @Volatile
    private var activeUserServiceArgs: Shizuku.UserServiceArgs? = null

    private var connectionLatch: CountDownLatch? = null
    private var pendingPermCallback: ((Boolean) -> Unit)? = null
    private var listenersRegistered = false

    private val permResultListener = Shizuku.OnRequestPermissionResultListener { requestCode, grantResult ->
        if (requestCode == REQUEST_CODE_SHIZUKU) {
            val granted = grantResult == PackageManager.PERMISSION_GRANTED
            val cb = synchronized(lock) {
                val c = pendingPermCallback
                pendingPermCallback = null
                c
            }
            mainHandler.post { cb?.invoke(granted) }
        }
    }

    private val binderDeadListener = Shizuku.OnBinderDeadListener {
        Log.w(TAG, "Shizuku binder died")
        synchronized(lock) {
            boundService = null
            bindingInProgress = false
            connectionLatch?.countDown()
            connectionLatch = null
        }
    }

    private val serviceConnection = object : ServiceConnection {
        override fun onServiceConnected(name: ComponentName?, binder: IBinder?) {
            val iface = binder?.let { ICallAudioCaptureService.Stub.asInterface(it) }
            Log.i(TAG, "UserService connected: valid=${iface != null}")
            synchronized(lock) {
                boundService = iface
                bindingInProgress = false
                connectionLatch?.countDown()
                connectionLatch = null
            }
        }

        override fun onServiceDisconnected(name: ComponentName?) {
            Log.i(TAG, "UserService disconnected")
            synchronized(lock) {
                boundService = null
                bindingInProgress = false
                connectionLatch?.countDown()
                connectionLatch = null
            }
        }
    }

    private fun ensureListeners() {
        synchronized(lock) {
            if (listenersRegistered) return
            listenersRegistered = true
            try {
                Shizuku.addRequestPermissionResultListener(permResultListener)
                Shizuku.addBinderDeadListener(binderDeadListener)
            } catch (t: Throwable) {
                Log.w(TAG, "Failed adding Shizuku listeners: ${t.message}")
            }
        }
    }

    fun isShizukuInstalled(context: Context): Boolean {
        return try {
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.TIRAMISU) {
                context.packageManager.getPackageInfo(
                    SHIZUKU_PACKAGE,
                    PackageManager.PackageInfoFlags.of(0L),
                )
            } else {
                @Suppress("DEPRECATION")
                context.packageManager.getPackageInfo(SHIZUKU_PACKAGE, 0)
            }
            true
        } catch (_: Exception) {
            false
        }
    }

    fun openShizukuApp(context: Context): Boolean {
        return try {
            val intent = context.packageManager.getLaunchIntentForPackage(SHIZUKU_PACKAGE) ?: return false
            intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
            context.startActivity(intent)
            true
        } catch (e: Exception) {
            Log.w(TAG, "Failed launching Shizuku app: ${e.message}")
            false
        }
    }

    fun isBinderAlive(): Boolean {
        return try {
            Shizuku.pingBinder()
        } catch (_: Throwable) {
            false
        }
    }

    fun hasPermission(): Boolean {
        if (!isBinderAlive()) return false
        return try {
            if (Shizuku.isPreV11()) false
            else Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED
        } catch (_: Throwable) {
            false
        }
    }

    fun isReady(): Boolean = isBinderAlive() && hasPermission()

    fun getStatusMap(context: Context): Map<String, Any?> {
        val installed = isShizukuInstalled(context)
        val binderAlive = isBinderAlive()
        val permGranted = hasPermission()
        val uid = if (binderAlive) {
            try {
                Shizuku.getUid()
            } catch (_: Throwable) {
                null
            }
        } else {
            null
        }
        return mapOf(
            "shizukuInstalled" to installed,
            "shizukuBinderAlive" to binderAlive,
            "shizukuPermissionGranted" to permGranted,
            "shizukuUid" to uid,
        )
    }

    fun requestPermission(callback: (Boolean) -> Unit) {
        ensureListeners()
        if (!isBinderAlive()) {
            mainHandler.post { callback(false) }
            return
        }
        try {
            if (Shizuku.isPreV11()) {
                mainHandler.post { callback(false) }
                return
            }
            if (Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED) {
                mainHandler.post { callback(true) }
                return
            }
            synchronized(lock) {
                pendingPermCallback = callback
            }
            Shizuku.requestPermission(REQUEST_CODE_SHIZUKU)
        } catch (t: Throwable) {
            Log.w(TAG, "requestPermission failed: ${t.message}")
            synchronized(lock) { pendingPermCallback = null }
            mainHandler.post { callback(false) }
        }
    }

    private fun getOrCreateArgs(context: Context): Shizuku.UserServiceArgs {
        activeUserServiceArgs?.let { return it }
        val comp = ComponentName(context.packageName, ShizukuCallRecorderService::class.java.name)
        val args = Shizuku.UserServiceArgs(comp)
            .tag(SERVICE_TAG)
            .daemon(false)
            .processNameSuffix(PROCESS_SUFFIX)
            .debuggable(BuildConfig.DEBUG)
            .version(BuildConfig.VERSION_CODE.coerceAtLeast(1))
        activeUserServiceArgs = args
        return args
    }

    /**
     * Initiates binding asynchronously without blocking the calling thread.
     * Safe to invoke from the main thread in [GlyphInCallService].
     */
    fun warmUpAsync(context: Context) {
        if (!isReady()) return
        ensureListeners()
        synchronized(lock) {
            val existing = boundService
            if (existing != null && existing.asBinder().pingBinder()) {
                return
            }
            if (bindingInProgress) return
            bindingInProgress = true
            connectionLatch = CountDownLatch(1)
        }
        val appCtx = context.applicationContext
        mainHandler.post {
            try {
                Shizuku.bindUserService(getOrCreateArgs(appCtx), serviceConnection)
            } catch (t: Throwable) {
                Log.w(TAG, "warmUpAsync bindUserService failed: ${t.message}")
                synchronized(lock) {
                    bindingInProgress = false
                    connectionLatch?.countDown()
                    connectionLatch = null
                }
            }
        }
    }

    /**
     * Returns an active [ICallAudioCaptureService], binding and awaiting if needed.
     * MUST NOT be called from [Looper.getMainLooper] because Shizuku delivers
     * [ServiceConnection.onServiceConnected] on the main thread.
     */
    fun getServiceBlocking(context: Context, timeoutMs: Long = 2500L): ICallAudioCaptureService? {
        if (!isReady()) return null
        ensureListeners()

        val existing = synchronized(lock) { boundService }
        if (existing != null) {
            val alive = try {
                existing.asBinder().pingBinder()
            } catch (_: Throwable) {
                false
            }
            if (alive) return existing
            synchronized(lock) { boundService = null }
        }

        if (Looper.myLooper() == Looper.getMainLooper()) {
            Log.w(TAG, "getServiceBlocking called on main thread; returning null to avoid deadlock")
            warmUpAsync(context)
            return null
        }

        val latch: CountDownLatch
        val shouldInitiateBind: Boolean
        synchronized(lock) {
            val again = boundService
            if (again != null && try { again.asBinder().pingBinder() } catch (_: Throwable) { false }) {
                return again
            }
            if (bindingInProgress && connectionLatch != null) {
                latch = connectionLatch!!
                shouldInitiateBind = false
            } else {
                bindingInProgress = true
                latch = CountDownLatch(1)
                connectionLatch = latch
                shouldInitiateBind = true
            }
        }

        if (shouldInitiateBind) {
            val appCtx = context.applicationContext
            mainHandler.post {
                try {
                    Shizuku.bindUserService(getOrCreateArgs(appCtx), serviceConnection)
                } catch (t: Throwable) {
                    Log.w(TAG, "bindUserService failed: ${t.message}")
                    synchronized(lock) {
                        bindingInProgress = false
                        connectionLatch?.countDown()
                        connectionLatch = null
                    }
                }
            }
        }

        try {
            latch.await(timeoutMs, TimeUnit.MILLISECONDS)
        } catch (_: InterruptedException) {}

        return synchronized(lock) {
            val svc = boundService
            if (svc != null && try { svc.asBinder().pingBinder() } catch (_: Throwable) { false }) {
                svc
            } else {
                null
            }
        }
    }

    fun unbindAndDestroy(context: Context) {
        val args = synchronized(lock) {
            boundService = null
            bindingInProgress = false
            connectionLatch?.countDown()
            connectionLatch = null
            activeUserServiceArgs ?: getOrCreateArgs(context.applicationContext)
        }
        mainHandler.post {
            try {
                if (isBinderAlive()) {
                    Shizuku.unbindUserService(args, serviceConnection, true)
                }
            } catch (t: Throwable) {
                Log.w(TAG, "unbindUserService failed: ${t.message}")
            }
        }
    }
}
