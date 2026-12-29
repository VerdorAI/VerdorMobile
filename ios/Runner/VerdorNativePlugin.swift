import AVFoundation
import Flutter
import ImageIO
import LocalAuthentication
import PhotosUI
import Security
import UIKit
import UniformTypeIdentifiers

/// 幽篁移动端 iOS 原生能力桥接（Keychain / LAContext / AVFoundation 扫码 / LiveActivity 探测 / APNs / DeepLink / MediaPicker）。
///
/// 依据 `design/0018`、`design/0096`、`plan/0101` 与 `spec/0019`：
/// - 密钥与会话持久化使用 `Keychain`（`kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`）；
/// - 高危审批走原生 `LAContext` Face ID / Touch ID；
/// - 扫码走系统原生 `AVFoundation` `AVCaptureMetadataOutput`，零第三方依赖；
/// - 媒体与文档采集走系统 `PHPickerViewController` / `UIImagePickerController` / `UIDocumentPickerViewController`，
///   通过静态强引用协调器防 ARC 提前释放，配合 `UIAdaptivePresentationControllerDelegate` 与单次结算锁防悬空；
/// - LiveActivity 在尚未随独立 Widget Extension `.appex` 打包时安全返回 `false`，交由应用内实况胶囊无缝接管。
final class VerdorNativePlugin: NSObject {
  private static let keychainService = "dev.verdor.verdor_mobile.secure"
  private static var cachedPushToken: String?
  private static var systemChannel: FlutterMethodChannel?
  private static var pendingInitialDeepLink: String?
  /// 强引用保活当前系统媒体/文档选择器协调器，防止系统 `weak delegate` 导致 ARC 秒释放悬空。
  private static var activeMediaCoordinator: NSObject?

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

