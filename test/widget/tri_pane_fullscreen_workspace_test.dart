/// 三栏手势壳层右翼 100% 全屏铺满工作区与折叠屏多栏 Widget 测试（`spec/0003` <= 400 行）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/features/inspector/fullscreen_workspace_pane.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/tri_pane_gesture_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  testWidgets('右翼工作区 100% 全屏铺满视口、无左侧露边遮罩且 22dp 左缘热区与 < 返回可用', (
    tester,
  ) async {
    var position = TriPanePosition.right;
    final container = ProviderContainer(
      overrides: [
        mobileWorkspaceProvider.overrideWith(() => _WorkspaceSeedNotifier()),
      ],
    );
    addTearDown(container.dispose);

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    late StateSetter hostSetState;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(390, 844)),
            child: StatefulBuilder(
              builder: (context, setState) {
                hostSetState = setState;
                return TriPaneGestureShell(
                  tokens: PaperInkTokens.light,
                  position: position,
                  onPositionChanged: (next) => setState(() => position = next),
                  leftPane: const Center(child: Text('LEFT_SIDEBAR')),
                  centerPane: const Center(child: Text('CENTER_STAGE')),
                  rightPane: FullScreenWorkspacePane(
                    tokens: PaperInkTokens.light,
                    onBackToCenter: () =>
                        setState(() => position = TriPanePosition.center),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. 严格断言右翼工作区 100% 全屏铺满视口，零遮罩、零留边
    final rightFinder = find.byKey(
      const ValueKey<String>('tri_pane_right_fullscreen'),
    );
    expect(rightFinder, findsOneWidget);
    final rightRect = tester.getRect(rightFinder);
    expect(rightRect, equals(const Rect.fromLTWH(0, 0, 390, 844)));
    expect(
      find.byKey(const ValueKey<String>('tri_pane_left_scrim')),
      findsNothing,
    );

    // 2. 断言左缘 22dp 透明返回手势热区紧贴左边缘
    final hotspotRect = tester.getRect(
      find.byKey(const ValueKey<String>('tri_pane_right_edge_hotspot')),
    );
    expect(hotspotRect.left, 0.0);
    expect(hotspotRect.width, TriPaneLayoutMath.rightEdgeBackHotspotWidth);

    // 3. 验证单栏 Diff 标记已审阅复合键切换
    expect(find.text('待审阅'), findsOneWidget);
    await tester.tap(find.text('标记已审阅'));
    await tester.pumpAndSettle();
    expect(find.text('已审阅'), findsOneWidget);

    // 4. 点击左上 < 返回中屏舞台
    await tester.tap(find.byKey(const ValueKey<String>('workspace_back_button')));
    await tester.pumpAndSettle();
    expect(position, TriPanePosition.center);

    // 5. 切至左翼抽屉，验证 326dp 宽度与点击柔暗遮罩收起
    hostSetState(() => position = TriPanePosition.left);
    await tester.pumpAndSettle();
    final drawerRect = tester.getRect(
      find.byKey(const ValueKey<String>('tri_pane_left_drawer')),
    );
    expect(drawerRect.width, closeTo(326.0, 1.0));
    expect(
      find.byKey(const ValueKey<String>('tri_pane_left_scrim')),
      findsOneWidget,
    );
    await tester.tapAt(const Offset(370, 420));
    await tester.pumpAndSettle();
    expect(position, TriPanePosition.center);
  });

  testWidgets('宽屏折叠屏（900dp）自动常驻左栏与中屏且无抽屉遮罩', (tester) async {
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: const MediaQueryData(size: Size(900, 700)),
          child: TriPaneGestureShell(
            tokens: PaperInkTokens.dark,
            position: TriPanePosition.center,
            onPositionChanged: (_) {},
            leftPane: const Center(child: Text('WIDE_LEFT')),
            centerPane: const Center(child: Text('WIDE_CENTER')),
            rightPane: const Center(child: Text('WIDE_RIGHT')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('WIDE_LEFT'), findsOneWidget);
    expect(find.text('WIDE_CENTER'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('tri_pane_left_scrim')),
      findsNothing,
    );
  });
}

class _WorkspaceSeedNotifier extends MobileWorkspaceNotifier {
  @override
  MobileWorkspaceState build() {
    return const MobileWorkspaceState(
      isBootstrapping: false,
      activeDeviceId: 'dev-mbp',
      activeWorkspaceRoot: '/repo/verdor',
      changedFiles: <DiffFileModel>[
        DiffFileModel(
          fileName: 'callback.go',
          relativePath: 'internal/payment/callback.go',
          additions: 2,
          deletions: 1,
          lines: <DiffLineModel>[
            DiffLineModel(
              lineNumber: 88,
              kind: DiffLineKind.removed,
              content: 'if seen { return nil }',
            ),
            DiffLineModel(
              lineNumber: 88,
              kind: DiffLineKind.added,
              content: 'unlock, ok, err := locker.Acquire(ctx)',
            ),
          ],
        ),
      ],
    );
  }
}
