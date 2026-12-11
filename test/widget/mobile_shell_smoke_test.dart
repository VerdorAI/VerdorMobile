/// 移动端原生壳层与核心交互渲染器 Widget 冒烟测试。
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';

void main() {
  testWidgets('iOS 液态壳：3-Tab 切换、待办一键审批与推入二级沉浸对话隐藏底栏', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: VerdorMobileApp(
          shellStyleOverride: AdaptiveShellStyle.cupertinoLiquid,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 首页「会话」显示置顶待审批条与 3-Tab
    expect(find.text('幽篁'), findsOneWidget);
    expect(find.text('待你确认 · 2 项审批'), findsOneWidget);

    // 点击置顶条跳入「待办」Tab 并批准首条审批
    await tester.tap(find.text('待你确认 · 2 项审批'));
    await tester.pumpAndSettle();
    expect(find.text('运行支付模块单元测试'), findsOneWidget);

    await tester.tap(find.text('允许'));
    await tester.pumpAndSettle();
    expect(find.text('已允许 · 正在继续执行'), findsOneWidget);

    // 切回「会话」并点进二级沉浸对话页，确认底栏隐藏
    await tester.tap(find.text('会话'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('重构支付回调与重试策略'));
    await tester.pumpAndSettle();

    expect(find.text('已查阅 3 个文件'), findsOneWidget);
    expect(find.text('设备'), findsNothing);
  });

  testWidgets('Android MD3 原生壳：渲染 NavigationBar 并可切至设备页', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: VerdorMobileApp(
          shellStyleOverride: AdaptiveShellStyle.material3,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('设备'));
    await tester.pumpAndSettle();
    expect(find.text('高危审批需面容 / 指纹确认'), findsOneWidget);
  });
}
