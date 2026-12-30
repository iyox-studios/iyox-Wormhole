package com.iyox.wormhole

import android.content.ContentValues
import android.media.MediaScannerConnection
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import android.view.WindowManager
import android.webkit.MimeTypeMap
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.util.Locale
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    companion object {
        const val CHANNEL = "com.iyox.wormhole/platform"
        private const val COPY_BUFFER_SIZE = 64 * 1024
        private const val MAX_COLLISION_ATTEMPTS = 10_000
    }

    private val ioExecutor = Executors.newSingleThreadExecutor()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveToDownloads" -> {
                        val sourcePath = call.argument<String>("sourcePath")
                        val fileName = call.argument<String>("fileName")
                        if (sourcePath.isNullOrEmpty() || fileName.isNullOrEmpty()) {
                            result.error(
                                "INVALID_ARGS",
                                "sourcePath and fileName are required",
                                null
                            )
                            return@setMethodCallHandler
                        }
                        ioExecutor.execute {
                            try {
                                val savedName = saveFileToDownloads(File(sourcePath), fileName)
                                runOnUiThread { result.success(savedName) }
                            } catch (e: Exception) {
                                runOnUiThread {
                                    result.error(
                                        "SAVE_FAILED",
                                        e.message ?: "Failed to save file to Downloads",
                                        null
                                    )
                                }
                            }
                        }
                    }
                    "setKeepScreenOn" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        runOnUiThread {
                            if (enabled) {
                                window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                            } else {
                                window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                            }
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        ioExecutor.shutdown()
        super.onDestroy()
    }

    private fun resolveMimeType(fileName: String): String {
        val ext = fileName.substringAfterLast('.', "").lowercase(Locale.ROOT)
        if (ext.isEmpty()) return "application/octet-stream"
        return MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext)
            ?: "application/octet-stream"
    }

    private fun findFreeFile(dir: File, fileName: String): File {
        val direct = File(dir, fileName)
        if (!direct.exists()) return direct

        val dot = fileName.lastIndexOf('.')
        val stem = if (dot > 0) fileName.substring(0, dot) else fileName
        val ext = if (dot > 0) fileName.substring(dot) else ""

        for (index in 1..MAX_COLLISION_ATTEMPTS) {
            val candidate = File(dir, "$stem ($index)$ext")
            if (!candidate.exists()) return candidate
        }
        throw IllegalStateException("Could not find a free filename for $fileName")
    }

    private fun saveFileToDownloads(sourceFile: File, fileName: String): String {
        val mimeType = resolveMimeType(fileName)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                put(MediaStore.Downloads.MIME_TYPE, mimeType)
                put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS)
                put(MediaStore.Downloads.IS_PENDING, 1)
            }

            val resolver = applicationContext.contentResolver
            val collection = MediaStore.Downloads.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
            val uri = resolver.insert(collection, values)
                ?: throw IllegalStateException("Failed to create MediaStore download entry")

            try {
                resolver.openOutputStream(uri, "w")?.use { output ->
                    FileInputStream(sourceFile).use { input ->
                        input.copyTo(output, COPY_BUFFER_SIZE)
                    }
                    output.flush()
                } ?: throw IllegalStateException("Failed to open MediaStore output stream")

                val done = ContentValues().apply {
                    put(MediaStore.Downloads.IS_PENDING, 0)
                }
                resolver.update(uri, done, null, null)

                val displayName = resolver.query(
                    uri,
                    arrayOf(MediaStore.Downloads.DISPLAY_NAME),
                    null,
                    null,
                    null
                )?.use { cursor ->
                    if (cursor.moveToFirst()) cursor.getString(0) else null
                }
                return displayName ?: fileName
            } catch (t: Throwable) {
                resolver.delete(uri, null, null)
                throw t
            }
        } else {
            @Suppress("DEPRECATION")
            val downloadsDir = Environment.getExternalStoragePublicDirectory(
                Environment.DIRECTORY_DOWNLOADS
            )
            if (!downloadsDir.exists() && !downloadsDir.mkdirs()) {
                throw IllegalStateException("Failed to create Downloads directory")
            }

            val targetFile = findFreeFile(downloadsDir, fileName)
            try {
                FileInputStream(sourceFile).use { input ->
                    FileOutputStream(targetFile).use { output ->
                        input.copyTo(output, COPY_BUFFER_SIZE)
                        output.flush()
                    }
                }
            } catch (t: Throwable) {
                targetFile.delete()
                throw t
            }

            MediaScannerConnection.scanFile(
                applicationContext,
                arrayOf(targetFile.absolutePath),
                arrayOf(mimeType),
                null
            )
            return targetFile.name
        }
    }
}
