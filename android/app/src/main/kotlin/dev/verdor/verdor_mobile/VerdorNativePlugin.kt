package dev.verdor.verdor_mobile

import android.Manifest
import android.app.Activity
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.hardware.biometrics.BiometricManager
import android.hardware.biometrics.BiometricPrompt
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.lang.ref.WeakReference
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * 幽篁移动端 Android 原生能力桥接（Android Keystore AES-256-GCM / 真实系统 BiometricPrompt /
 * 持续进度实况通知 / 零依赖系统扫码探测 / DeepLink）。
 *
 * 依据 `design/0018`、`design/0047` 与 `spec/0019`：
 * - 修复历史生物识别假通过漏洞：严格绑定当前 Activity 调起 API 28+ 原生 `BiometricPrompt`，
 *   硬件不可用、未录入或用户取消必返回 `false`；
 * - 持续进度实况通知检查 `POST_NOTIFICATIONS` 与通知开关，拒绝授权时返回 `false` 降级应用内胶囊；
 * - 遵循零新增第三方依赖红线，优先探测系统扫码 Intent，不可用时返回 `null` 引导手动/魔术链接表单。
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

    private var activityRef: WeakReference<Activity>? = null
    private var systemChannel: MethodChannel? = null
    private var pendingInitialDeepLink: String? = null
    private var pendingQrResult: MethodChannel.Result? = null

    fun attachActivity(activity: Activity) {
        activityRef = WeakReference(activity)
    }

    fun detachActivity(activity: Activity) {
        if (activityRef?.get() === activity) {
            activityRef = null
        }
    }

    fun register(activity: Activity, flutterEngine: FlutterEngine) {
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
        if (requestCode != REQ_CODE_QR_SCAN) {
            return false
        }
        val callback = pendingQrResult
        pendingQrResult = null
        if (callback == null) {
            return true
        }
        if (resultCode == Activity.RESULT_OK && data != null) {
            val scanned = data.getStringExtra("SCAN_RESULT")
                ?: data.getStringExtra("RESULT")
                ?: data.dataString
            callback.success(scanned)
        } else {
            callback.success(null)
        }
        return true
    }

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
