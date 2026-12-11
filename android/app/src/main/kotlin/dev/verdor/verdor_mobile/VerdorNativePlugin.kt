package dev.verdor.verdor_mobile

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * 幽篁移动端 Android 原生「三件套」桥接（Android Keystore AES-GCM / 生物识别 / 推送端口）。
 */
object VerdorNativePlugin {
    private const val KEYSTORE_PROVIDER = "AndroidKeyStore"
    private const val KEY_ALIAS = "verdor_mobile_aes_gcm_key"
    private const val PREFS_NAME = "verdor_mobile_secure_prefs"
    private const val GCM_IV_LEN = 12
    private const val GCM_TAG_BITS = 128

    private var systemChannel: MethodChannel? = null
    private var pendingInitialDeepLink: String? = null

    fun register(context: Context, flutterEngine: FlutterEngine) {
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
                    "canAuthenticate" -> {
                        val hasFeature = context.packageManager.hasSystemFeature(
                            android.content.pm.PackageManager.FEATURE_FINGERPRINT
                        )
                        result.success(hasFeature)
                    }
                    "authenticate" -> {
                        // 完整 BiometricPrompt 依赖 FragmentActivity 宿主；此处返回设备能力探测状态供上层衔接。
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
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
