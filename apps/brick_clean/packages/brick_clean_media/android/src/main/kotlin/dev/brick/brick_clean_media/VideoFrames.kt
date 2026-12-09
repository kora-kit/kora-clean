package dev.brick.brick_clean_media

import android.content.ContentUris
import android.content.Context
import android.graphics.Bitmap
import android.media.MediaMetadataRetriever
import android.provider.MediaStore
import java.io.ByteArrayOutputStream

object VideoFrames {
    fun read(context: Context, id: String, percent: Int, maxSide: Int): ByteArray? {
        val mediaId = id.toLongOrNull() ?: return null
        val uri = ContentUris.withAppendedId(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, mediaId)
        val retriever = MediaMetadataRetriever()
        return try {
            retriever.setDataSource(context, uri)
            val durationMs = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull()
                ?: return null
            val timeUs = durationMs * 1000L * percent.coerceIn(0, 100) / 100L
            val frame = retriever.getScaledFrameAtTime(
                timeUs,
                MediaMetadataRetriever.OPTION_CLOSEST_SYNC,
                maxSide,
                maxSide,
            ) ?: return null
            val out = ByteArrayOutputStream()
            frame.compress(Bitmap.CompressFormat.PNG, 100, out)
            frame.recycle()
            out.toByteArray()
        } catch (error: RuntimeException) {
            null
        } catch (error: java.io.IOException) {
            null
        } finally {
            retriever.release()
        }
    }
}
