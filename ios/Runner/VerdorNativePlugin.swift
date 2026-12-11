import Flutter
import LocalAuthentication
import Security
import UIKit

/// 幽篁移动端 iOS 原生「三件套」桥接（Keychain / LAContext / APNs）。
final class VerdorNativePlugin: NSObject {
  private static let keychainService = "dev.verdor.verdor_mobile.secure"
  private static var cachedPushToken: String?
  private static var systemChannel: FlutterMethodChannel?
  private static var pendingInitialDeepLink: String?

  static func register(with registry: FlutterPluginRegistry) {
    guard let registrar = registry.registrar(forPlugin: "VerdorNativePlugin") else {
      return
    }
    let messenger = registrar.messenger()

    let storageChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/secure_storage",
      binaryMessenger: messenger
    )
    storageChannel.setMethodCallHandler { call, result in
      let args = call.arguments as? [String: String] ?? [:]
      guard let key = args["key"], !key.isEmpty else {
        result(FlutterError(code: "INVALID_ARG", message: "Missing key", details: nil))
        return
      }
      switch call.method {
      case "read":
        result(readKeychain(key: key))
      case "write":
        let value = args["value"] ?? ""
        writeKeychain(key: key, value: value)
        result(nil)
      case "delete":
        deleteKeychain(key: key)
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let biometricChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/biometric",
      binaryMessenger: messenger
    )
    biometricChannel.setMethodCallHandler { call, result in
      let context = LAContext()
      var error: NSError?
      switch call.method {
      case "canAuthenticate":
        let ok = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
        result(ok)
      case "authenticate":
        let args = call.arguments as? [String: String] ?? [:]
        let reason = args["reason"] ?? "确认高风险操作"
        context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { success, _ in
          DispatchQueue.main.async {
            result(success)
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let pushChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/push",
      binaryMessenger: messenger
    )
    pushChannel.setMethodCallHandler { call, result in
      if call.method == "getToken" {
        result(cachedPushToken)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    let sysChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/system",
      binaryMessenger: messenger
    )
    systemChannel = sysChannel
    sysChannel.setMethodCallHandler { call, result in
      switch call.method {
      case "openUrl":
        let args = call.arguments as? [String: String] ?? [:]
        guard let raw = args["url"], let url = URL(string: raw),
              let scheme = url.scheme?.lowercased(),
              scheme == "https" || scheme == "http" else {
          result(false)
          return
        }
        DispatchQueue.main.async {
          UIApplication.shared.open(url, options: [:]) { ok in
            result(ok)
          }
        }
      case "getInitialDeepLink":
        let val = pendingInitialDeepLink
        pendingInitialDeepLink = nil
        result(val)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  static func handleIncomingDeepLink(_ url: URL) {
    let raw = url.absoluteString
    if let channel = systemChannel {
      channel.invokeMethod("onDeepLink", arguments: raw)
    } else {
      pendingInitialDeepLink = raw
    }
  }

  static func updateApnsToken(_ tokenData: Data) {
    cachedPushToken = tokenData.map { String(format: "%02x", $0) }.joined()
  }

  private static func readKeychain(key: String) -> String? {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: key,
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var item: CFTypeRef?
    let status = SecItemCopyMatching(query as CFDictionary, &item)
    guard status == errSecSuccess, let data = item as? Data else {
      return nil
    }
    return String(data: data, encoding: .utf8)
  }

  private static func writeKeychain(key: String, value: String) {
    deleteKeychain(key: key)
    guard let data = value.data(using: .utf8) else { return }
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: key,
      kSecValueData as String: data,
      kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
    ]
    SecItemAdd(query as CFDictionary, nil)
  }

  private static func deleteKeychain(key: String) {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: key,
    ]
    SecItemDelete(query as CFDictionary)
  }
}
