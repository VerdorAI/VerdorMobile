<!-- init-deep:synced@8bedd4a -->

# lib/platform · 知识索引

## 概述

定义移动三端（iOS / Android / HarmonyOS NEXT）七大原生能力抽象端口与 `MethodChannel` 桥接实现，统一承接硬件安全存储、生物识别、系统实况胶囊、原生扫码、离线推送、`verdor://` 深度链接与零常驻权限系统媒体/文档采集（`MediaPickerPort`），并在无宿主测试或权限受限时自动平滑降级。

## 目录结构

```text
lib/platform/
├── platform_ports.dart        # 七大端口接口、MobileCapabilities / LiveActivitySummary / PickedMediaPayload 与内存测试桩
└── method_channel_ports.dart  # VerdorPlatformChannels 常量、MethodChannel 实现与 DisposablePlatformPort

对应三端原生桥接实现：
├── ios/Runner/VerdorNativePlugin.swift         # Keychain / LAContext / AVFoundation 扫码 / LiveActivity(降级) / APNs / DeepLink / PHPicker+UIImagePicker+UIDocumentPicker
├── ios/Runner/AppDelegate.swift · SceneDelegate.swift  # UIScene 冷热启动 verdor:// 深链与 APNs 回调注册
├── android/app/src/main/kotlin/dev/verdor/verdor_mobile/VerdorNativePlugin.kt  # AndroidKeyStore AES-256-GCM / BiometricPrompt / 持续进度通知 / 系统扫码 / PhotoPicker+VerdorCameraFileProvider+OpenDocument
├── android/app/src/main/kotlin/dev/verdor/verdor_mobile/MainActivity.kt        # Activity 弱引用绑定、onNewIntent 深链与 onActivityResult 扫码及媒体/文档采集结果回传
├── ohos/entry/src/main/ets/plugins/VerdorNativePlugin.ets                      # AssetStore 主密钥 + AES-256-GCM / UserAuthKit / LiveViewKit / ScanKit / Want 深链 / PhotoViewPicker+cameraPicker+DocumentViewPicker
└── ohos/entry/src/main/ets/entryability/EntryAbility.ets                       # onCreate / onNewWant 深链转发与插件注册
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 查看/扩展原生能力抽象契约 | `platform_ports.dart` | 七大接口：`SecureStoragePort`、`BiometricPort`、`LiveActivityPort`、`QrScannerPort`、`PushPort`、`SystemLinkPort`、`MediaPickerPort` |
| 核对 7 条 `MethodChannel` 通道名与降级逻辑 | `method_channel_ports.dart` | `VerdorPlatformChannels` 常量与 `MissingPluginException` / `PlatformException` 自动降级封装 |
| 修改 iOS 安全存储 / 面容 / 扫码 / 深链 / 媒体采集桥接 | `../../ios/Runner/VerdorNativePlugin.swift` | `Keychain`、`LAContext`、`AVFoundation`、`PHPicker`/`UIDocumentPicker`（静态强引用保活协调器 + iPad `popoverPresentationController` + `presentationControllerDidDismiss`） |
| 修改 Android Keystore / 生物识别 / 实况通知 / 媒体采集 | `../../android/app/src/main/kotlin/dev/verdor/verdor_mobile/VerdorNativePlugin.kt` | `AndroidKeyStore` AES-256-GCM、`BiometricPrompt`、`ACTION_PICK_IMAGES`（仅 `maxItems > 1` 设 `EXTRA_PICK_IMAGES_MAX`）与内部受限 `VerdorCameraFileProvider` |
| 修改 HarmonyOS NEXT 加密存储 / 实况窗 / 扫码 / 媒体采集 | `../../ohos/entry/src/main/ets/plugins/VerdorNativePlugin.ets` | `@kit.AssetStoreKit` 32B 主密钥、`PhotoViewPicker` / `cameraPicker`（预创建 `cacheDir` 空文件 `saveUri`） / `DocumentViewPicker`（`openSync -> statSync(file.fd)`） |
| 校验测试环境内存桩 | `platform_ports.dart` | `InMemorySecureStorage`、`StubBiometricPort`、`StubLiveActivityPort`、`StubQrScannerPort`、`StubMediaPickerPort`、`StubSystemLinkPort` |

## 约定

- **固定七通道命名契约**：`dev.verdor.mobile/secure_storage`、`biometric`、`live_activity`、`qr_scanner`、`push`、`system`、`media_picker`，Dart 与三端原生代码必须逐字一致。
- **零常驻相册/存储权限媒体采集（`design/0096`）**：
  - Android 严禁在 `AndroidManifest.xml` 声明 `CAMERA`、`READ_MEDIA_IMAGES` 或 `READ_EXTERNAL_STORAGE`（声明 `CAMERA` 却不动态申请会导致 `ACTION_IMAGE_CAPTURE` 抛 `SecurityException`）；拍照仅通过受限 `VerdorCameraFileProvider` 映射 `cacheDir/camera_captures/`；
  - HarmonyOS 严禁对跨沙箱 Picker `uri` 直接调用 `fs.statSync(uri)`（必抛 `13900002`），一律 `fs.openSync(uri, READ_ONLY)` → `fs.statSync(file.fd)`；
  - 三端图片采集均同步产出长边 `<= 320px` 且体积 `<= 192 KiB` 的 JPEG `thumbnailBytes`，并前置拦截 `.zip/.tar/.gz/.7z/.rar` 等归档包。
- **硬件安全存储与鸿蒙 1024B 主密钥拆分**：iOS 用 `Keychain`；Android 用 `AndroidKeyStore` 生成 256 位 AES-GCM 密钥加密后存 `SharedPreferences`；HarmonyOS 用 `@kit.AssetStoreKit` 仅托管 32 字节 AES-256-GCM 主密钥（严守 `AssetStore` 单条 1,024B 上限），业务密文以 `enc:v1:` 前缀存 `@kit.ArkData` `preferences`，读取旧明文时执行一次性透明加密迁移。
- **失败闭环与平滑降级**：
  - 生物识别硬件不可用、未录入或用户取消时**必须返回 `false`**，严禁假通过；
  - 系统实况胶囊（iOS 无独立 Widget Extension `.appex`、Android 无 `POST_NOTIFICATIONS`、HarmonyOS 无 LiveView 权限/权益）统一返回 `false`，由上层自动降级为应用内 `InAppLiveCapsule`；
  - `LiveActivitySummary` 严禁携带明文代码、命令全文或本机路径；
  - `openExternalUrl` 仅放行 `http://` 与 `https://`，`verdor://` 扫码与深链原始字符串必须交由 `VerdorMagicLinkParser` 校验后才可消费。
