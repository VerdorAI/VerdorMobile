/// 原生半模态工作区 Sheet（四段原生切换：变更 / 文件 / 实况 / 终端）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/unified_diff_renderer.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 半模态工作区检视器内容组件。
class WorkspaceSheet extends ConsumerStatefulWidget {
  /// 构造工作区 Sheet。
  const WorkspaceSheet({super.key, required this.tokens});

  /// 当前主题令牌。
  final NativeTokens tokens;

  @override
  ConsumerState<WorkspaceSheet> createState() => _WorkspaceSheetState();
}

class _WorkspaceSheetState extends ConsumerState<WorkspaceSheet> {
  int _tabIndex = 0;

  static const List<String> _tabs = <String>['变更', '文件', '实况', '终端'];

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final height = MediaQuery.sizeOf(context).height * 0.84;

    return SizedBox(
      height: height,
      child: Column(
        children: <Widget>[
          const SizedBox(height: 10),
          Container(
            width: 38,
            height: 4.5,
            decoration: BoxDecoration(
              color: t.surfaceStrong,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '工作区',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: t.textPrimary,
                      ),
                    ),
                    Text(
                      '幽篁后端 · 分支 main',
                      style: TextStyle(fontSize: 12, color: t.textSecondary),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.surface,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '×',
                      style: TextStyle(fontSize: 18, color: t.textSecondary),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: List<Widget>.generate(_tabs.length, (idx) {
                  final active = idx == _tabIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tabIndex = idx),
                      child: Container(
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active ? t.canvas : const Color(0x00000000),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          _tabs[idx],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight:
                                active ? FontWeight.w600 : FontWeight.w500,
                            color: active ? t.textPrimary : t.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: <Widget>[
                if (_tabIndex == 0)
                  UnifiedDiffRenderer(tokens: t, files: state.changedFiles),
                if (_tabIndex == 1)
                  ...state.changedFiles.map(
                    (f) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: t.surface,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              f.relativePath,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontFamily: 'monospace',
                                color: t.textPrimary,
                              ),
                            ),
                          ),
                          Text(
                            '+${f.additions} -${f.deletions}',
                            style: TextStyle(
                              fontSize: 12,
                              color: t.accentText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_tabIndex == 2)
                  ...state.liveCards.map(
                    (card) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SduiCardRenderer(tokens: t, card: card),
                    ),
                  ),
                if (_tabIndex == 3)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111319),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      r'$ go test -race ./internal/payment/...'
                      '\n--- PASS: TestCallbackIdempotency (0.04s)'
                      '\n--- PASS: TestCallbackConcurrentIdempotency (0.19s)'
                      '\nPASS',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.65,
                        fontFamily: 'monospace',
                        color: Color(0xFF6CC49B),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
