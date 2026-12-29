package dev.verdor.verdor_mobile

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ContentProvider
import android.content.ContentResolver
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.Cursor
import android.database.MatrixCursor
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Matrix
import android.hardware.biometrics.BiometricManager
import android.hardware.biometrics.BiometricPrompt
import android.media.ExifInterface
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.os.ext.SdkExtensions
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.webkit.MimeTypeMap
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileNotFoundException
import java.io.InputStream
import java.lang.ref.WeakReference
import java.security.KeyStore
import java.util.UUID
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

/**
 * 零第三方依赖的受限相机临时文件 [ContentProvider]（仅开放 `cacheDir/camera_captures/` 单层文件读写）。
 *
 * 依据 `design/0096`、`plan/0101` 与 `spec/0019`：
 * - 严禁导出（`android:exported="false"`），仅通过 `FLAG_GRANT_WRITE_URI_PERMISSION` 临时授予系统相机；
 * - 严格校验单层路径段与 `canonicalPath` 前缀，彻底阻断路径穿越攻击。
 */
class VerdorCameraFileProvider : ContentProvider() {
    companion object {
        private const val CAMERA_DIR_NAME = "camera_captures"
        private const val STALE_MS = 15 * 60 * 1000L

        fun authority(context: Context): String = "${context.packageName}.camera_provider"

        fun createTempCaptureFile(context: Context): File {
            val dir = File(context.cacheDir, CAMERA_DIR_NAME).apply { mkdirs() }
            val now = System.currentTimeMillis()
            dir.listFiles()?.forEach { child ->
                if (child.isFile && now - child.lastModified() > STALE_MS) {
                    runCatching { child.delete() }
                }
            }
            val token = UUID.randomUUID().toString().replace("-", "").take(10)
            return File(dir, "capture_${now}_$token.jpg").apply {
                createNewFile()
            }
        }

        fun uriForFile(context: Context, file: File): Uri {
            return Uri.Builder()
                .scheme(ContentResolver.SCHEME_CONTENT)
                .authority(authority(context))
                .appendPath(file.name)
                .build()
        }
    }

    override fun onCreate(): Boolean = true

    override fun getType(uri: Uri): String = "image/jpeg"

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?
    ): Cursor {
        val file = resolveSafeFile(uri)
        val cols = projection ?: arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE)
        val outCols = ArrayList<String>(cols.size)
        val outVals = ArrayList<Any?>(cols.size)
        for (col in cols) {
            when (col) {
                OpenableColumns.DISPLAY_NAME -> {
                    outCols.add(OpenableColumns.DISPLAY_NAME)
                    outVals.add(file.name)
                }
                OpenableColumns.SIZE -> {
                    outCols.add(OpenableColumns.SIZE)
                    outVals.add(if (file.exists()) file.length() else 0L)
                }
            }
        }
        return MatrixCursor(outCols.toTypedArray(), 1).apply {
            addRow(outVals.toTypedArray())
        }
    }

    override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor {
        val file = resolveSafeFile(uri)
        val parsedMode = ParcelFileDescriptor.parseMode(mode)
        val writes = (parsedMode and ParcelFileDescriptor.MODE_WRITE_ONLY) != 0 ||
            (parsedMode and ParcelFileDescriptor.MODE_READ_WRITE) != 0
        if (writes && !file.exists()) {
            file.parentFile?.mkdirs()
            runCatching { file.createNewFile() }
        }
        if (!file.exists()) {
            throw FileNotFoundException("Camera capture file does not exist")
        }
        return ParcelFileDescriptor.open(file, parsedMode)
    }

    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int {
        val file = resolveSafeFile(uri)
        return if (file.exists() && file.delete()) 1 else 0
    }

    override fun insert(uri: Uri, values: ContentValues?): Uri? {
        throw UnsupportedOperationException("Insert is not supported")
    }

    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?
    ): Int {
        throw UnsupportedOperationException("Update is not supported")
    }

    private fun resolveSafeFile(uri: Uri): File {
        val ctx = context ?: throw SecurityException("Provider context unavailable")
        val segments = uri.pathSegments
        if (segments.size != 1) {
            throw SecurityException("Only single-level capture files are allowed")
        }
        val fileName = segments[0]
        if (fileName.isBlank() ||
            fileName == "." ||
            fileName == ".." ||
            fileName.contains('/') ||
            fileName.contains('\\')
        ) {
            throw SecurityException("Illegal capture file name")
        }
        val cameraDir = File(ctx.cacheDir, CAMERA_DIR_NAME).apply { mkdirs() }
        val canonicalDirPrefix = cameraDir.canonicalPath + File.separator
        val candidate = File(cameraDir, fileName)
        if (!candidate.canonicalPath.startsWith(canonicalDirPrefix)) {
            throw SecurityException("Path traversal blocked")
        }
        return candidate
    }
}

/**
 * 幽篁移动端 Android 原生能力桥接（Android Keystore AES-256-GCM / 真实系统 BiometricPrompt /
 * 持续进度实况通知 / 零依赖系统扫码探测 / DeepLink / 零权限系统媒体与文档采集）。
 *
 * 依据 `design/0018`、`design/0047`、`design/0096`、`plan/0101` 与 `spec/0019`：
 * - 修复历史生物识别假通过漏洞：严格绑定当前 Activity 调起 API 28+ 原生 `BiometricPrompt`，
 *   硬件不可用、未录入或用户取消必返回 `false`；
 * - 持续进度实况通知检查 `POST_NOTIFICATIONS` 与通知开关，拒绝授权时返回 `false` 降级应用内胶囊；
 * - 媒体与文档采集零新增运行时权限：不声明 `CAMERA` / `READ_MEDIA_IMAGES` / `READ_EXTERNAL_STORAGE`，
 *   统一使用系统 Photo Picker、`ACTION_IMAGE_CAPTURE`（受限 `VerdorCameraFileProvider`）与 `ACTION_OPEN_DOCUMENT`。
 */
object VerdorNativePlugin {
    private const val KEYSTORE_PROVIDER = "AndroidKeyStore"
    private const val KEY_ALIAS = "verdor_mobile_aes_gcm_key"
    private const val PREFS_NAME = "verdor_mobile_secure_prefs"
    private const val GCM_IV_LEN = 12
    private const val GCM_TAG_BITS = 128
    private const val LIVE_CHANNEL_ID = "verdor_mobile_live_progress"
    private const val LIVE_NOTIFICATION_ID = 8001