    let mediaPickerChannel = FlutterMethodChannel(
      name: "dev.verdor.mobile/media_picker",
      binaryMessenger: messenger
    )
    mediaPickerChannel.setMethodCallHandler { call, result in
      guard call.method == "pickMedia" else {
        result(FlutterMethodNotImplemented)
        return
      }
      let args = call.arguments as? [String: Any] ?? [:]
      DispatchQueue.main.async {
        presentMediaPicker(args: args, result: result)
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

  private static func presentMediaPicker(args: [String: Any], result: @escaping FlutterResult) {
    guard activeMediaCoordinator == nil else {
      result(
        FlutterError(
          code: "picker_busy",
          message: "正在选择附件，请先完成当前操作。",
          details: nil
        )
      )
      return
    }

    let rawSource = (args["source"] as? String) ?? ""
    let source: VerdorMediaSource
    switch rawSource {
    case "camera":
      source = .camera
    case "photo_library", "photoLibrary":
      source = .photoLibrary
    case "document":
      source = .document
    default:
      result(
        FlutterError(
          code: "invalid_source",
          message: "不支持的附件采集来源",
          details: nil
        )
      )
      return
    }

    let rawMaxItems = (args["maxItems"] as? NSNumber)?.intValue ?? 6
    let maxItems = min(16, max(1, rawMaxItems))
    let defaultMaxBytes = (source == .document) ? 4 * 1024 * 1024 : 10 * 1024 * 1024
    let rawMaxBytes = (args["maxBytesPerItem"] as? NSNumber)?.intValue ?? defaultMaxBytes
    let maxBytesPerItem = rawMaxBytes > 0 ? rawMaxBytes : defaultMaxBytes

    guard let rootVc = topMostViewController() else {
      result([])
      return
    }

    let coordinator = VerdorMediaPickerCoordinator(
      source: source,
      maxItems: maxItems,
      maxBytesPerItem: maxBytesPerItem
    ) { payload in
      activeMediaCoordinator = nil
      result(payload)
    }
    activeMediaCoordinator = coordinator
    coordinator.start(from: rootVc)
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
    var settled = false
    let settleOnce: (String?) -> Void = { value in
      guard !settled else { return }
      settled = true
      result(value)
    }
    let scanner = VerdorQrScannerViewController { scanned in
      settleOnce(scanned)
    }
    scanner.modalPresentationStyle = .fullScreen
    rootVc.present(scanner, animated: true) {
      if scanner.presentingViewController == nil {
        settleOnce(nil)
      }
    }
    DispatchQueue.main.async {
      if scanner.presentingViewController == nil && !scanner.isBeingPresented {
        settleOnce(nil)
      }
    }
  }

  private static func topMostViewController() -> UIViewController? {
    let activeScene = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .first { $0.activationState == .foregroundActive }
    let fallbackScene = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .first
    let scene = activeScene ?? fallbackScene
    let window = scene?.windows.first { $0.isKeyWindow } ?? scene?.windows.first
    var top = window?.rootViewController
    while let presented = top?.presentedViewController, !presented.isBeingDismissed {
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
    SecItemDelete(query as CFDictionary, nil)
  }
}

private enum VerdorMediaSource {
  case camera
  case photoLibrary
  case document
}

/// 系统相册、相机拍照与文档选择协调器（含 iPad Popover 锚定、下拉关闭监听与单次结算锁）。
private final class VerdorMediaPickerCoordinator: NSObject,
  UIImagePickerControllerDelegate,
  UINavigationControllerDelegate,
  PHPickerViewControllerDelegate,
  UIDocumentPickerDelegate,
  UIAdaptivePresentationControllerDelegate {
  private static let thumbnailMaxDimension = 320
  private static let thumbnailMaxBytes = 196_608
  private static let disallowedArchiveSuffixes: [String] = [
    ".zip", ".tar", ".gz", ".tgz", ".bz2", ".xz", ".7z",
    ".rar", ".zst", ".dmg", ".iso", ".pkg",
  ]
  private static let archiveErrorMessage = "暂不支持直接发送压缩包或磁盘镜像附件"
  private static let fileTooLargeMessage = "所选文件超出单次发送上限，请挑选更小的文件。"

  private let source: VerdorMediaSource
  private let maxItems: Int
  private let maxBytesPerItem: Int
  private let onComplete: (Any) -> Void
  private var settled = false
  private var didReceivePickerCallback = false
  private let tempUrlsLock = NSLock()
  private var trackedTempUrls: [URL] = []

  init(
    source: VerdorMediaSource,
    maxItems: Int,
    maxBytesPerItem: Int,
    onComplete: @escaping (Any) -> Void
  ) {
    self.source = source
    self.maxItems = maxItems
    self.maxBytesPerItem = maxBytesPerItem
    self.onComplete = onComplete
    super.init()
  }

  func start(from rootVc: UIViewController) {
    switch source {
    case .camera:
      startCamera(from: rootVc)
    case .photoLibrary:
      startPhotoLibrary(from: rootVc)
    case .document:
      startDocumentPicker(from: rootVc)
    }
  }

  // MARK: - Presentation & Dismissal

  func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
    didReceivePickerCallback = true
    settleSuccess([])
  }

  private static func configurePopover(_ controller: UIViewController, anchor rootVc: UIViewController) {
    if let popover = controller.popoverPresentationController {
      popover.sourceView = rootVc.view
      popover.sourceRect = CGRect(
        x: rootVc.view.bounds.midX,
        y: rootVc.view.bounds.midY,
        width: 1,
        height: 1
      )
      popover.permittedArrowDirections = []
    }
  }

  private func registerTemporaryUrls(_ urls: [URL]) {
    tempUrlsLock.lock()
    trackedTempUrls.append(contentsOf: urls)
    tempUrlsLock.unlock()
  }

  private func cleanupTemporaryResources() {
    tempUrlsLock.lock()
    let urls = trackedTempUrls
    trackedTempUrls.removeAll()
    tempUrlsLock.unlock()
    for tempUrl in urls {
      try? FileManager.default.removeItem(at: tempUrl)
    }
  }

  private func guardPickerMounted(_ picker: UIViewController) {
    DispatchQueue.main.async { [weak self] in
      guard let self = self else { return }
      if picker.presentingViewController == nil
        && !picker.isBeingPresented
        && !self.didReceivePickerCallback {
        self.cleanupTemporaryResources()
        self.settleSuccess([])
      }
    }
  }

  private func settleSuccess(_ items: [[String: Any]]) {
    let finishBlock = {
      guard !self.settled else { return }
      self.settled = true
      self.cleanupTemporaryResources()
      self.onComplete(items)
    }
    if Thread.isMainThread {
      finishBlock()
    } else {
      DispatchQueue.main.async(execute: finishBlock)
    }
  }

  private func settleError(code: String, message: String) {
    let finishBlock = {
      guard !self.settled else { return }
      self.settled = true
      self.cleanupTemporaryResources()
      self.onComplete(FlutterError(code: code, message: message, details: nil))
    }
    if Thread.isMainThread {
      finishBlock()
    } else {
      DispatchQueue.main.async(execute: finishBlock)
    }
  }

  // MARK: - Camera

  private func startCamera(from rootVc: UIViewController) {
    guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
      settleError(
        code: "camera_unavailable",
        message: "当前设备没有可用相机，请改从相册或文件中选择。"
      )
      return
    }
    let status = AVCaptureDevice.authorizationStatus(for: .video)
    switch status {
    case .denied, .restricted:
      settleError(
        code: "camera_permission_denied",
        message: "尚未获得相机权限，请在系统设置中开启相机访问后重试。"
      )
    case .notDetermined:
      AVCaptureDevice.requestAccess(for: .video) { [weak self, weak rootVc] granted in
        DispatchQueue.main.async {
          guard let self = self else { return }
          guard granted else {
            self.settleError(
              code: "camera_permission_denied",
              message: "尚未获得相机权限，请在系统设置中开启相机访问后重试。"
            )
            return
          }
          guard let anchor = rootVc else {
            self.settleSuccess([])
            return
          }
          self.presentCameraController(from: anchor)
        }
      }
    case .authorized:
      presentCameraController(from: rootVc)
    @unknown default:
      presentCameraController(from: rootVc)
    }
  }

  private func presentCameraController(from rootVc: UIViewController) {
    let picker = UIImagePickerController()
    picker.sourceType = .camera
    picker.mediaTypes = [UTType.image.identifier]
    picker.delegate = self
    picker.presentationController?.delegate = self
    Self.configurePopover(picker, anchor: rootVc)
    rootVc.present(picker, animated: true) { [weak self] in
      if picker.presentingViewController == nil {
        self?.cleanupTemporaryResources()
        self?.settleSuccess([])
      }
    }
    guardPickerMounted(picker)
  }

  func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
    didReceivePickerCallback = true
    picker.dismiss(animated: true) { [weak self] in
      self?.settleSuccess([])
    }
  }

