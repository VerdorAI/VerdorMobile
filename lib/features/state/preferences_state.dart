/// 移动端本地偏好持久化状态切片（三档明暗、双套配色、两档动效、原生安全开关与复合已审阅键）。
///
/// 依据 `design/0083`、`design/0018` 与 `spec/0020`：将纯 UI/客户端本地偏好与 `workspace_state.dart`
/// 解耦，独立持久化于安全存储（`verdor.mobile.ui_prefs.v2` 向前兼容扩展）并支持即时响应切换。
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';

/// 移动端本地偏好不可变快照。
class MobilePreferencesState {
  /// 构造默认偏好快照。
  const MobilePreferencesState({
    this.themePreference = ThemePreference.system,
    this.colorPalette = ColorPalette.qinqi,
    this.motionPreference = MotionPreference.standard,
    this.biometricRequiredForHighRisk = true,
    this.liveCapsuleEnabled = true,
    this.privacyLockScreenEnabled = true,
    this.reviewedFileKeys = const <String>{},
  });

  /// 三档明暗外观偏好（浅色 / 深色 / 跟随系统）。
  final ThemePreference themePreference;

  /// 双套配色方案偏好（默认 `qinqi` 琴漆朱批 / `moon` 月下竹影）。
  final ColorPalette colorPalette;

  /// 两档动效偏好（标准灵动 / 精简克制）。
  final MotionPreference motionPreference;

  /// 高危审批是否强制唤起系统生物识别验证。
  final bool biometricRequiredForHighRisk;

  /// 是否启用灵动岛 / 鸿蒙实况窗 / 实时进度胶囊。
  final bool liveCapsuleEnabled;

  /// 是否启用锁屏通知脱敏保护。
  final bool privacyLockScreenEnabled;

  /// 已标记审阅的复合文件键集合（`(daemonId|workspaceRoot|relativePath|diffHash)`）。
  final Set<String> reviewedFileKeys;

  /// 检查指定 [key] 是否处于已审阅态。
  bool isFileReviewed(ReviewedFileKey key) =>
      reviewedFileKeys.contains(key.toStorageKey());

  /// 生成局部更新副本。
  MobilePreferencesState copyWith({
    ThemePreference? themePreference,
    ColorPalette? colorPalette,
    MotionPreference? motionPreference,
    bool? biometricRequiredForHighRisk,
    bool? liveCapsuleEnabled,
    bool? privacyLockScreenEnabled,
    Set<String>? reviewedFileKeys,
  }) {
    return MobilePreferencesState(
      themePreference: themePreference ?? this.themePreference,
      colorPalette: colorPalette ?? this.colorPalette,
      motionPreference: motionPreference ?? this.motionPreference,
      biometricRequiredForHighRisk:
          biometricRequiredForHighRisk ?? this.biometricRequiredForHighRisk,
      liveCapsuleEnabled: liveCapsuleEnabled ?? this.liveCapsuleEnabled,
      privacyLockScreenEnabled:
          privacyLockScreenEnabled ?? this.privacyLockScreenEnabled,
      reviewedFileKeys: reviewedFileKeys ?? this.reviewedFileKeys,
    );
  }
}

/// 移动端本地偏好状态控制器。
class MobilePreferencesNotifier extends Notifier<MobilePreferencesState> {
  static const String _storageKey = 'verdor.mobile.ui_prefs.v2';

  @override
  MobilePreferencesState build() {
    unawaited(_hydrate());
    return const MobilePreferencesState();
  }

  // ==============================
  // 公开偏好变更控制方法
  // ==============================

  /// 切换三档明暗外观偏好并落盘。
  Future<void> setThemePreference(ThemePreference pref) async {
    state = state.copyWith(themePreference: pref);
    await _persist();
  }

  /// 切换双套配色方案偏好（琴漆朱批 / 月下竹影）并落盘。
  Future<void> setColorPalette(ColorPalette palette) async {
    state = state.copyWith(colorPalette: palette);
    await _persist();
  }

