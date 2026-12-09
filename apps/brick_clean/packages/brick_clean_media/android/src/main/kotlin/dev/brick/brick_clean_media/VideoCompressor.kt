package dev.brick.brick_clean_media

import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.net.Uri
import android.os.Environment
import android.os.Handler
import android.provider.MediaStore
import androidx.media3.common.MediaItem
import androidx.media3.common.MimeTypes
import androidx.media3.effect.Presentation
import androidx.media3.transformer.Composition
import androidx.media3.transformer.DefaultEncoderFactory
import androidx.media3.transformer.EditedMediaItem
import androidx.media3.transformer.Effects
import androidx.media3.transformer.ExportException
import androidx.media3.transformer.ExportResult
import androidx.media3.transformer.ProgressHolder
import androidx.media3.transformer.Transformer
import androidx.media3.transformer.VideoEncoderSettings
import java.io.File
import java.util.concurrent.Executor

class VideoCompressor(
    private val context: Context,
    private val main: Handler,
    private val worker: Executor,
    private val onProgress: (Double) -> Unit,
    private val onDone: (Outcome) -> Unit,
) {
    sealed interface Outcome {
        data class Written(val id: String, val size: Long) : Outcome
        data object Cancelled : Outcome
        data object Unreadable : Outcome
        data object Failed : Outcome
    }

    private var transformer: Transformer? = null
    private var output: File? = null
    @Volatile
    private var finished = false

    fun start(id: String, bitrate: Int, shortSide: Int) {
        val mediaId = id.toLongOrNull()
        if (mediaId == null) {
            finish(Outcome.Unreadable)
            return
        }
        val source = ContentUris.withAppendedId(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, mediaId)
        val file = File.createTempFile("conversion", ".mp4", context.cacheDir)
        output = file
        val encoder = DefaultEncoderFactory.Builder(context)
            .setRequestedVideoEncoderSettings(VideoEncoderSettings.Builder().setBitrate(bitrate).build())
            .build()
        val built = Transformer.Builder(context)
            .setVideoMimeType(MimeTypes.VIDEO_H264)
            .setEncoderFactory(encoder)
            .addListener(object : Transformer.Listener {
                override fun onCompleted(composition: Composition, exportResult: ExportResult) {
                    worker.execute {
                        val written = publish(source, file)
                        main.post { finish(written ?: Outcome.Failed) }
                    }
                }

                override fun onError(
                    composition: Composition,
                    exportResult: ExportResult,
                    exportException: ExportException,
                ) {
                    finish(Outcome.Failed)
                }
            })
            .build()
        transformer = built
        val item = EditedMediaItem.Builder(MediaItem.fromUri(source))
            .setEffects(Effects(listOf(), listOf(Presentation.createForShortSide(shortSide))))
            .build()
        built.start(item, file.path)
        poll()
    }

    fun cancel() {
        transformer?.cancel()
        finish(Outcome.Cancelled)
    }

    private fun poll() {
        val active = transformer ?: return
        if (finished) return
        val holder = ProgressHolder()
        if (active.getProgress(holder) == Transformer.PROGRESS_STATE_AVAILABLE) {
            onProgress(holder.progress / 100.0)
        }
        main.postDelayed({ poll() }, 500)
    }

    private fun finish(outcome: Outcome) {
        if (finished) return
        finished = true
        output?.delete()
        transformer = null
        onDone(outcome)
    }

    private fun publish(source: Uri, file: File): Outcome.Written? {
        val resolver = context.contentResolver
        val taken = resolver.query(source, arrayOf(MediaStore.Video.Media.DATE_TAKEN), null, null, null)?.use {
            if (it.moveToFirst()) it.getLong(0) else null
        }
        val values = ContentValues().apply {
            put(MediaStore.Video.Media.DISPLAY_NAME, "brick_clean_${System.currentTimeMillis()}.mp4")
            put(MediaStore.Video.Media.MIME_TYPE, MimeTypes.VIDEO_MP4)
            put(MediaStore.Video.Media.RELATIVE_PATH, Environment.DIRECTORY_MOVIES)
            put(MediaStore.Video.Media.IS_PENDING, 1)
            if (taken != null) put(MediaStore.Video.Media.DATE_TAKEN, taken)
        }
        val target = resolver.insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, values) ?: return null
        return try {
            resolver.openOutputStream(target)?.use { out -> file.inputStream().use { it.copyTo(out) } }
                ?: throw java.io.IOException("no output")
            if (finished) throw java.io.IOException("cancelled")
            resolver.update(target, ContentValues().apply { put(MediaStore.Video.Media.IS_PENDING, 0) }, null, null)
            Outcome.Written(ContentUris.parseId(target).toString(), file.length())
        } catch (error: java.io.IOException) {
            resolver.delete(target, null, null)
            null
        }
    }
}