  func imagePickerController(
    _ picker: UIImagePickerController,
    didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
  ) {
    didReceivePickerCallback = true
    let pickedImage = (info[.originalImage] as? UIImage) ?? (info[.editedImage] as? UIImage)
    picker.dismiss(animated: true) { [weak self] in
      guard let self = self else { return }
      guard let image = pickedImage else {
        self.settleError(code: "read_failed", message: "未能读取拍摄的照片，请重试。")
        return
      }
      let limit = self.maxBytesPerItem
      DispatchQueue.global(qos: .userInitiated).async {
        let fileName = "camera_\(Int(Date().timeIntervalSince1970 * 1000)).jpg"
        switch Self.encodeUIImagePayload(image: image, fileName: fileName, maxBytes: limit) {
        case .success(let item):
          self.settleSuccess([item])
        case .failure(let err):
          self.settleError(code: err.code, message: err.message)
        }
      }
    }
  }

  // MARK: - Photo Library (PHPickerViewController)

  private func startPhotoLibrary(from rootVc: UIViewController) {
    var config = PHPickerConfiguration()
    config.selectionLimit = max(1, maxItems)
    config.filter = .images
    config.preferredAssetRepresentationMode = .current

    let picker = PHPickerViewController(configuration: config)
    picker.delegate = self
    picker.presentationController?.delegate = self
    Self.configurePopover(picker, anchor: rootVc)
    rootVc.present(picker, animated: true) { [weak self] in
      if picker.presentingViewController == nil {
        self?.cleanupTemporaryResources()
        self?.settleSuccess([])
      }
    }
    guardPickerMounted(picker)
  }