    private const val REQ_CODE_QR_SCAN = 8421
    private const val REQ_CODE_PICK_PHOTOS = 8422
    private const val REQ_CODE_CAPTURE_CAMERA = 8423
    private const val REQ_CODE_PICK_DOCUMENTS = 8424

    private const val DEFAULT_IMAGE_MAX_BYTES = 10 * 1024 * 1024
    private const val DEFAULT_DOCUMENT_MAX_BYTES = 4 * 1024 * 1024
    private const val THUMBNAIL_MAX_DIMENSION = 320
    private const val THUMBNAIL_MAX_BYTES = 196_608

    private const val ARCHIVE_DISALLOWED_MESSAGE = "暂不支持直接发送压缩包或磁盘镜像附件"
    private const val FILE_TOO_LARGE_MESSAGE = "所选文件超出单次发送上限，请挑选更小的文件。"

    private val DISALLOWED_ARCHIVE_SUFFIXES = listOf(
        ".zip", ".tar", ".gz", ".tgz", ".bz2", ".xz", ".7z",
        ".rar", ".zst", ".dmg", ".iso", ".pkg"
    )

    private val mainHandler = Handler(Looper.getMainLooper())
    private val ioExecutor = Executors.newSingleThreadExecutor { runnable ->
        Thread(runnable, "verdor-media-picker-io").apply { isDaemon = true }
    }

    private var activityRef: WeakReference<Activity>? = null
    private var systemChannel: MethodChannel? = null
    private var pendingInitialDeepLink: String? = null
    private var pendingQrResult: MethodChannel.Result? = null
    @Volatile
    private var pendingMediaRequest: PendingMediaRequest? = null

    private class PendingMediaRequest(
        val maxItems: Int,
        val maxBytesPerItem: Int,
        val cameraTempFile: File? = null,
        private val channelResult: MethodChannel.Result
    ) {
        private val settled = AtomicBoolean(false)

        fun replySuccess(items: List<Map<String, Any>>) {
            if (settled.compareAndSet(false, true)) {
                val deliver = Runnable {
                    runCatching { channelResult.success(items) }
                }
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    deliver.run()
                } else {
                    mainHandler.post(deliver)
                }
            }
        }

