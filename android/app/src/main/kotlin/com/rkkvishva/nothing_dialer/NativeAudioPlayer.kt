package com.rkkvishva.nothing_dialer

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioDeviceInfo
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.MediaMetadataRetriever
import android.media.MediaPlayer
import android.net.Uri
import android.os.Build
import android.util.Log
import java.io.File

object NativeAudioPlayer {
    private const val TAG = "NativeAudioPlayer"
    private var mediaPlayer: MediaPlayer? = null
    private var currentPath: String? = null
    private var isSpeakerActive: Boolean = true
    private var isCompleted: Boolean = false
    private var focusRequest: AudioFocusRequest? = null

    fun play(context: Context, path: String, speaker: Boolean, positionMs: Int = 0): Boolean {
        val appContext = context.applicationContext
        return try {
            val isContentUri = path.startsWith("content://")
            if (!isContentUri) {
                val file = File(path)
                if (!file.exists()) {
                    Log.e(TAG, "File does not exist: $path")
                    return false
                }
            }

            if (mediaPlayer != null && currentPath == path) {
                isCompleted = false
                requestPlaybackFocus(appContext)
                applyAudioRouting(appContext, speaker)
                mediaPlayer?.apply {
                    if (positionMs > 0 && Math.abs(currentPosition - positionMs) > 500) {
                        seekTo(positionMs)
                    } else if (currentPosition >= duration && duration > 0) {
                        seekTo(0)
                    }
                    start()
                }
                return true
            }

            stop()
            requestPlaybackFocus(appContext)
            applyAudioRouting(appContext, speaker)

            val player = MediaPlayer().apply {
                if (isContentUri) {
                    setDataSource(appContext, Uri.parse(path))
                } else {
                    setDataSource(path)
                }
                setAudioAttributes(buildAudioAttributes(speaker))
                prepare()
                if (positionMs > 0) {
                    seekTo(positionMs)
                }
                setOnCompletionListener { mp ->
                    isCompleted = true
                    try {
                        mp.seekTo(0)
                    } catch (_: Exception) {}
                    restoreAudioRouting(appContext)
                    abandonPlaybackFocus(appContext)
                }
                start()
            }

            mediaPlayer = player
            currentPath = path
            isSpeakerActive = speaker
            isCompleted = false
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to play audio: ${e.message}", e)
            stop(context = appContext)
            false
        }
    }

    fun pause(): Boolean {
        return try {
            if (mediaPlayer?.isPlaying == true) {
                mediaPlayer?.pause()
            }
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to pause: ${e.message}")
            false
        }
    }

    fun seek(positionMs: Int): Boolean {
        return try {
            isCompleted = false
            mediaPlayer?.seekTo(positionMs)
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to seek: ${e.message}")
            false
        }
    }

    fun stop(expectedPath: String? = null, context: Context? = null): Boolean {
        if (expectedPath != null && currentPath != null && currentPath != expectedPath) {
            return true
        }
        return try {
            mediaPlayer?.apply {
                if (isPlaying) {
                    stop()
                }
                reset()
                release()
            }
            mediaPlayer = null
            currentPath = null
            isCompleted = false
            if (context != null) {
                restoreAudioRouting(context.applicationContext)
                abandonPlaybackFocus(context.applicationContext)
            }
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to stop: ${e.message}")
            mediaPlayer = null
            currentPath = null
            isCompleted = false
            false
        }
    }

    fun setAudioRoute(context: Context, speaker: Boolean): Boolean {
        val appContext = context.applicationContext
        val routeChanged = isSpeakerActive != speaker
        isSpeakerActive = speaker
        applyAudioRouting(appContext, speaker)

        val player = mediaPlayer
        val path = currentPath
        if (routeChanged && player != null && path != null) {
            val wasPlaying = try { player.isPlaying } catch (_: Exception) { false }
            val pos = try { player.currentPosition } catch (_: Exception) { 0 }
            if (wasPlaying) {
                return play(appContext, path, speaker, pos)
            }
        }
        return true
    }