  func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
    didReceivePickerCallback = true
    guard !results.isEmpty else {
      if picker.presentingViewController != nil && !picker.isBeingDismissed {
        picker.dismiss(animated: true) { [weak self] in
          self?.settleSuccess([])
        }
      } else {
        picker.dismiss(animated: true)
        settleSuccess([])
      }
      return
    }
    picker.dismiss(animated: true)

    let selected = Array(results.prefix(maxItems))
    let limit = maxBytesPerItem
    let group = DispatchGroup()
    let lock = NSLock()
    var indexedItems = [[String: Any]?](repeating: nil, count: selected.count)
    var firstFailure: MediaProcessFailure?

    for (index, entry) in selected.enumerated() {
      let provider = entry.itemProvider
      let fallbackBase = provider.suggestedName?.trimmingCharacters(in: .whitespacesAndNewlines)
      if let rawSuggested = fallbackBase, Self.isDisallowedArchive(fileName: rawSuggested) {
        settleError(code: "archive_disallowed", message: Self.archiveErrorMessage)
        return
      }

      group.enter()
      provider.loadFileRepresentation(forTypeIdentifier: UTType.image.identifier) { url, _ in
        if let fileUrl = url {
          let outcome = Self.encodeImageFilePayload(
            url: fileUrl,
            suggestedBaseName: fallbackBase,
            index: index,
            maxBytes: limit
          )
          lock.lock()
          switch outcome {
          case .success(let payload):
            indexedItems[index] = payload
          case .failure(let err):
            if firstFailure == nil {
              firstFailure = err
            }
          }
          lock.unlock()
          group.leave()
          return
        }

        if provider.canLoadObject(ofClass: UIImage.self) {
          provider.loadObject(ofClass: UIImage.self) { object, _ in
            defer { group.leave() }
            guard let uiImage = object as? UIImage else {
              lock.lock()
              if firstFailure == nil {
                firstFailure = MediaProcessFailure(
                  code: "read_failed",
                  message: "未能读取所选照片，请重试。"
                )
              }
              lock.unlock()
              return
            }
            let base = (fallbackBase?.isEmpty == false) ? fallbackBase! : "photo_\(index + 1)"
            let fileName = Self.ensureJpegFileName(base)
            let outcome = Self.encodeUIImagePayload(
              image: uiImage,
              fileName: fileName,
              maxBytes: limit
            )
            lock.lock()
            switch outcome {
            case .success(let payload):
              indexedItems[index] = payload
            case .failure(let err):
              if firstFailure == nil {
                firstFailure = err
              }
            }
            lock.unlock()
          }
        } else {
          lock.lock()
          if firstFailure == nil {
            firstFailure = MediaProcessFailure(
              code: "read_failed",
              message: "未能读取所选照片，请重试。"
            )
          }
          lock.unlock()
          group.leave()
        }
      }
    }