- **显式释放广播通道**：`MethodChannelLiveActivityPort` 与 `MethodChannelSystemLinkPort` 实现 `DisposablePlatformPort`，按 `_activeOwner` 守卫精确注销 `setMethodCallHandler(null)`，避免多测试容器交叉清理或内存泄漏。

## 反模式

- 在 `lib/features/` 或 `lib/transport/` 中直接新建 `MethodChannel` 绕过 `platform_ports.dart` 抽象，破坏测试桩替换与统一降级。
- 把大块会话或设备 JSON 直接写入鸿蒙 `@kit.AssetStoreKit`，触发 1,024B 容量上限导致写入失败。
- 在 Android `MainActivity` 生命周期外或无 `Activity` 引用时强行放行生物识别认证（曾导致安全假通过）。
- 在 iOS 仅实现 `AppDelegate.application(_:open:options:)` 而遗漏 `SceneDelegate` 的 `willConnectTo` / `openURLContexts`，导致 `UIApplicationSceneManifest` 启用后冷/热启动 `verdor://` 深链丢失。
- 在 `lib/ui/` 中导入 `lib/platform/`（违反 `make check-boundaries` 反向依赖红线）。

## 调试路径

1. **检查通道注册与方法名**：核对 `VerdorPlatformChannels` 常量与 `ios/Runner/VerdorNativePlugin.swift`、`android/.../VerdorNativePlugin.kt`、`ohos/.../VerdorNativePlugin.ets` 的通道名及方法名是否完全一致。
2. **排查深链未触发**：
   - iOS：检查 `ios/Runner/Info.plist` 的 `CFBundleURLSchemes=verdor` 与 `SceneDelegate.swift` 冷热启动转发，确认冷启动 `pendingInitialDeepLink` 被 `getInitialDeepLink()` 读取；
   - Android：检查 `AndroidManifest.xml` 中 `MainActivity` 的 `android:launchMode="singleTask"` 与 `verdor` scheme `intent-filter`；
   - HarmonyOS：检查 `ohos/entry/src/main/module.json5` 的 `verdor` URI skill 及 `EntryAbility.ets` 的 `onCreate` / `onNewWant`。
3. **排查实况胶囊未出现**：查看 `LiveActivityPort.startOrUpdate` 返回值（`false` 时确认 `InAppLiveCapsule` 是否在 `lib/app/app.dart` 接管）以及 `mobilePreferencesProvider.liveCapsuleEnabled` 开关状态。
4. **验证无宿主单测兼容性**：运行 `make test-widget`，确认 `MissingPluginException` 均安全落回测试桩或降级分支，且无未释放的 `StreamController`。
