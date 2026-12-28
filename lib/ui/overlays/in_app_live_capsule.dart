/// 应用内顶部实时进度降级胶囊组件（纯 `widgets.dart`）。
///
/// 依据 `design/0083`、`design/0018` 与 `spec/0019`：
/// - 当系统级灵动岛（iOS）、鸿蒙实况窗（HarmonyOS `@kit.LiveViewKit`）或 Android Live Updates
///   因权限、权益或系统版本不可用时，由本组件无感承接顶部实时任务/待审批提醒与展开直达体验；
/// - 对齐桌面端灵动岛常驻暗底美学，内部固定采样当前配色的暗底基准令牌
///   （`VerdorThemeTokens.of(palette: tokens.palette, brightness: Brightness.dark)`），
///   彻底清退旧墨绿硬编码并杜绝浅色主题下黑底浓墨字碰撞。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 应用内顶部实况降级胶囊。
///
/// 当 iOS ActivityKit、Android Live Updates 或 HarmonyOS LiveViewKit 不可用时，
/// 挂载于根路由安全区顶栏展示实时进度或待审批告警；内部维护折叠/展开切换状态，
/// 并固定采样当前 [VerdorThemeTokens.palette] 的暗底令牌以保证三端高对比可读性。
class InAppLiveCapsule extends StatefulWidget {
  /// 构造应用内实况胶囊。
  const InAppLiveCapsule({
    super.key,
    required this.tokens,
    required this.title,
    required this.detail,
    required this.badgeLabel,
    required this.isWarning,
    required this.onJump,
  });

  /// 当前宿主生效主题令牌（用于读取当前 [VerdorThemeTokens.palette] 及外部阴影）。
  final PaperInkTokens tokens;

  /// 主标题（如「MacBook Pro · 幽篁后端」）。
  final String title;

  /// 展开态脱敏摘要文案。
  final String detail;

  /// 胶囊短徽标（如「1 项待确认」「运行中」）。
  final String badgeLabel;

  /// 是否为待确认告警态（`true` 消费 `amber`，`false` 消费 `emphasis`）。
  final bool isWarning;

  /// 点击「直达处理」回调。
  final VoidCallback onJump;

  @override
  State<InAppLiveCapsule> createState() => _InAppLiveCapsuleState();
}

// ==============================
// 私有展开/收起状态与渲染实现
// ==============================

class _InAppLiveCapsuleState extends State<InAppLiveCapsule> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final dark = VerdorThemeTokens.of(
      palette: widget.tokens.palette,
      brightness: Brightness.dark,
    );
    final dotColor = widget.isWarning ? dark.amber : dark.emphasis;
    final badgeBg = widget.isWarning ? dark.amberSoft : dark.emphasisSoft;

    if (!_expanded) {
      return Center(
        child: GestureDetector(
          key: const ValueKey<String>('in_app_live_capsule_collapsed'),
          onTap: () => setState(() => _expanded = true),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: dark.card,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
              border: Border.all(color: dark.border),
              boxShadow: dark.composerShadow,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const VerdorBrandBadge(kind: 'verdor', size: 15),
                const SizedBox(width: 6),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  widget.badgeLabel,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: dark.foreground,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        key: const ValueKey<String>('in_app_live_capsule_expanded'),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: dark.popover,
          borderRadius: BorderRadius.circular(MobileRadii.float),
          border: Border.all(color: dark.border),
          boxShadow: dark.floatShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                const VerdorBrandBadge(kind: 'verdor', size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: dark.foreground,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(MobileRadii.micro),
                  ),
                  child: Text(
                    widget.badgeLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: dotColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.detail,
              style: TextStyle(
                fontSize: 12,
                color: dark.mutedForeground,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                GestureDetector(
                  onTap: () => setState(() => _expanded = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: dark.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      '收起',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: dark.foreground,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    setState(() => _expanded = false);
                    widget.onJump();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: dark.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      '直达处理',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: dark.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