  /// 快捷在当前配色的浅色与深色之间一键翻转（不改变当前 [ColorPalette]）。
  Future<void> toggleLightDark(bool currentlyDark) async {
    await setThemePreference(
      currentlyDark ? ThemePreference.light : ThemePreference.dark,
    );
  }

  /// 切换动效档位并落盘。
  Future<void> setMotionPreference(MotionPreference pref) async {
    state = state.copyWith(motionPreference: pref);
    await _persist();
  }

  /// 切换高危审批生物识别开关并落盘。
  Future<void> setBiometricRequired(bool enabled) async {
    state = state.copyWith(biometricRequiredForHighRisk: enabled);
    await _persist();
  }

  /// 切换系统实况胶囊开关并落盘。
  Future<void> setLiveCapsuleEnabled(bool enabled) async {
    state = state.copyWith(liveCapsuleEnabled: enabled);
    await _persist();
  }

  /// 切换锁屏脱敏保护开关并落盘。
  Future<void> setPrivacyLockScreenEnabled(bool enabled) async {
    state = state.copyWith(privacyLockScreenEnabled: enabled);
    await _persist();
  }

  /// 切换单个变更文件的「已审阅」复合键状态并落盘。
  Future<void> toggleFileReviewed(ReviewedFileKey key) async {
    final k = key.toStorageKey();
    final next = Set<String>.from(state.reviewedFileKeys);
    if (!next.remove(k)) {
      next.add(k);
    }
    state = state.copyWith(reviewedFileKeys: Set<String>.unmodifiable(next));
    await _persist();
  }

  // ==============================
  // 私有持久化辅助逻辑
  // ==============================

  Future<void> _hydrate() async {
    try {
      final storage = ref.read(mobileRuntimeServicesProvider).storage;
      final raw = await storage.read(_storageKey);
      if (raw == null || raw.isEmpty || !ref.mounted) {
        return;
      }
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final themeName = map['themePreference'] as String? ?? 'system';
      final paletteName = map['colorPalette'] as String? ?? 'qinqi';
      final motionName = map['motionPreference'] as String? ?? 'standard';
      final reviewed = ((map['reviewedFileKeys'] as List<dynamic>?) ?? const [])
          .whereType<String>()
          .toSet();
      state = MobilePreferencesState(
        themePreference: ThemePreference.values.firstWhere(
          (v) => v.name == themeName,
          orElse: () => ThemePreference.system,
        ),
        colorPalette: ColorPalette.values.firstWhere(
          (v) => v.name == paletteName,
          orElse: () => ColorPalette.qinqi,
        ),
        motionPreference: MotionPreference.values.firstWhere(
          (v) => v.name == motionName,
          orElse: () => MotionPreference.standard,
        ),
        biometricRequiredForHighRisk:
            map['biometricRequiredForHighRisk'] as bool? ?? true,
        liveCapsuleEnabled: map['liveCapsuleEnabled'] as bool? ?? true,
        privacyLockScreenEnabled:
            map['privacyLockScreenEnabled'] as bool? ?? true,
        reviewedFileKeys: Set<String>.unmodifiable(reviewed),
      );
    } catch (_) {}
  }

  Future<void> _persist() async {
    try {
      final storage = ref.read(mobileRuntimeServicesProvider).storage;
      await storage.write(
        _storageKey,
        jsonEncode(<String, dynamic>{
          'themePreference': state.themePreference.name,
          'colorPalette': state.colorPalette.name,
          'motionPreference': state.motionPreference.name,
          'biometricRequiredForHighRisk': state.biometricRequiredForHighRisk,
          'liveCapsuleEnabled': state.liveCapsuleEnabled,
          'privacyLockScreenEnabled': state.privacyLockScreenEnabled,
          'reviewedFileKeys': state.reviewedFileKeys.take(200).toList(),
        }),
      );
    } catch (_) {}
  }
}

/// 全局本地偏好状态 Provider。
final mobilePreferencesProvider =
    NotifierProvider<MobilePreferencesNotifier, MobilePreferencesState>(
      MobilePreferencesNotifier.new,
    );
