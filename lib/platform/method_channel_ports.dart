/// 三端原生「三件套」MethodChannel 实现与能力降级封装。
///
/// 依据 `design/0018` 与 `spec/0013`：通过三条固定通道
/// (`dev.verdor.mobile/secure_storage`、`biometric`、`push`)
/// 对接 iOS Swift / Android Kotlin / HarmonyOS ArkTS 原生桥接；
/// 在无原生宿主的测试或桌面预览环境下自动平滑降级，零崩溃。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';

/// 移动端统一原生桥接通道名常量。
abstract final class VerdorPlatformChannels {
  /// 安全存储通道名（Keychain / Android Keystore / HUKS）。
  static const String secureStorage = 'dev.verdor.mobile/secure_storage';

  /// 生物识别通道名（LAContext / BiometricPrompt / UserAuth Kit）。
  static const String biometric = 'dev.verdor.mobile/biometric';

  /// 离线推送唤醒通道名（APNs / FCM / HarmonyOS Push Kit）。
  static const String push = 'dev.verdor.mobile/push';

  /// 外部浏览器拉起与深度链接回调通道名。
  static const String system = 'dev.verdor.mobile/system';
}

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
      await _channel.invokeMethod<void>('delete', <String, String>{
        'key': key,
      });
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
      return await _channel.invokeMethod<bool>(
            'authenticate',
            <String, String>{'reason': reason},
          ) ??
          false;
    } on MissingPluginException {
      return _fallback.authenticate(reason: reason);
    }
  }
}

/// 基于 [MethodChannel] 的离线推送唤醒端口（二期 `PushGateway` 预留）。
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
class MethodChannelSystemLinkPort implements SystemLinkPort {
  /// 构造系统链接端口，可选注入测试回调覆写 [onOpenUrl]。
  MethodChannelSystemLinkPort({
    this.onOpenUrl,
  }) {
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
      return await _channel.invokeMethod<bool>(
            'openUrl',
            <String, String>{'url': url},
          ) ??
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

  /// 关闭深度链接广播流。
  Future<void> dispose() => _deepLinkController.close();
}
