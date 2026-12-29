/// 三端原生端口 `MethodChannel` 实现与能力降级封装。
///
/// 依据 `design/0018`、`spec/0013` 与 `spec/0019`：通过固定原生通道对接
/// iOS Swift / Android Kotlin / HarmonyOS ArkTS 原生桥接；在无宿主测试环境
/// 或低版本权限受限设备上自动平滑降级，零崩溃。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';

/// 支持显式注销原生 `MethodChannel` 回调与内部广播流的可释放端口契约。
abstract interface class DisposablePlatformPort {
  /// 释放底层原生通道处理器与广播流控制器。
  Future<void> dispose();
}

/// 移动端统一原生桥接通道名常量。
abstract final class VerdorPlatformChannels {
  /// 安全存储通道名（Keychain / Android Keystore / AssetStore·HUKS）。
  static const String secureStorage = 'dev.verdor.mobile/secure_storage';

  /// 生物识别通道名（LAContext / BiometricPrompt / UserAuth Kit）。
  static const String biometric = 'dev.verdor.mobile/biometric';

  /// 系统级实况活动胶囊通道名（ActivityKit / Live Updates / LiveViewKit）。
  static const String liveActivity = 'dev.verdor.mobile/live_activity';

  /// 原生扫码配对通道名（AVFoundation / 系统扫码器 / ScanKit）。
  static const String qrScanner = 'dev.verdor.mobile/qr_scanner';

  /// 离线推送唤醒通道名（APNs / FCM / HarmonyOS Push Kit）。
  static const String push = 'dev.verdor.mobile/push';

  /// 外部浏览器拉起与深度链接回调通道名。
  static const String system = 'dev.verdor.mobile/system';

  /// 三端零权限媒体与文档采集通道名（`design/0096`）。
  static const String mediaPicker = 'dev.verdor.mobile/media_picker';
}

// ==============================
// 三端 MethodChannel 端口实现与无宿主降级封装
// ==============================

/// 基于 [MethodChannel] 的硬件安全存储端口（支持无宿主环境降级）。
class MethodChannelSecureStorage implements SecureStoragePort {
  /// 构造安全存储端口，可选注入测试用 [fallback]。
  MethodChannelSecureStorage({SecureStoragePort? fallback})
    : _fallback = fallback ?? InMemorySecureStorage();

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.secureStorage,
  );
  final SecureStoragePort _fallback;

  @override
  Future<String?> read(String key) async {
    try {
      return await _channel.invokeMethod<String>('read', <String, String>{
        'key': key,
      });
    } on MissingPluginException {
      return _fallback.read(key);
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _channel.invokeMethod<void>('write', <String, String>{
        'key': key,
        'value': value,
      });
    } on MissingPluginException {
      await _fallback.write(key, value);
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _channel.invokeMethod<void>('delete', <String, String>{'key': key});
    } on MissingPluginException {
      await _fallback.delete(key);
    }
  }
}

/// 基于 [MethodChannel] 的系统生物识别认证端口。
class MethodChannelBiometricPort implements BiometricPort {
  /// 构造生物识别端口。
  const MethodChannelBiometricPort({
    this._fallback = const StubBiometricPort(),
  });

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.biometric,
  );
  final BiometricPort _fallback;

  @override
  Future<bool> canAuthenticate() async {
    try {
      return await _channel.invokeMethod<bool>('canAuthenticate') ?? false;
    } on MissingPluginException {
      return _fallback.canAuthenticate();
    }
  }

  @override
  Future<bool> authenticate({required String reason}) async {
    try {
      return await _channel.invokeMethod<bool>('authenticate', <String, String>{
            'reason': reason,
          }) ??
          false;
    } on MissingPluginException {
      return _fallback.authenticate(reason: reason);
    }
  }
}