    group.notify(queue: .main) { [weak self] in
      guard let self = self else { return }
      if let failure = firstFailure {
        self.settleError(code: failure.code, message: failure.message)
        return
      }
      let compact = indexedItems.compactMap { $0 }
      self.settleSuccess(compact)
    }
  }

  // MARK: - Document Picker (UIDocumentPickerViewController)

  private func startDocumentPicker(from rootVc: UIViewController) {
    let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.item], asCopy: true)
    picker.allowsMultipleSelection = maxItems > 1
    picker.delegate = self
    picker.presentationController?.delegate = self
    Self.configurePopover(picker, anchor: rootVc)
    rootVc.present(picker, animated: true) { [weak self] in
      if picker.presentingViewController == nil {
        self?.cleanupTemporaryResources()
        self?.settleSuccess([])
      }
    }
    guardPickerMounted(picker)
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    didReceivePickerCallback = true
    settleSuccess([])
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    didReceivePickerCallback = true
    registerTemporaryUrls(urls)
    guard !urls.isEmpty else {
      settleSuccess([])
      return
    }
    let limit = maxBytesPerItem
    let maxCount = maxItems

    DispatchQueue.global(qos: .userInitiated).async { [weak self] in
      defer {
        if let self = self {
          self.cleanupTemporaryResources()
        } else {
          for tempUrl in urls {
            try? FileManager.default.removeItem(at: tempUrl)
          }
        }
      }
      guard let self = self else { return }

      var payloads: [[String: Any]] = []
      for url in urls.prefix(maxCount) {
        let rawName = url.lastPathComponent.trimmingCharacters(in: .whitespacesAndNewlines)
        let fileName = rawName.isEmpty ? "document.bin" : rawName

        if Self.isDisallowedArchive(fileName: fileName) {
          self.settleError(code: "archive_disallowed", message: Self.archiveErrorMessage)
          return
        }

        let resourceValues = try? url.resourceValues(
          forKeys: [.fileSizeKey, .isDirectoryKey, .contentTypeKey]
        )
        if resourceValues?.isDirectory == true {
          self.settleError(
            code: "directory_disallowed",
            message: "暂不支持直接发送文件夹，请选择具体的文件。"
          )
          return
        }
        if let declaredSize = resourceValues?.fileSize, declaredSize > limit {
          self.settleError(code: "file_too_large", message: Self.fileTooLargeMessage)
          return
        }

        guard let data = try? Data(contentsOf: url, options: .mappedIfSafe) else {
          self.settleError(code: "read_failed", message: "未能读取所选文档，请重试。")
          return
        }
        if data.count > limit {
          self.settleError(code: "file_too_large", message: Self.fileTooLargeMessage)
          return
        }
        if data.isEmpty {
          self.settleError(code: "empty_file", message: "所选文件内容为空，请选择有效文件。")
          return
        }

        let mimeType = resourceValues?.contentType?.preferredMIMEType
          ?? UTType(filenameExtension: url.pathExtension)?.preferredMIMEType
          ?? Self.guessMimeType(fileName: fileName)

        var item: [String: Any] = [
          "fileName": fileName,
          "mimeType": mimeType,
          "bytes": FlutterStandardTypedData(bytes: data),
        ]

        if mimeType.hasPrefix("image/"),
           let src = CGImageSourceCreateWithData(data as CFData, nil),
           let dims = Self.extractOrientedDimensions(from: src),
           let thumb = Self.generateThumbnailFromSource(src) {
          item["thumbnailBytes"] = FlutterStandardTypedData(bytes: thumb)
          item["width"] = dims.width
          item["height"] = dims.height
        }

        payloads.append(item)
      }

      self.settleSuccess(payloads)
    }
  }

  // MARK: - Image Compression & Thumbnail Helpers

  private struct MediaProcessFailure: Error {
    let code: String
    let message: String
  }

  private static func isDisallowedArchive(fileName: String) -> Bool {
    let lower = fileName.lowercased()
    return disallowedArchiveSuffixes.contains { lower.hasSuffix($0) }
  }

  private static func encodeImageFilePayload(
    url: URL,
    suggestedBaseName: String?,
    index: Int,
    maxBytes: Int
  ) -> Result<[String: Any], MediaProcessFailure> {
    let urlName = url.lastPathComponent.trimmingCharacters(in: .whitespacesAndNewlines)
    let rawFileName = !urlName.isEmpty
      ? urlName
      : ((suggestedBaseName?.isEmpty == false) ? suggestedBaseName! : "photo_\(index + 1).jpg")

    if isDisallowedArchive(fileName: rawFileName) {
      return .failure(MediaProcessFailure(code: "archive_disallowed", message: archiveErrorMessage))
    }

    guard let src = CGImageSourceCreateWithURL(url as CFURL, nil) else {
      return .failure(MediaProcessFailure(code: "read_failed", message: "未能解析所选图片格式。"))
    }

    guard let thumbData = generateThumbnailFromSource(src) else {
      return .failure(MediaProcessFailure(code: "read_failed", message: "生成图片缩略图失败，请重试。"))
    }

    let attrs = try? FileManager.default.attributesOfItem(atPath: url.path)
    let fileSize = (attrs?[.size] as? NSNumber)?.intValue ?? 0
    let utiString = (CGImageSourceGetType(src) as String?) ?? ""
    let utType = UTType(utiString) ?? UTType(filenameExtension: url.pathExtension)

    let isDirectWebImage = utType?.conforms(to: .jpeg) == true
      || utType?.conforms(to: .png) == true
      || utType?.conforms(to: .gif) == true
      || utType?.conforms(to: .webP) == true

    if isDirectWebImage && fileSize > 0 && fileSize <= maxBytes,
       let rawData = try? Data(contentsOf: url),
       !rawData.isEmpty && rawData.count <= maxBytes,
       let dims = extractOrientedDimensions(from: src) {
      let mime = utType?.preferredMIMEType ?? guessMimeType(fileName: rawFileName)
      return .success([
        "fileName": rawFileName,
        "mimeType": mime,
        "bytes": FlutterStandardTypedData(bytes: rawData),
        "thumbnailBytes": FlutterStandardTypedData(bytes: thumbData),
        "width": dims.width,
        "height": dims.height,
      ])
    }

    // 超出单张字节上限或为 HEIC/RAW/TIFF 等非通用格式时，降采样重编码为 JPEG。
    let candidateMaxPixels = [4096, 2560, 1920, 1440, 1024]
    let candidateQualities: [CGFloat] = [0.85, 0.70, 0.55, 0.40]
    for maxPixel in candidateMaxPixels {
      let thumbOpts: [CFString: Any] = [
        kCGImageSourceCreateThumbnailFromImageAlways: true,
        kCGImageSourceCreateThumbnailWithTransform: true,
        kCGImageSourceShouldCacheImmediately: true,
        kCGImageSourceThumbnailMaxPixelSize: maxPixel,
      ]
      guard let cgImage = CGImageSourceCreateThumbnailAtIndex(src, 0, thumbOpts as CFDictionary) else {
        continue
      }
      let rendered = UIImage(cgImage: cgImage)
      for quality in candidateQualities {
        if let jpegData = rendered.jpegData(compressionQuality: quality),
           !jpegData.isEmpty && jpegData.count <= maxBytes {
          return .success([
            "fileName": ensureJpegFileName(rawFileName),
            "mimeType": "image/jpeg",
            "bytes": FlutterStandardTypedData(bytes: jpegData),
            "thumbnailBytes": FlutterStandardTypedData(bytes: thumbData),
            "width": cgImage.width,
            "height": cgImage.height,
          ])
        }
      }
    }

    return .failure(MediaProcessFailure(code: "file_too_large", message: fileTooLargeMessage))
  }

  private static func encodeUIImagePayload(
    image: UIImage,
    fileName: String,
    maxBytes: Int
  ) -> Result<[String: Any], MediaProcessFailure> {
    if isDisallowedArchive(fileName: fileName) {
      return .failure(MediaProcessFailure(code: "archive_disallowed", message: archiveErrorMessage))
    }

    let pixelWidth = max(1.0, image.size.width * image.scale)
    let pixelHeight = max(1.0, image.size.height * image.scale)
    guard let thumbData = renderConstrainedThumbnail(
      from: image,
      pixelWidth: pixelWidth,
      pixelHeight: pixelHeight
    ) else {
      return .failure(MediaProcessFailure(code: "read_failed", message: "生成图片缩略图失败，请重试。"))
    }

    let maxOriginalSide = Int(max(pixelWidth, pixelHeight))
    let dimensionSteps = [min(maxOriginalSide, 4096), 2560, 1920, 1440, 1024]
    let qualities: [CGFloat] = [0.86, 0.72, 0.56, 0.40]

    for maxDim in dimensionSteps where maxDim > 0 {
      let scale = min(1.0, CGFloat(maxDim) / max(pixelWidth, pixelHeight))
      let targetW = max(1, Int(round(pixelWidth * scale)))
      let targetH = max(1, Int(round(pixelHeight * scale)))
      let normalized = renderOpaqueBitmap(image: image, width: targetW, height: targetH)
      for quality in qualities {
        if let jpegData = normalized.jpegData(compressionQuality: quality),
           !jpegData.isEmpty && jpegData.count <= maxBytes {
          return .success([
            "fileName": ensureJpegFileName(fileName),
            "mimeType": "image/jpeg",
            "bytes": FlutterStandardTypedData(bytes: jpegData),
            "thumbnailBytes": FlutterStandardTypedData(bytes: thumbData),
            "width": targetW,
            "height": targetH,
          ])
        }
      }
    }

    return .failure(MediaProcessFailure(code: "file_too_large", message: fileTooLargeMessage))
  }

  private static func extractOrientedDimensions(from src: CGImageSource) -> (width: Int, height: Int)? {
    guard let props = CGImageSourceCopyPropertiesAtIndex(src, 0, nil) as? [CFString: Any],
          let rawW = (props[kCGImagePropertyPixelWidth] as? NSNumber)?.intValue,
          let rawH = (props[kCGImagePropertyPixelHeight] as? NSNumber)?.intValue,
          rawW > 0, rawH > 0 else {
      return nil
    }
    let orientation = (props[kCGImagePropertyOrientation] as? NSNumber)?.intValue ?? 1
    if (5...8).contains(orientation) {
      return (width: rawH, height: rawW)
    }
    return (width: rawW, height: rawH)
  }

  private static func generateThumbnailFromSource(_ src: CGImageSource) -> Data? {
    for maxSide in [thumbnailMaxDimension, 224] {
      let opts: [CFString: Any] = [
        kCGImageSourceCreateThumbnailFromImageAlways: true,
        kCGImageSourceCreateThumbnailWithTransform: true,
        kCGImageSourceShouldCacheImmediately: true,
        kCGImageSourceThumbnailMaxPixelSize: maxSide,
      ]
      guard let cgImage = CGImageSourceCreateThumbnailAtIndex(src, 0, opts as CFDictionary) else {
        continue
      }
      let opaque = renderOpaqueBitmap(
        image: UIImage(cgImage: cgImage),
        width: max(1, cgImage.width),
        height: max(1, cgImage.height)
      )
      for quality: CGFloat in [0.78, 0.62, 0.48, 0.34, 0.20] {
        if let jpeg = opaque.jpegData(compressionQuality: quality),
           !jpeg.isEmpty && jpeg.count <= thumbnailMaxBytes {
          return jpeg
        }
      }
    }
    return nil
  }

  private static func renderConstrainedThumbnail(
    from image: UIImage,
    pixelWidth: CGFloat,
    pixelHeight: CGFloat
  ) -> Data? {
    for maxSide in [thumbnailMaxDimension, 224] {
      let scale = min(1.0, CGFloat(maxSide) / max(pixelWidth, pixelHeight))
      let targetW = max(1, Int(round(pixelWidth * scale)))
      let targetH = max(1, Int(round(pixelHeight * scale)))
      let rendered = renderOpaqueBitmap(image: image, width: targetW, height: targetH)
      for quality: CGFloat in [0.78, 0.62, 0.48, 0.34, 0.20] {
        if let jpeg = rendered.jpegData(compressionQuality: quality),
           !jpeg.isEmpty && jpeg.count <= thumbnailMaxBytes {
          return jpeg
        }
      }
    }
    return nil
  }

  private static func renderOpaqueBitmap(image: UIImage, width: Int, height: Int) -> UIImage {
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1.0
    format.opaque = true
    let size = CGSize(width: width, height: height)
    let renderer = UIGraphicsImageRenderer(size: size, format: format)
    return renderer.image { ctx in
      UIColor.white.setFill()
      ctx.fill(CGRect(origin: .zero, size: size))
      image.draw(in: CGRect(origin: .zero, size: size))
    }
  }

  private static func ensureJpegFileName(_ rawName: String) -> String {
    let trimmed = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else { return "image.jpg" }
    let ns = trimmed as NSString
    let ext = ns.pathExtension.lowercased()
    if ext == "jpg" || ext == "jpeg" {
      return trimmed
    }
    let stem = ns.deletingPathExtension
    return stem.isEmpty ? "image.jpg" : "\(stem).jpg"
  }

  private static func guessMimeType(fileName: String) -> String {
    let ext = (fileName as NSString).pathExtension.lowercased()
    switch ext {
    case "jpg", "jpeg": return "image/jpeg"
    case "png": return "image/png"
    case "gif": return "image/gif"
    case "webp": return "image/webp"
    case "svg": return "image/svg+xml"
    case "pdf": return "application/pdf"
    case "json": return "application/json"
    case "md", "markdown": return "text/markdown"
    case "txt", "log", "csv", "yaml", "yml", "toml", "xml", "patch", "diff":
      return "text/plain"
    default:
      return "application/octet-stream"
    }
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
