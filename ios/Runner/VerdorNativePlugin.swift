import AVFoundation
import Flutter
import LocalAuthentication
import Security
import UIKit

/// 幽篁移动端 iOS 原生能力桥接（Keychain / LAContext / AVFoundation 扫码 / LiveActivity 探测 / APNs / DeepLink）。
///
/// 依据 `design/0018` 与 `spec/0019`：
/// - 密钥与会话持久化使用 `Keychain`（`kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`）；
/// - 高危审批走原生 `LAContext` Face ID / Touch ID；
/// - 扫码走系统原生 `AVFoundation` `AVCaptureMetadataOutput`，零第三方依赖；
/// - LiveActivity 在尚未随独立 Widget Extension `.appex` 打包时安全返回 `false`，交由应用内实况胶囊无缝接管。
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

    let liveActivityChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/live_activity",
      binaryMessenger: messenger
    )
    liveActivityChannel.setMethodCallHandler { call, result in
      switch call.method {
      case "startOrUpdate":
        // 一期未包含独立 Widget Extension (.appex) Target，显式返回 false 激活应用内实况胶囊降级。
        result(false)
      case "end":
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let qrScannerChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/qr_scanner",
      binaryMessenger: messenger
    )
    qrScannerChannel.setMethodCallHandler { call, result in
      guard call.method == "scanPairingQr" else {
        result(FlutterMethodNotImplemented)
        return
      }
      DispatchQueue.main.async {
        presentQrScanner(result: result)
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

  private static func presentQrScanner(result: @escaping FlutterResult) {
    guard AVCaptureDevice.default(for: .video) != nil else {
      result(nil)
      return
    }
    let status = AVCaptureDevice.authorizationStatus(for: .video)
    if status == .denied || status == .restricted {
      result(nil)
      return
    }
    if status == .notDetermined {
      AVCaptureDevice.requestAccess(for: .video) { granted in
        DispatchQueue.main.async {
          if granted {
            launchScannerController(result: result)
          } else {
            result(nil)
          }
        }
      }
      return
    }
    launchScannerController(result: result)
  }

  private static func launchScannerController(result: @escaping FlutterResult) {
    guard let rootVc = topMostViewController() else {
      result(nil)
      return
    }
    let scanner = VerdorQrScannerViewController { scanned in
      result(scanned)
    }
    scanner.modalPresentationStyle = .fullScreen
    rootVc.present(scanner, animated: true)
  }

  private static func topMostViewController() -> UIViewController? {
    let activeScene = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .first { $0.activationState == .foregroundActive }
    var top = activeScene?.windows.first { $0.isKeyWindow }?.rootViewController
    while let presented = top?.presentedViewController {
      top = presented
    }
    return top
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

/// 基于系统 `AVFoundation` 的轻量二维码扫描控制器（零第三方扫码库）。
private final class VerdorQrScannerViewController: UIViewController,
  AVCaptureMetadataOutputObjectsDelegate {
  private let onFinished: (String?) -> Void
  private var finished = false
  private let captureSession = AVCaptureSession()
  private var previewLayer: AVCaptureVideoPreviewLayer?

  init(onFinished: @escaping (String?) -> Void) {
    self.onFinished = onFinished
    super.init(nibName: nil, bundle: nil)
  }

  required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .black

    guard let videoDevice = AVCaptureDevice.default(for: .video),
          let videoInput = try? AVCaptureDeviceInput(device: videoDevice),
          captureSession.canAddInput(videoInput) else {
      finish(with: nil)
      return
    }
    captureSession.addInput(videoInput)

    let metadataOutput = AVCaptureMetadataOutput()
    guard captureSession.canAddOutput(metadataOutput) else {
      finish(with: nil)
      return
    }
    captureSession.addOutput(metadataOutput)
    metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
    metadataOutput.metadataObjectTypes = [.qr]

    let layer = AVCaptureVideoPreviewLayer(session: captureSession)
    layer.frame = view.layer.bounds
    layer.videoGravity = .resizeAspectFill
    view.layer.addSublayer(layer)
    previewLayer = layer

    let closeButton = UIButton(type: .system)
    closeButton.setTitle("关闭", for: .normal)
    closeButton.setTitleColor(.white, for: .normal)
    closeButton.backgroundColor = UIColor.black.withAlphaComponent(0.55)
    closeButton.layer.cornerRadius = 18
    closeButton.translatesAutoresizingMaskIntoConstraints = false
    closeButton.addTarget(self, action: #selector(handleCancel), for: .touchUpInside)
    view.addSubview(closeButton)
    NSLayoutConstraint.activate([
      closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
      closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
      closeButton.widthAnchor.constraint(equalToConstant: 72),
      closeButton.heightAnchor.constraint(equalToConstant: 36),
    ])

    DispatchQueue.global(qos: .userInitiated).async { [weak self] in
      self?.captureSession.startRunning()
    }
  }

  override func viewDidLayoutSubviews() {
    super.viewDidLayoutSubviews()
    previewLayer?.frame = view.layer.bounds
  }

  @objc private func handleCancel() {
    finish(with: nil)
  }

  func metadataOutput(
    _ output: AVCaptureMetadataOutput,
    didOutput metadataObjects: [AVMetadataObject],
    from connection: AVCaptureConnection
  ) {
    guard let readable = metadataObjects.first as? AVMetadataMachineReadableCodeObject,
          let value = readable.stringValue, !value.isEmpty else {
      return
    }
    finish(with: value)
  }

  private func finish(with value: String?) {
    guard !finished else { return }
    finished = true
    if captureSession.isRunning {
      captureSession.stopRunning()
    }
    dismiss(animated: true) { [onFinished] in
      onFinished(value)
    }
  }
}