/// 基于 [MethodChannel] 的系统级实时活动胶囊端口（不支持时安全返回 `false`）。
///
/// 支持 iOS（ActivityKit）、Android（Live Updates）与 HarmonyOS NEXT（LiveViewKit）；
/// 无宿主或权限关闭时返回 `false`，交由上层自动回落至应用内胶囊。持有原生回调与广播流，
/// 由创建方负责调用 [dispose] 注销通道处理器并关闭流控制器。
class MethodChannelLiveActivityPort
    implements LiveActivityPort, DisposablePlatformPort {
  /// 构造实况活动通道端口。
  MethodChannelLiveActivityPort() {
    _activeOwner = this;
    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'onTapAction') {
        final target = call.arguments as String?;
        if (target != null && target.isNotEmpty && !_tapController.isClosed) {
          _tapController.add(target);
        }
      }
    });
  }

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.liveActivity,
  );
  static MethodChannelLiveActivityPort? _activeOwner;
  final StreamController<String> _tapController =
      StreamController<String>.broadcast();

  @override
  Future<bool> startOrUpdate(LiveActivitySummary summary) async {
    try {
      return await _channel.invokeMethod<bool>(
            'startOrUpdate',
            <String, Object>{
              'taskId': summary.taskId,
              'daemonId': summary.daemonId,
              'sessionId': summary.sessionId,
              'title': summary.title,
              'detail': summary.detail,
              'badgeLabel': summary.badgeLabel,
              'isWarning': summary.isWarning,
            },
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> end(String taskId) async {
    try {
      await _channel.invokeMethod<void>('end', <String, String>{
        'taskId': taskId,
      });
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  @override
  Stream<String> get onTapAction => _tapController.stream;

  /// 注销原生回调并关闭广播流控制器。
  @override
  Future<void> dispose() async {
    if (identical(_activeOwner, this)) {
      _activeOwner = null;
      _channel.setMethodCallHandler(null);
    }
    if (!_tapController.isClosed) {
      await _tapController.close();
    }
  }
}

/// 基于 [MethodChannel] 的原生扫码配对端口。
class MethodChannelQrScannerPort implements QrScannerPort {
  /// 构造扫码端口。
  const MethodChannelQrScannerPort();

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.qrScanner,
  );

  @override
  Future<String?> scanPairingQr() async {
    try {
      final raw = await _channel.invokeMethod<String>('scanPairingQr');
      final trimmed = raw?.trim();
      return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

/// 基于 [MethodChannel] 的离线推送唤醒端口（二期 `PushGateway` 预留）。
///
/// 无宿主测试环境下 [getToken] 安全返回 `null`；调用方须在不再使用时调用 [dispose]
/// 关闭令牌轮换广播流控制器。
class MethodChannelPushPort implements PushPort {
  /// 构造推送端口。
  MethodChannelPushPort();

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.push,
  );
  final StreamController<String> _refreshController =
      StreamController<String>.broadcast();

  @override
  Future<String?> getToken() async {
    try {
      return await _channel.invokeMethod<String>('getToken');
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Stream<String> get onTokenRefresh => _refreshController.stream;

  /// 关闭广播流控制器。
  Future<void> dispose() => _refreshController.close();
}

/// 基于 [MethodChannel] 的外部浏览器唤起与 OAuth2 深链接收端口。
///
/// 对接 iOS / Android / HarmonyOS NEXT 原生外链与 `verdor://` 深度链接桥接；
/// 构造时注册原生方法通道监听，调用方须在销毁阶段调用 [dispose] 注销监听并关闭广播流。
class MethodChannelSystemLinkPort
    implements SystemLinkPort, DisposablePlatformPort {
  /// 构造系统链接端口，可选注入测试回调覆写 [onOpenUrl]。
  MethodChannelSystemLinkPort({this.onOpenUrl}) {
    _activeOwner = this;
    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'onDeepLink') {
        final uri = call.arguments as String?;
        if (uri != null && uri.isNotEmpty && !_deepLinkController.isClosed) {
          _deepLinkController.add(uri);
        }
      }
    });
  }

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.system,
  );
  static MethodChannelSystemLinkPort? _activeOwner;

  /// 可选外部浏览器拉起覆写回调。
  final Future<bool> Function(String url)? onOpenUrl;
  final StreamController<String> _deepLinkController =
      StreamController<String>.broadcast();

  @override
  Future<bool> openExternalUrl(String url) async {
    final override = onOpenUrl;
    if (override != null) {
      return override(url);
    }
    try {
      return await _channel.invokeMethod<bool>('openUrl', <String, String>{
            'url': url,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<String?> getInitialDeepLink() async {
    try {
      return await _channel.invokeMethod<String>('getInitialDeepLink');
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Stream<String> get onDeepLink => _deepLinkController.stream;

  /// 注销原生回调并关闭深度链接广播流。
  @override
  Future<void> dispose() async {
    if (identical(_activeOwner, this)) {
      _activeOwner = null;
      _channel.setMethodCallHandler(null);
    }
    if (!_deepLinkController.isClosed) {
      await _deepLinkController.close();
    }
  }
}

/// 基于 [MethodChannel] 的三端原生媒体与文档采集端口（`design/0096`、`spec/0019`）。
///
/// 对接 iOS `PHPickerViewController` / `UIImagePickerController` / `UIDocumentPickerViewController`、
/// Android Photo Picker / `ACTION_IMAGE_CAPTURE` / `ACTION_OPEN_DOCUMENT` 与
/// HarmonyOS NEXT `PhotoViewPicker` / `cameraPicker` / `DocumentViewPicker`。
/// 原生层返回结构化错误码时统一转换为遵循 `spec/0007` 的自然中文 [VerdorError]。
class MethodChannelMediaPickerPort implements MediaPickerPort {
  /// 构造原生媒体采集通道端口。
  const MethodChannelMediaPickerPort();

  static const MethodChannel _channel = MethodChannel(
    VerdorPlatformChannels.mediaPicker,
  );

  @override
  Future<List<PickedMediaPayload>> pickMedia({
    required MobileMediaSource source,
    int maxItems = 6,
    int maxBytesPerItem = 10 * 1024 * 1024,
  }) async {
    try {
      final rawList = await _channel.invokeMethod<List<Object?>>(
        'pickMedia',
        <String, Object>{
          'source': source.name,
          'maxItems': maxItems.clamp(1, 16),
          'maxBytesPerItem': maxBytesPerItem,
        },
      );
      if (rawList == null || rawList.isEmpty) {
        return const <PickedMediaPayload>[];
      }
      final parsed = <PickedMediaPayload>[];
      for (final entry in rawList) {
        if (entry is! Map<Object?, Object?>) {
          continue;
        }
        final bytes = _asUint8List(entry['bytes']);
        if (bytes == null || bytes.isEmpty) {
          continue;
        }
        if (bytes.length > maxBytesPerItem) {
          throw const VerdorError(
            kind: VerdorErrorKind.unknown,
            userMessage: '所选文件体积超出单次发送上限，请挑选更小的文件。',
          );
        }
        final rawName = (entry['fileName'] as String?)?.trim() ?? '';
        final rawMime = (entry['mimeType'] as String?)?.trim() ?? '';
        parsed.add(
          PickedMediaPayload(
            fileName: rawName.isNotEmpty ? rawName : 'attachment.bin',
            mimeType: rawMime.isNotEmpty ? rawMime : 'application/octet-stream',
            bytes: bytes,
            thumbnailBytes: _asUint8List(entry['thumbnailBytes']),
            width: (entry['width'] as num?)?.toInt(),
            height: (entry['height'] as num?)?.toInt(),
          ),
        );
      }
      return List<PickedMediaPayload>.unmodifiable(parsed);
    } on MissingPluginException {
      return const <PickedMediaPayload>[];
    } on PlatformException catch (err) {
      throw VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: _mapNativePickerError(err),
        detail: '${err.code}: ${err.message ?? ''}',
      );
    }
  }

  static Uint8List? _asUint8List(Object? value) {
    if (value is Uint8List) {
      return value;
    }
    if (value is List<int>) {
      return Uint8List.fromList(value);
    }
    return null;
  }

  static String _mapNativePickerError(PlatformException err) {
    final cleanMsg = err.message?.trim() ?? '';
    return switch (err.code) {
      'camera_unavailable' =>
        cleanMsg.isNotEmpty ? cleanMsg : '当前设备没有可用相机，请改从相册或文件中选择。',
      'camera_permission_denied' =>
        cleanMsg.isNotEmpty ? cleanMsg : '尚未获得相机权限，请在系统设置中开启相机访问后重试。',
      'file_too_large' =>
        cleanMsg.isNotEmpty
            ? cleanMsg
            : '所选文件超出发送大小上限（图片不超过 10 MB，文档不超过 4 MB）。',
      'archive_disallowed' =>
        cleanMsg.isNotEmpty ? cleanMsg : '暂不支持直接发送压缩包或磁盘镜像附件，请选择具体的文档或图片文件。',
      'picker_busy' =>
        cleanMsg.isNotEmpty ? cleanMsg : '正在选择附件，请先完成当前操作。',
      'directory_disallowed' =>
        cleanMsg.isNotEmpty ? cleanMsg : '暂不支持直接选择文件夹，请选择具体文件。',
      'empty_file' =>
        cleanMsg.isNotEmpty ? cleanMsg : '所选文件内容为空，无法添加为附件。',
      'picker_failed' =>
        cleanMsg.isNotEmpty ? cleanMsg : '读取所选媒体或文档失败，请重试。',
      _ =>
        cleanMsg.isNotEmpty ? cleanMsg : '读取所选媒体或文档失败，请重试。',
    };
  }
}