    private fun buildAudioAttributes(speaker: Boolean): AudioAttributes {
        return AudioAttributes.Builder()
            .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
            .setUsage(
                if (speaker) AudioAttributes.USAGE_MEDIA
                else AudioAttributes.USAGE_VOICE_COMMUNICATION
            )
            .build()
    }

    private fun applyAudioRouting(context: Context, speaker: Boolean) {
        if (GlyphInCallService.currentCall != null) return
        try {
            val am = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                if (speaker) {
                    am.clearCommunicationDevice()
                    am.mode = AudioManager.MODE_NORMAL
                } else {
                    am.mode = AudioManager.MODE_IN_COMMUNICATION
                    val earpiece = am.availableCommunicationDevices.firstOrNull {
                        it.type == AudioDeviceInfo.TYPE_BUILTIN_EARPIECE
                    }
                    if (earpiece != null) {
                        am.setCommunicationDevice(earpiece)
                    }
                }
            } else {
                am.mode = if (speaker) AudioManager.MODE_NORMAL else AudioManager.MODE_IN_COMMUNICATION
                @Suppress("DEPRECATION")
                am.isSpeakerphoneOn = speaker
            }
        } catch (e: Exception) {
            Log.w(TAG, "applyAudioRouting failed: ${e.message}")
        }
    }

    private fun restoreAudioRouting(context: Context) {
        if (GlyphInCallService.currentCall != null) return
        try {
            val am = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                am.clearCommunicationDevice()
            } else {
                @Suppress("DEPRECATION")
                am.isSpeakerphoneOn = false
            }
            am.mode = AudioManager.MODE_NORMAL
        } catch (_: Exception) {}
    }

    private fun requestPlaybackFocus(context: Context) {
        try {
            val am = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val req = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT)
                    .setAudioAttributes(buildAudioAttributes(isSpeakerActive))
                    .build()
                focusRequest = req
                am.requestAudioFocus(req)
            } else {
                @Suppress("DEPRECATION")
                am.requestAudioFocus(
                    null,
                    AudioManager.STREAM_MUSIC,
                    AudioManager.AUDIOFOCUS_GAIN_TRANSIENT
                )
            }
        } catch (_: Exception) {}
    }

    private fun abandonPlaybackFocus(context: Context) {
        try {
            val am = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                focusRequest?.let { am.abandonAudioFocusRequest(it) }
                focusRequest = null
            }
        } catch (_: Exception) {}
    }

    fun getPlaybackState(): Map<String, Any> {
        val player = mediaPlayer
        val isPlaying = try {
            player?.isPlaying == true
        } catch (_: Exception) {
            false
        }
        val pos = try {
            player?.currentPosition ?: 0
        } catch (_: Exception) {
            0
        }
        return mapOf(
            "isPlaying" to isPlaying,
            "positionMs" to pos,
            "completed" to isCompleted,
            "path" to (currentPath ?: "")
        )
    }

    fun getAudioDuration(context: Context, path: String): Map<String, Any> {
        val isContentUri = path.startsWith("content://")
        if (!isContentUri) {
            val file = File(path)
            if (!file.exists()) return mapOf("durationMs" to 0)
        }

        var retriever: MediaMetadataRetriever? = null
        return try {
            retriever = MediaMetadataRetriever()
            if (isContentUri) {
                retriever.setDataSource(context, Uri.parse(path))
            } else {
                retriever.setDataSource(path)
            }
            val durationStr = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)
            val durationMs = durationStr?.toIntOrNull() ?: 0
            mapOf("durationMs" to durationMs)
        } catch (e: Exception) {
            Log.e(TAG, "Error reading duration: ${e.message}")
            mapOf("durationMs" to 0)
        } finally {
            try {
                retriever?.release()
            } catch (_: Exception) {}
        }
    }
}
