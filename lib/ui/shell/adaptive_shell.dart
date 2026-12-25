/// 三端平台原生壳层辅助组件（`AdaptiveShellStyle` 与 `AdaptiveSwitch`）。
///
/// 依据 `design/0018` 与 `spec/0013`：
/// - 旧底部 3-Tab（`AdaptiveTabDock` / `MobileRootTab`）已按桌面同构重设计方案彻底退役，
///   全端统一进入两段式直觉拓扑与 [TriPaneGestureShell] 三栏手势空间；
/// - 本库仅保留平台壳层样式判定与自适应开关（iOS 使用 `CupertinoSwitch`，
///   HarmonyOS / Android 使用纯 `widgets.dart` 双配色胶囊开关），确保 `cupertino_ui`
///   隔离于 `lib/ui/shell/` 内不外泄至业务层。
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 三端平台原生壳层呈现策略。
enum AdaptiveShellStyle {
  /// HarmonyOS NEXT 宿主机壳层策略。
  harmonyNative,

  /// iOS / macOS Cupertino 壳层策略。
  cupertinoLiquid,

  /// Android 原生几何壳层策略（零 `material_ui` 依赖）。
  androidMaterial,
}

/// 根据当前运行平台推导默认壳层策略（严格区分 `ohos` / `iOS` / `android`）。
AdaptiveShellStyle resolveDefaultShellStyle() {
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS ||
    TargetPlatform.macOS => AdaptiveShellStyle.cupertinoLiquid,
    TargetPlatform.android => AdaptiveShellStyle.androidMaterial,
    _ => AdaptiveShellStyle.harmonyNative,
  };
}

/// 平台自适应原生开关（iOS 使用 `CupertinoSwitch`，HarmonyOS / Android 使用纸墨胶囊开关）。
class AdaptiveSwitch extends StatelessWidget {
  /// 构造平台自适应开关。
  const AdaptiveSwitch({
    super.key,
    required this.tokens,
    required this.style,
    required this.value,
    required this.onChanged,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 平台壳层策略。
  final AdaptiveShellStyle style;

  /// 当前开关状态。
  final bool value;

  /// 状态变更回调。
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    if (style == AdaptiveShellStyle.cupertinoLiquid) {
      return CupertinoSwitch(
        value: value,
        activeTrackColor: tokens.primary,
        onChanged: onChanged,
      );
    }
    return _CapsuleNativeToggle(
      tokens: tokens,
      value: value,
      onChanged: onChanged,
    );
  }
}

// ============================================================================
// 私有实现：纯 widgets.dart 双配色胶囊开关
// ============================================================================

class _CapsuleNativeToggle extends StatelessWidget {
  const _CapsuleNativeToggle({
    required this.tokens,
    required this.value,
    required this.onChanged,
  });

  final PaperInkTokens tokens;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        onChanged(!value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        width: 44,
        height: 26,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? t.primary : t.input,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: value ? t.primaryForeground : t.card,
              shape: BoxShape.circle,
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