        fun replyError(code: String, message: String) {
            if (settled.compareAndSet(false, true)) {
                val deliver = Runnable {
                    runCatching { channelResult.error(code, message, null) }
                }
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    deliver.run()
                } else {
                    mainHandler.post(deliver)
                }
            }
        }
    }

    private class MediaProcessException(
        val code: String,
        override val message: String
    ) : Exception(message)

    fun attachActivity(activity: Activity) {
        activityRef = WeakReference(activity)
    }

    fun detachActivity(activity: Activity) {
        if (activityRef?.get() === activity) {
            activityRef = null
        }
    }

    private fun resetStalePendingRequests() {
        val staleMedia = pendingMediaRequest
        pendingMediaRequest = null
        if (staleMedia != null) {
            runCatching { staleMedia.cameraTempFile?.delete() }
            staleMedia.replySuccess(emptyList())
        }

        val staleQr = pendingQrResult
        pendingQrResult = null
        if (staleQr != null) {
            val settleQr = Runnable {
                runCatching { staleQr.success(null) }
            }
            if (Looper.myLooper() == Looper.getMainLooper()) {
                settleQr.run()
            } else {
                mainHandler.post(settleQr)
            }
        }
    }

    fun register(activity: Activity, flutterEngine: FlutterEngine) {
        resetStalePendingRequests()
        attachActivity(activity)
        val context = activity.applicationContext
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)

        MethodChannel(messenger, "dev.verdor.mobile/secure_storage")
            .setMethodCallHandler { call, result ->
                val key = call.argument<String>("key")
                if (key.isNullOrEmpty()) {
                    result.error("INVALID_ARG", "Missing key", null)
                    return@setMethodCallHandler
                }
                try {
                    when (call.method) {
                        "read" -> {
                            val encoded = prefs.getString(key, null)
                            result.success(encoded?.let { decrypt(it) })
                        }
                        "write" -> {
                            val value = call.argument<String>("value") ?: ""
                            prefs.edit().putString(key, encrypt(value)).apply()
                            result.success(null)
                        }
                        "delete" -> {
                            prefs.edit().remove(key).apply()
                            result.success(null)
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("STORAGE_ERROR", e.message, null)
                }
            }

        MethodChannel(messenger, "dev.verdor.mobile/biometric")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "canAuthenticate" -> result.success(canUseBiometric(context))
                    "authenticate" -> {
                        val reason = call.argument<String>("reason") ?: "确认高风险操作"
                        runBiometricPrompt(reason, result)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(messenger, "dev.verdor.mobile/live_activity")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "startOrUpdate" -> {
                        val title = call.argument<String>("title") ?: "幽篁"
                        val detail = call.argument<String>("detail") ?: "任务进行中"
                        val badge = call.argument<String>("badgeLabel") ?: "运行中"
                        result.success(showLiveNotification(context, title, detail, badge))
                    }
                    "end" -> {
                        cancelLiveNotification(context)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(messenger, "dev.verdor.mobile/qr_scanner")
            .setMethodCallHandler { call, result ->
                if (call.method != "scanPairingQr") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                launchSystemQrScanner(result)
            }

        MethodChannel(messenger, "dev.verdor.mobile/push")
            .setMethodCallHandler { call, result ->
                if (call.method == "getToken") {
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }

        val sysChannel = MethodChannel(messenger, "dev.verdor.mobile/system")
        systemChannel = sysChannel
        sysChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "openUrl" -> {
                    val rawUrl = call.argument<String>("url") ?: ""
                    val parsed = runCatching { Uri.parse(rawUrl) }.getOrNull()
                    val scheme = parsed?.scheme?.lowercase()
                    if (parsed == null || (scheme != "https" && scheme != "http")) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    try {
                        val intent = Intent(Intent.ACTION_VIEW, parsed).apply {
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        }
                        context.startActivity(intent)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "getInitialDeepLink" -> {
                    val value = pendingInitialDeepLink
                    pendingInitialDeepLink = null
                    result.success(value)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, "dev.verdor.mobile/media_picker")
            .setMethodCallHandler { call, result ->
                if (call.method != "pickMedia") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                handlePickMediaCall(call, result)
            }
    }

    fun handleIncomingIntent(intent: Intent?) {
        val raw = intent?.dataString ?: return
        if (!raw.startsWith("verdor://", ignoreCase = true)) return
        val channel = systemChannel
        if (channel != null) {
            channel.invokeMethod("onDeepLink", raw)
        } else {
            pendingInitialDeepLink = raw
        }
    }

    fun handleActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        return when (requestCode) {
            REQ_CODE_QR_SCAN -> {
                val callback = pendingQrResult
                pendingQrResult = null
                if (callback != null) {
                    if (resultCode == Activity.RESULT_OK && data != null) {
                        val scanned = data.getStringExtra("SCAN_RESULT")
                            ?: data.getStringExtra("RESULT")
                            ?: data.dataString
                        callback.success(scanned)
                    } else {
                        callback.success(null)
                    }
                }
                true
            }
            REQ_CODE_PICK_PHOTOS -> {
                val req = pendingMediaRequest
                pendingMediaRequest = null
                if (req != null) {
                    handlePhotoPickerResult(req, resultCode, data)
                }
                true
            }
            REQ_CODE_CAPTURE_CAMERA -> {
                val req = pendingMediaRequest
                pendingMediaRequest = null
                if (req != null) {
                    handleCameraCaptureResult(req, resultCode, data)
                }
                true
            }
            REQ_CODE_PICK_DOCUMENTS -> {
                val req = pendingMediaRequest
                pendingMediaRequest = null
                if (req != null) {
                    handleDocumentPickerResult(req, resultCode, data)
                }
                true
            }
            else -> false
        }
    }

    // =========================================================================
    // 零权限媒体与文档采集实现（Photo Picker / ACTION_IMAGE_CAPTURE / SAF）
    // =========================================================================

    private fun handlePickMediaCall(call: MethodCall, result: MethodChannel.Result) {
        val activity = activityRef?.get()
        if (activity == null || activity.isFinishing) {
            result.success(emptyList<Map<String, Any>>())
            return
        }
        if (pendingMediaRequest != null) {
            result.error("picker_busy", "正在选择附件，请先完成当前操作。", null)
            return
        }

        val source = call.argument<String>("source") ?: ""
        val rawMaxItems = call.argument<Number>("maxItems")?.toInt() ?: 6
        val clampedMaxItems = rawMaxItems.coerceIn(1, 16)
        val defaultMaxBytes = if (source == "document") {
            DEFAULT_DOCUMENT_MAX_BYTES
        } else {
            DEFAULT_IMAGE_MAX_BYTES
        }
        val rawMaxBytes = call.argument<Number>("maxBytesPerItem")?.toInt() ?: defaultMaxBytes
        val maxBytesPerItem = if (rawMaxBytes > 0) rawMaxBytes else defaultMaxBytes

        when (source) {
            "photo_library", "photoLibrary" ->
                launchPhotoPicker(activity, clampedMaxItems, maxBytesPerItem, result)
            "camera" ->
                launchCameraCapture(activity, maxBytesPerItem, result)
            "document" ->
                launchDocumentPicker(activity, clampedMaxItems, maxBytesPerItem, result)
            else ->
                result.error("invalid_source", "不支持的附件采集来源", null)
        }
    }

    @SuppressLint("NewApi")
    @Suppress("DEPRECATION")
    private fun launchPhotoPicker(
        activity: Activity,
        maxItems: Int,
        maxBytesPerItem: Int,
        result: MethodChannel.Result
    ) {
        val pending = PendingMediaRequest(
            maxItems = maxItems,
            maxBytesPerItem = maxBytesPerItem,
            channelResult = result
        )
        pendingMediaRequest = pending

        if (isSystemPhotoPickerAvailable()) {
            val photoPickerIntent = Intent(MediaStore.ACTION_PICK_IMAGES).apply {
                type = "image/*"
                // 严禁在单选（maxItems == 1）时设置 EXTRA_PICK_IMAGES_MAX，否则 Android 会直接抛 IllegalArgumentException。
                if (maxItems > 1) {
                    val systemMax = runCatching { MediaStore.getPickImagesMaxLimit() }.getOrDefault(16)
                    val effectiveMax = minOf(maxItems, systemMax)
                    if (effectiveMax > 1) {
                        putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, effectiveMax)
                    }
                }
            }
            try {
                activity.startActivityForResult(photoPickerIntent, REQ_CODE_PICK_PHOTOS)
                return
            } catch (_: ActivityNotFoundException) {
                // 部分精简 ROM 未内置 PhotoPicker 模块，平滑回退至系统内容选择器。
            } catch (e: Exception) {
                pendingMediaRequest = null
                pending.replyError("picker_failed", "未能打开系统相册，请重试。")
                return
            }
        }

        val fallbackIntent = Intent(Intent.ACTION_GET_CONTENT).apply {
            type = "image/*"
            addCategory(Intent.CATEGORY_OPENABLE)
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, maxItems > 1)
        }
        try {
            activity.startActivityForResult(fallbackIntent, REQ_CODE_PICK_PHOTOS)
        } catch (_: Exception) {
            pendingMediaRequest = null
            pending.replyError("picker_failed", "当前设备未找到可用的相册选择器。")
        }
    }

    @Suppress("DEPRECATION")
    private fun launchCameraCapture(
        activity: Activity,
        maxBytesPerItem: Int,
        result: MethodChannel.Result
    ) {
        val context = activity.applicationContext
        val tempFile = try {
            VerdorCameraFileProvider.createTempCaptureFile(context)
        } catch (_: Exception) {
            result.error("camera_unavailable", "无法创建相机拍摄缓存文件，请检查存储空间。", null)
            return
        }

        val outputUri = VerdorCameraFileProvider.uriForFile(context, tempFile)
        val captureIntent = Intent(MediaStore.ACTION_IMAGE_CAPTURE).apply {
            putExtra(MediaStore.EXTRA_OUTPUT, outputUri)
            clipData = ClipData.newRawUri("camera_capture", outputUri)
            addFlags(
                Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_READ_URI_PERMISSION
            )
        }

        if (captureIntent.resolveActivity(activity.packageManager) == null) {
            runCatching { tempFile.delete() }
            result.error("camera_unavailable", "当前设备没有可用相机，请改从相册或文件中选择。", null)
            return
        }

        val pending = PendingMediaRequest(
            maxItems = 1,
            maxBytesPerItem = maxBytesPerItem,
            cameraTempFile = tempFile,
            channelResult = result
        )
        pendingMediaRequest = pending

        try {
            activity.startActivityForResult(captureIntent, REQ_CODE_CAPTURE_CAMERA)
        } catch (_: Exception) {
            pendingMediaRequest = null
            runCatching { tempFile.delete() }
            pending.replyError("camera_unavailable", "当前设备没有可用相机，请改从相册或文件中选择。")
        }
    }

    @Suppress("DEPRECATION")
    private fun launchDocumentPicker(
        activity: Activity,
        maxItems: Int,
        maxBytesPerItem: Int,
        result: MethodChannel.Result
    ) {
        val docIntent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, maxItems > 1)
        }
        val pending = PendingMediaRequest(
            maxItems = maxItems,
            maxBytesPerItem = maxBytesPerItem,
            channelResult = result
        )
        pendingMediaRequest = pending

        try {
            activity.startActivityForResult(docIntent, REQ_CODE_PICK_DOCUMENTS)
        } catch (_: Exception) {
            pendingMediaRequest = null
            pending.replyError("picker_failed", "当前设备未找到可用的文件选择器。")
        }
    }

    private fun handlePhotoPickerResult(
        req: PendingMediaRequest,
        resultCode: Int,
        data: Intent?
    ) {
        val context = activityRef?.get()?.applicationContext
        if (resultCode != Activity.RESULT_OK || data == null || context == null) {
            req.replySuccess(emptyList())
            return
        }
        val selectedUris = extractUrisFromIntent(data, req.maxItems)
        if (selectedUris.isEmpty()) {
            req.replySuccess(emptyList())
            return
        }

        ioExecutor.execute {
            try {
                val payloads = ArrayList<Map<String, Any>>(selectedUris.size)
                for ((idx, uri) in selectedUris.withIndex()) {
                    payloads.add(
                        processPickedImageUri(
                            context = context,
                            uri = uri,
                            fallbackName = "photo_${idx + 1}.jpg",
                            maxBytesPerItem = req.maxBytesPerItem
                        )
                    )
                }
                req.replySuccess(payloads)
            } catch (e: MediaProcessException) {
                req.replyError(e.code, e.message)
            } catch (_: Exception) {
                req.replyError("read_failed", "读取所选图片失败，请重试。")
            }
        }
    }

    private fun handleCameraCaptureResult(
        req: PendingMediaRequest,
        resultCode: Int,
        data: Intent?
    ) {
        val tempFile = req.cameraTempFile
        // 注意：使用 EXTRA_OUTPUT 拍照成功时 data Intent 通常为 null，严禁要求 data != null。
        if (resultCode != Activity.RESULT_OK) {
            runCatching { tempFile?.delete() }
            req.replySuccess(emptyList())
            return
        }

        ioExecutor.execute {
            try {
                if (tempFile != null && tempFile.exists() && tempFile.length() > 0L) {
                    val fileName = "camera_${System.currentTimeMillis()}.jpg"
                    val item = processCapturedCameraFile(
                        file = tempFile,
                        fileName = fileName,
                        maxBytesPerItem = req.maxBytesPerItem
                    )
                    req.replySuccess(listOf(item))
                    return@execute
                }

                @Suppress("DEPRECATION")
                val inlineBitmap = data?.extras?.get("data") as? Bitmap
                if (inlineBitmap != null) {
                    val fileName = "camera_${System.currentTimeMillis()}.jpg"
                    val item = encodeBitmapToPayload(
                        bitmap = inlineBitmap,
                        fileName = fileName,
                        maxBytesPerItem = req.maxBytesPerItem
                    )
                    req.replySuccess(listOf(item))
                    return@execute
                }

                req.replySuccess(emptyList())
            } catch (e: MediaProcessException) {
                req.replyError(e.code, e.message)
            } catch (_: Exception) {
                req.replyError("read_failed", "读取拍摄照片失败，请重试。")
            } finally {
                runCatching { tempFile?.delete() }
            }
        }
    }

    private fun handleDocumentPickerResult(
        req: PendingMediaRequest,
        resultCode: Int,
        data: Intent?
    ) {
        val context = activityRef?.get()?.applicationContext
        if (resultCode != Activity.RESULT_OK || data == null || context == null) {
            req.replySuccess(emptyList())
            return
        }
        val selectedUris = extractUrisFromIntent(data, req.maxItems)
        if (selectedUris.isEmpty()) {
            req.replySuccess(emptyList())
            return
        }

        ioExecutor.execute {
            try {
                val payloads = ArrayList<Map<String, Any>>(selectedUris.size)
                for ((idx, uri) in selectedUris.withIndex()) {
                    payloads.add(
                        processPickedDocumentUri(
                            context = context,
                            uri = uri,
                            fallbackName = "document_${idx + 1}.bin",
                            maxBytesPerItem = req.maxBytesPerItem
                        )
                    )
                }
                req.replySuccess(payloads)
            } catch (e: MediaProcessException) {
                req.replyError(e.code, e.message)
            } catch (_: Exception) {
                req.replyError("read_failed", "读取所选文档失败，请重试。")
            }
        }
    }

    private fun isSystemPhotoPickerAvailable(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            true
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            SdkExtensions.getExtensionVersion(Build.VERSION_CODES.R) >= 2
        } else {
            false
        }
    }

    private fun extractUrisFromIntent(data: Intent, maxItems: Int): List<Uri> {
        val uris = ArrayList<Uri>()
        val clip = data.clipData
        if (clip != null) {
            for (i in 0 until clip.itemCount) {
                val itemUri = clip.getItemAt(i)?.uri
                if (itemUri != null && !uris.contains(itemUri)) {
                    uris.add(itemUri)
                }
            }
        }
        val single = data.data
        if (single != null && !uris.contains(single)) {
            uris.add(single)
        }
        return uris.take(maxItems)
    }

    private data class UriFileMeta(
        val displayName: String,
        val declaredSize: Long?
    )

    private fun queryUriMeta(
        resolver: ContentResolver,
        uri: Uri,
        fallbackName: String
    ): UriFileMeta {
        var name: String? = null
        var size: Long? = null
        runCatching {
            resolver.query(
                uri,
                arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
                null,
                null,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val nameIdx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (nameIdx >= 0 && !cursor.isNull(nameIdx)) {
                        name = cursor.getString(nameIdx)?.trim()
                    }
                    val sizeIdx = cursor.getColumnIndex(OpenableColumns.SIZE)
                    if (sizeIdx >= 0 && !cursor.isNull(sizeIdx)) {
                        val rawSize = cursor.getLong(sizeIdx)
                        if (rawSize >= 0L) {
                            size = rawSize
                        }
                    }
                }
            }
        }
        val resolvedName = name?.takeIf { it.isNotEmpty() }
            ?: uri.lastPathSegment?.substringAfterLast('/')?.takeIf { it.isNotEmpty() }
            ?: fallbackName
        return UriFileMeta(displayName = resolvedName, declaredSize = size)
    }

    private fun isDisallowedArchive(fileName: String): Boolean {
        val lower = fileName.lowercase()
        return DISALLOWED_ARCHIVE_SUFFIXES.any { lower.endsWith(it) }
    }

    private fun readBoundedBytes(stream: InputStream, maxBytes: Int): ByteArray? {
        val out = ByteArrayOutputStream(min(maxBytes, 64 * 1024))
        val buffer = ByteArray(16 * 1024)
        var total = 0
        while (true) {
            val read = stream.read(buffer)
            if (read < 0) break
            if (read == 0) continue
            total += read
            if (total > maxBytes) {
                return null
            }
            out.write(buffer, 0, read)
        }
        return out.toByteArray()
    }

    private fun processPickedDocumentUri(
        context: Context,
        uri: Uri,
        fallbackName: String,
        maxBytesPerItem: Int
    ): Map<String, Any> {
        val resolver = context.contentResolver
        val meta = queryUriMeta(resolver, uri, fallbackName)

        if (isDisallowedArchive(meta.displayName)) {
            throw MediaProcessException("archive_disallowed", ARCHIVE_DISALLOWED_MESSAGE)
        }
        if (meta.declaredSize != null && meta.declaredSize > maxBytesPerItem.toLong()) {
            throw MediaProcessException("file_too_large", FILE_TOO_LARGE_MESSAGE)
        }

        val inputStream = resolver.openInputStream(uri)
            ?: throw MediaProcessException("read_failed", "未能读取所选文档，请重试。")
        val rawBytes = inputStream.use { input ->
            readBoundedBytes(input, maxBytesPerItem)
        } ?: throw MediaProcessException("file_too_large", FILE_TOO_LARGE_MESSAGE)

        if (rawBytes.isEmpty()) {
            throw MediaProcessException("empty_file", "所选文件内容为空，请选择有效文件。")
        }

        val mimeType = resolver.getType(uri)?.takeIf { it.isNotBlank() }
            ?: guessMimeType(meta.displayName)

        val result = HashMap<String, Any>(6)
        result["fileName"] = meta.displayName
        result["mimeType"] = mimeType
        result["bytes"] = rawBytes

        if (mimeType.startsWith("image/")) {
            runCatching {
                val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
                BitmapFactory.decodeByteArray(rawBytes, 0, rawBytes.size, bounds)
                if (bounds.outWidth > 0 && bounds.outHeight > 0) {
                    val orientation = readExifOrientation(ByteArrayInputStream(rawBytes))
                    val thumb = generateThumbnailFromByteArray(
                        rawBytes,
                        bounds.outWidth,
                        bounds.outHeight,
                        orientation
                    )
                    if (thumb != null) {
                        val swapped = isSwappedOrientation(orientation)
                        result["thumbnailBytes"] = thumb
                        result["width"] = if (swapped) bounds.outHeight else bounds.outWidth
                        result["height"] = if (swapped) bounds.outWidth else bounds.outHeight
                    }
                }
            }
        }
        return result
    }

    private fun processPickedImageUri(
        context: Context,
        uri: Uri,
        fallbackName: String,
        maxBytesPerItem: Int
    ): Map<String, Any> {
        val resolver = context.contentResolver
        val meta = queryUriMeta(resolver, uri, fallbackName)
        if (isDisallowedArchive(meta.displayName)) {
            throw MediaProcessException("archive_disallowed", ARCHIVE_DISALLOWED_MESSAGE)
        }

        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        resolver.openInputStream(uri)?.use { input ->
            BitmapFactory.decodeStream(input, null, bounds)
        }
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
            throw MediaProcessException("read_failed", "未能解析所选图片格式。")
        }

        val orientation = resolver.openInputStream(uri)?.use { input ->
            readExifOrientation(input)
        } ?: ExifInterface.ORIENTATION_NORMAL

        val thumbBytes = generateThumbnailFromUri(
            resolver = resolver,
            uri = uri,
            rawWidth = bounds.outWidth,
            rawHeight = bounds.outHeight,
            orientation = orientation
        ) ?: throw MediaProcessException("read_failed", "生成图片缩略图失败，请重试。")

        val rawMime = resolver.getType(uri)?.takeIf { it.isNotBlank() }
            ?: guessMimeType(meta.displayName)
        val isDirectWebImage = rawMime == "image/jpeg" ||
            rawMime == "image/png" ||
            rawMime == "image/webp" ||
            rawMime == "image/gif"
        val needsRotation = orientation != ExifInterface.ORIENTATION_NORMAL &&
            orientation != ExifInterface.ORIENTATION_UNDEFINED

        if (isDirectWebImage && !needsRotation &&
            (meta.declaredSize == null || meta.declaredSize <= maxBytesPerItem.toLong())
        ) {
            val directBytes = resolver.openInputStream(uri)?.use { input ->
                readBoundedBytes(input, maxBytesPerItem)
            }
            if (directBytes != null && directBytes.isNotEmpty()) {
                return mapOf(
                    "fileName" to meta.displayName,
                    "mimeType" to rawMime,
                    "bytes" to directBytes,
                    "thumbnailBytes" to thumbBytes,
                    "width" to bounds.outWidth,
                    "height" to bounds.outHeight
                )
            }
        }

        return compressImageStreamToJpegPayload(
            openStream = { resolver.openInputStream(uri) },
            rawWidth = bounds.outWidth,
            rawHeight = bounds.outHeight,
            orientation = orientation,
            fileName = ensureJpegFileName(meta.displayName),
            thumbBytes = thumbBytes,
            maxBytesPerItem = maxBytesPerItem
        )
    }

    private fun processCapturedCameraFile(
        file: File,
        fileName: String,
        maxBytesPerItem: Int
    ): Map<String, Any> {
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(file.absolutePath, bounds)
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
            throw MediaProcessException("read_failed", "未能解析拍摄照片。")
        }

        val orientation = runCatching {
            ExifInterface(file.absolutePath).getAttributeInt(
                ExifInterface.TAG_ORIENTATION,
                ExifInterface.ORIENTATION_NORMAL
            )
        }.getOrDefault(ExifInterface.ORIENTATION_NORMAL)

        val thumbBytes = generateThumbnailFromStreamProvider(
            openStream = { FileInputStream(file) },
            rawWidth = bounds.outWidth,
            rawHeight = bounds.outHeight,
            orientation = orientation
        ) ?: throw MediaProcessException("read_failed", "生成照片缩略图失败，请重试。")

        val needsRotation = orientation != ExifInterface.ORIENTATION_NORMAL &&
            orientation != ExifInterface.ORIENTATION_UNDEFINED
        if (!needsRotation && file.length() in 1..maxBytesPerItem.toLong()) {
            val rawBytes = FileInputStream(file).use { readBoundedBytes(it, maxBytesPerItem) }
            if (rawBytes != null && rawBytes.isNotEmpty()) {
                return mapOf(
                    "fileName" to fileName,
                    "mimeType" to "image/jpeg",
                    "bytes" to rawBytes,
                    "thumbnailBytes" to thumbBytes,
                    "width" to bounds.outWidth,
                    "height" to bounds.outHeight
                )
            }
        }

        return compressImageStreamToJpegPayload(
            openStream = { FileInputStream(file) },
            rawWidth = bounds.outWidth,
            rawHeight = bounds.outHeight,
            orientation = orientation,
            fileName = fileName,
            thumbBytes = thumbBytes,
            maxBytesPerItem = maxBytesPerItem
        )
    }

    private fun compressImageStreamToJpegPayload(
        openStream: () -> InputStream?,
        rawWidth: Int,
        rawHeight: Int,
        orientation: Int,
        fileName: String,
        thumbBytes: ByteArray,
        maxBytesPerItem: Int
    ): Map<String, Any> {
        val candidateMaxDims = intArrayOf(4096, 2560, 1920, 1440, 1024)
        val qualities = intArrayOf(85, 70, 56, 40)

        for (targetMax in candidateMaxDims) {
            val sample = computeInSampleSize(rawWidth, rawHeight, targetMax)
            val opts = BitmapFactory.Options().apply {
                inSampleSize = sample
                inPreferredConfig = Bitmap.Config.ARGB_8888
            }
            val decoded = openStream()?.use { BitmapFactory.decodeStream(it, null, opts) }
                ?: continue
            val transformed = transformAndFlattenOpaque(decoded, orientation, targetMax)
            if (transformed !== decoded) {
                decoded.recycle()
            }
            try {
                for (q in qualities) {
                    val bos = ByteArrayOutputStream()
                    transformed.compress(Bitmap.CompressFormat.JPEG, q, bos)
                    if (bos.size() in 1..maxBytesPerItem) {
                        return mapOf(
                            "fileName" to fileName,
                            "mimeType" to "image/jpeg",
                            "bytes" to bos.toByteArray(),
                            "thumbnailBytes" to thumbBytes,
                            "width" to transformed.width,
                            "height" to transformed.height
                        )
                    }
                }
            } finally {
                transformed.recycle()
            }
        }
        throw MediaProcessException("file_too_large", FILE_TOO_LARGE_MESSAGE)
    }

    private fun encodeBitmapToPayload(
        bitmap: Bitmap,
        fileName: String,
        maxBytesPerItem: Int
    ): Map<String, Any> {
        val thumbBytes = encodeBitmapThumbnail(bitmap)
            ?: throw MediaProcessException("read_failed", "生成照片缩略图失败，请重试。")
        val flattened = transformAndFlattenOpaque(bitmap, ExifInterface.ORIENTATION_NORMAL, 4096)
        try {
            for (q in intArrayOf(86, 72, 56, 40)) {
                val bos = ByteArrayOutputStream()
                flattened.compress(Bitmap.CompressFormat.JPEG, q, bos)
                if (bos.size() in 1..maxBytesPerItem) {
                    return mapOf(
                        "fileName" to ensureJpegFileName(fileName),
                        "mimeType" to "image/jpeg",
                        "bytes" to bos.toByteArray(),
                        "thumbnailBytes" to thumbBytes,
                        "width" to flattened.width,
                        "height" to flattened.height
                    )
                }
            }
        } finally {
            if (flattened !== bitmap) {
                flattened.recycle()
            }
        }
        throw MediaProcessException("file_too_large", FILE_TOO_LARGE_MESSAGE)
    }

    private fun generateThumbnailFromUri(
        resolver: ContentResolver,
        uri: Uri,
        rawWidth: Int,
        rawHeight: Int,
        orientation: Int
    ): ByteArray? {
        return generateThumbnailFromStreamProvider(
            openStream = { resolver.openInputStream(uri) },
            rawWidth = rawWidth,
            rawHeight = rawHeight,
            orientation = orientation
        )
    }

    private fun generateThumbnailFromByteArray(
        bytes: ByteArray,
        rawWidth: Int,
        rawHeight: Int,
        orientation: Int
    ): ByteArray? {
        return generateThumbnailFromStreamProvider(
            openStream = { ByteArrayInputStream(bytes) },
            rawWidth = rawWidth,
            rawHeight = rawHeight,
            orientation = orientation
        )
    }

    private fun generateThumbnailFromStreamProvider(
        openStream: () -> InputStream?,
        rawWidth: Int,
        rawHeight: Int,
        orientation: Int
    ): ByteArray? {
        val sample = computeInSampleSize(rawWidth, rawHeight, THUMBNAIL_MAX_DIMENSION * 2)
        val opts = BitmapFactory.Options().apply {
            inSampleSize = sample
            inPreferredConfig = Bitmap.Config.ARGB_8888
        }
        val decoded = openStream()?.use { BitmapFactory.decodeStream(it, null, opts) }
            ?: return null
        try {
            for (maxSide in intArrayOf(THUMBNAIL_MAX_DIMENSION, 224)) {
                val scaled = transformAndFlattenOpaque(decoded, orientation, maxSide)
                try {
                    for (quality in intArrayOf(78, 62, 48, 34, 20)) {
                        val bos = ByteArrayOutputStream()
                        scaled.compress(Bitmap.CompressFormat.JPEG, quality, bos)
                        if (bos.size() in 1..THUMBNAIL_MAX_BYTES) {
                            return bos.toByteArray()
                        }
                    }
                } finally {
                    if (scaled !== decoded) {
                        scaled.recycle()
                    }
                }
            }
        } finally {
            decoded.recycle()
        }
        return null
    }

    private fun encodeBitmapThumbnail(source: Bitmap): ByteArray? {
        for (maxSide in intArrayOf(THUMBNAIL_MAX_DIMENSION, 224)) {
            val scaled = transformAndFlattenOpaque(source, ExifInterface.ORIENTATION_NORMAL, maxSide)
            try {
                for (quality in intArrayOf(78, 62, 48, 34, 20)) {
                    val bos = ByteArrayOutputStream()
                    scaled.compress(Bitmap.CompressFormat.JPEG, quality, bos)
                    if (bos.size() in 1..THUMBNAIL_MAX_BYTES) {
                        return bos.toByteArray()
                    }
                }
            } finally {
                if (scaled !== source) {
                    scaled.recycle()
                }
            }
        }
        return null
    }

    private fun computeInSampleSize(width: Int, height: Int, maxDimension: Int): Int {
        var sample = 1
        val longest = max(width, height)
        while (longest / (sample * 2) >= maxDimension) {
            sample *= 2
        }
        return max(1, sample)
    }

    private fun readExifOrientation(input: InputStream): Int {
        return runCatching {
            ExifInterface(input).getAttributeInt(
                ExifInterface.TAG_ORIENTATION,
                ExifInterface.ORIENTATION_NORMAL
            )
        }.getOrDefault(ExifInterface.ORIENTATION_NORMAL)
    }

    private fun isSwappedOrientation(orientation: Int): Boolean {
        return orientation == ExifInterface.ORIENTATION_ROTATE_90 ||
            orientation == ExifInterface.ORIENTATION_ROTATE_270 ||
            orientation == ExifInterface.ORIENTATION_TRANSPOSE ||
            orientation == ExifInterface.ORIENTATION_TRANSVERSE
    }

    private fun transformAndFlattenOpaque(
        source: Bitmap,
        orientation: Int,
        maxDimension: Int
    ): Bitmap {
        val matrix = Matrix()
        when (orientation) {
            ExifInterface.ORIENTATION_ROTATE_90 -> matrix.postRotate(90f)
            ExifInterface.ORIENTATION_ROTATE_180 -> matrix.postRotate(180f)
            ExifInterface.ORIENTATION_ROTATE_270 -> matrix.postRotate(270f)
            ExifInterface.ORIENTATION_FLIP_HORIZONTAL -> matrix.preScale(-1f, 1f)
            ExifInterface.ORIENTATION_FLIP_VERTICAL -> matrix.preScale(1f, -1f)
            ExifInterface.ORIENTATION_TRANSPOSE -> {
                matrix.postRotate(90f)
                matrix.preScale(-1f, 1f)
            }
            ExifInterface.ORIENTATION_TRANSVERSE -> {
                matrix.postRotate(270f)
                matrix.preScale(-1f, 1f)
            }
        }

        val orientedW = if (isSwappedOrientation(orientation)) source.height else source.width
        val orientedH = if (isSwappedOrientation(orientation)) source.width else source.height
        val longest = max(orientedW, orientedH).coerceAtLeast(1)
        if (longest > maxDimension) {
            val scale = maxDimension.toFloat() / longest.toFloat()
            matrix.postScale(scale, scale)
        }

        val transformed = Bitmap.createBitmap(
            source,
            0,
            0,
            source.width,
            source.height,
            matrix,
            true
        )
        val outW = max(1, transformed.width)
        val outH = max(1, transformed.height)
        val opaque = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(opaque)
        canvas.drawColor(Color.WHITE)
        canvas.drawBitmap(transformed, 0f, 0f, null)
        if (transformed !== source && transformed !== opaque) {
            transformed.recycle()
        }
        return opaque
    }

    private fun ensureJpegFileName(rawName: String): String {
        val trimmed = rawName.trim()
        if (trimmed.isEmpty()) return "image.jpg"
        val lower = trimmed.lowercase()
        if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) {
            return trimmed
        }
        val dot = trimmed.lastIndexOf('.')
        val stem = if (dot > 0) trimmed.substring(0, dot) else trimmed
        return "$stem.jpg"
    }

    private fun guessMimeType(fileName: String): String {
        val ext = fileName.substringAfterLast('.', "").lowercase()
        if (ext.isNotEmpty()) {
            MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext)?.let { return it }
        }
        return when (ext) {
            "jpg", "jpeg" -> "image/jpeg"
            "png" -> "image/png"
            "gif" -> "image/gif"
            "webp" -> "image/webp"
            "svg" -> "image/svg+xml"
            "pdf" -> "application/pdf"
            "json" -> "application/json"
            "md", "markdown" -> "text/markdown"
            "txt", "log", "csv", "yaml", "yml", "toml", "xml", "patch", "diff" -> "text/plain"
            else -> "application/octet-stream"
        }
    }

    // =========================================================================
    // 既有安全存储、生物识别、实况通知与系统扫码实现
    // =========================================================================

    private fun canUseBiometric(context: Context): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) {
            return false
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val bm = context.getSystemService(BiometricManager::class.java)
            if (bm != null) {
                val status = bm.canAuthenticate(
                    BiometricManager.Authenticators.BIOMETRIC_WEAK or
                        BiometricManager.Authenticators.DEVICE_CREDENTIAL
                )
                return status == BiometricManager.BIOMETRIC_SUCCESS
            }
        }
        return context.packageManager.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)
    }

    private fun runBiometricPrompt(reason: String, result: MethodChannel.Result) {
        val activity = activityRef?.get()
        if (activity == null || activity.isFinishing || Build.VERSION.SDK_INT < Build.VERSION_CODES.P) {
            result.success(false)
            return
        }
        if (!canUseBiometric(activity)) {
            result.success(false)
            return
        }
        activity.runOnUiThread {
            try {
                var settled = false
                fun replyOnce(ok: Boolean) {
                    if (!settled) {
                        settled = true
                        result.success(ok)
                    }
                }

                val builder = BiometricPrompt.Builder(activity)
                    .setTitle("幽篁安全验证")
                    .setDescription(reason)

                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    builder.setAllowedAuthenticators(
                        BiometricManager.Authenticators.BIOMETRIC_WEAK or
                            BiometricManager.Authenticators.DEVICE_CREDENTIAL
                    )
                } else {
                    builder.setNegativeButton("取消", activity.mainExecutor) { _, _ ->
                        replyOnce(false)
                    }
                }

                val prompt = builder.build()
                prompt.authenticate(
                    CancellationSignal(),
                    activity.mainExecutor,
                    object : BiometricPrompt.AuthenticationCallback() {
                        override fun onAuthenticationSucceeded(
                            authResult: BiometricPrompt.AuthenticationResult?
                        ) {
                            replyOnce(true)
                        }

                        override fun onAuthenticationError(
                            errorCode: Int,
                            errString: CharSequence?
                        ) {
                            replyOnce(false)
                        }
                    }
                )
            } catch (_: Exception) {
                result.success(false)
            }
        }
    }

    private fun showLiveNotification(
        context: Context,
        title: String,
        detail: String,
        badge: String
    ): Boolean {
        val manager = context.getSystemService(NotificationManager::class.java) ?: return false
        if (!manager.areNotificationsEnabled()) {
            return false
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
                PackageManager.PERMISSION_GRANTED
            if (!granted) {
                return false
            }
        }
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val channel = NotificationChannel(
                    LIVE_CHANNEL_ID,
                    "幽篁实时进度",
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = "展示远端电脑正在执行或等待确认的任务进度"
                }
                manager.createNotificationChannel(channel)
            }

            val launchIntent = context.packageManager
                .getLaunchIntentForPackage(context.packageName)
            val pendingIntent = if (launchIntent != null) {
                PendingIntent.getActivity(
                    context,
                    0,
                    launchIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
            } else {
                null
            }

            val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                Notification.Builder(context, LIVE_CHANNEL_ID)
            } else {
                @Suppress("DEPRECATION")
                Notification.Builder(context)
            }
            builder
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle("$title · $badge")
                .setContentText(detail)
                .setOngoing(true)
                .setOnlyAlertOnce(true)
            if (pendingIntent != null) {
                builder.setContentIntent(pendingIntent)
            }
            manager.notify(LIVE_NOTIFICATION_ID, builder.build())
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun cancelLiveNotification(context: Context) {
        runCatching {
            val manager = context.getSystemService(NotificationManager::class.java)
            manager?.cancel(LIVE_NOTIFICATION_ID)
        }
    }

    @Suppress("DEPRECATION")
    private fun launchSystemQrScanner(result: MethodChannel.Result) {
        val activity = activityRef?.get()
        if (activity == null || activity.isFinishing) {
            result.success(null)
            return
        }
        val candidates = listOf(
            Intent("com.google.zxing.client.android.SCAN").apply {
                putExtra("SCAN_MODE", "QR_CODE_MODE")
            },
            Intent("android.intent.action.SCAN")
        )
        val matched = candidates.firstOrNull { intent ->
            intent.resolveActivity(activity.packageManager) != null
        }
        if (matched == null) {
            // 无系统扫码器时优雅返回 null，引导进入手动输入 / 粘贴 verdor://connect 表单。
            result.success(null)
            return
        }
        try {
            pendingQrResult?.success(null)
            pendingQrResult = result
            activity.startActivityForResult(matched, REQ_CODE_QR_SCAN)
        } catch (_: Exception) {
            pendingQrResult = null
            result.success(null)
        }
    }

    private fun getOrCreateSecretKey(): SecretKey {
        val ks = KeyStore.getInstance(KEYSTORE_PROVIDER).apply { load(null) }
        val existing = ks.getKey(KEY_ALIAS, null) as? SecretKey
        if (existing != null) return existing

        val generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, KEYSTORE_PROVIDER)
        val spec = KeyGenParameterSpec.Builder(
            KEY_ALIAS,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .build()
        generator.init(spec)
        return generator.generateKey()
    }

    private fun encrypt(plainText: String): String {
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, getOrCreateSecretKey())
        val iv = cipher.iv
        val cipherBytes = cipher.doFinal(plainText.toByteArray(Charsets.UTF_8))
        val combined = ByteArray(iv.size + cipherBytes.size)
        System.arraycopy(iv, 0, combined, 0, iv.size)
        System.arraycopy(cipherBytes, 0, combined, iv.size, cipherBytes.size)
        return Base64.encodeToString(combined, Base64.NO_WRAP)
    }

    private fun decrypt(encoded: String): String {
        val combined = Base64.decode(encoded, Base64.NO_WRAP)
        if (combined.size <= GCM_IV_LEN) return ""
        val iv = combined.copyOfRange(0, GCM_IV_LEN)
        val cipherBytes = combined.copyOfRange(GCM_IV_LEN, combined.size)
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.DECRYPT_MODE, getOrCreateSecretKey(), GCMParameterSpec(GCM_TAG_BITS, iv))
        return String(cipher.doFinal(cipherBytes), Charsets.UTF_8)
    }
}
