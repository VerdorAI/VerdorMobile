/// 纯 `widgets.dart` 原生工具微卡四态主题与审批门禁 Widget 测试（`design/0093`，`spec/0003` <= 400 行）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/ui/renderers/docked_rim_tray.dart';
import 'package:verdor_mobile/ui/renderers/native_tool_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  const fourThemes = <VerdorThemeTokens>[
    VerdorThemeTokens.qinqiLight,
    VerdorThemeTokens.qinqiDark,
    VerdorThemeTokens.moonLight,
    VerdorThemeTokens.moonDark,
  ];

  testWidgets('Artifact 微卡支持 PREPARING 禁点态、落盘可点态、恢复、删除与冲突态', (tester) async {
    var tappedCount = 0;

    // 1. PREPARING 空 artifactId -> 显示准备提示且点击不触发回调
    final preparingItem = NativeToolCardItem(
      seq: 10,
      card: const ArtifactNativeToolCard(
        toolCallId: 'tc_prep',
        executionId: 'nt_prep',
        actionKey: 'create',
        phase: NativeToolPhase.preparing,
        action: NativeToolArtifactAction.create,
        title: '系统架构方案',
        typeName: 'document',
      ),
    );
    await tester.pumpWidget(
      _wrapHost(
        NativeToolCardRenderer(
          tokens: VerdorThemeTokens.qinqiLight,
          item: preparingItem,
          onTapArtifact: (_) => tappedCount++,
        ),
      ),
    );
    expect(find.text('正在创建产物'), findsOneWidget);
    expect(find.text('准备中'), findsOneWidget);
    expect(find.text('系统架构方案'), findsOneWidget);
    expect(find.text('正在生成产物内容，完成后即可查看'), findsOneWidget);
    await tester.tap(find.text('系统架构方案'));
    await tester.pump();
    expect(tappedCount, 0);

    // 2. 落盘完成 + 冲突提示 -> 显示版本号、冲突提示条并解锁点击
    final conflictItem = NativeToolCardItem(
      seq: 11,
      card: const ArtifactNativeToolCard(
        toolCallId: 'tc_ready',
        executionId: 'nt_ready',
        actionKey: 'update',
        phase: NativeToolPhase.succeeded,
        action: NativeToolArtifactAction.update,
        artifactId: 'art_42',
        title: '系统架构方案',
        typeName: 'document',
        version: 2,
        changedPathsCount: 3,
        conflict: true,
        latestVersion: 4,
      ),
    );
    await tester.pumpWidget(
      _wrapHost(
        NativeToolCardRenderer(
          tokens: VerdorThemeTokens.qinqiDark,
          item: conflictItem,
          onTapArtifact: (_) => tappedCount++,
        ),
      ),
    );
    expect(find.text('已更新产物'), findsOneWidget);
    expect(find.textContaining('v2'), findsOneWidget);
    expect(find.textContaining('变更 3 个文件'), findsOneWidget);
    expect(
      find.byKey(
        const ValueKey<String>('artifact_conflict_banner_native-tool-tc_ready'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('最新版本号'), findsNothing);
    expect(find.textContaining('v4'), findsOneWidget);
    await tester.tap(find.text('系统架构方案'));
    await tester.pump();
    expect(tappedCount, 1);

    // 3. 恢复与删除态呈现
    final restoreItem = NativeToolCardItem(
      seq: 12,
      card: const ArtifactNativeToolCard(
        toolCallId: 'tc_restore',
        executionId: 'nt_restore',
        actionKey: 'restore',
        phase: NativeToolPhase.succeeded,
        action: NativeToolArtifactAction.restore,
        artifactId: 'art_42',
        title: '系统架构方案',
        version: 5,
        restoredFromVersion: 2,
      ),
    );
    await tester.pumpWidget(
      _wrapHost(
        NativeToolCardRenderer(
          tokens: VerdorThemeTokens.moonLight,
          item: restoreItem,
        ),
      ),
    );
    expect(find.text('已从 v2 恢复至 v5'), findsOneWidget);

    final deletedItem = NativeToolCardItem(
      seq: 13,
      card: const ArtifactNativeToolCard(
        toolCallId: 'tc_del',
        executionId: 'nt_del',
        actionKey: 'delete',
        phase: NativeToolPhase.succeeded,
        action: NativeToolArtifactAction.delete,
        artifactId: 'art_42',
        title: '过期草稿',
        deleted: true,
      ),
    );
    await tester.pumpWidget(
      _wrapHost(
        NativeToolCardRenderer(
          tokens: VerdorThemeTokens.moonDark,
          item: deletedItem,
          onTapArtifact: (_) => tappedCount++,
        ),
      ),
    );
    expect(find.text('已删除产物'), findsOneWidget);
    final deletedText = tester.widget<Text>(find.text('过期草稿'));
    expect(deletedText.style?.decoration, TextDecoration.lineThrough);
    await tester.tap(find.text('过期草稿'));
    await tester.pump();
    expect(tappedCount, 1);
  });

  testWidgets('Browser temporary_release 在双配色四态下均严格消费语义令牌展示琥珀协助提示条', (
    tester,
  ) async {
    final item = NativeToolCardItem(
      seq: 20,
      card: const BrowserNativeToolCard(
        toolCallId: 'tc_human',
        executionId: 'nt_human',
        actionKey: 'temporary_release',
        phase: NativeToolPhase.waitingHuman,
        action: NativeToolBrowserAction.temporaryRelease,
        displayHost: 'sso.verdor.dev',
        pageTitle: '企业统一身份认证',
        releaseReason: '请在电脑端完成二次安全验证',
      ),
    );

    for (final tokens in fourThemes) {
      var tapped = false;
      await tester.pumpWidget(
        _wrapHost(
          NativeToolCardRenderer(
            tokens: tokens,
            item: item,
            onTapBrowser: (_) => tapped = true,
          ),
        ),
      );

      expect(find.text('等待人工协助操作浏览器'), findsOneWidget);
      expect(find.text('待协助'), findsOneWidget);
      expect(find.text('sso.verdor.dev'), findsOneWidget);
      expect(find.text('请在电脑端完成二次安全验证'), findsOneWidget);

      final shell = tester.widget<Container>(
        find.byKey(
          const ValueKey<String>('native_tool_card_native-tool-tc_human'),
        ),
      );
      final shellDeco = shell.decoration! as BoxDecoration;
      expect(shellDeco.color, tokens.card);
      expect((shellDeco.border! as Border).top.color, tokens.amberBorder);

      final banner = tester.widget<Container>(
        find.byKey(
          const ValueKey<String>('browser_waiting_human_native-tool-tc_human'),
        ),
      );
      final bannerDeco = banner.decoration! as BoxDecoration;
      expect(bannerDeco.color, tokens.amberSoft);
      expect((bannerDeco.border! as Border).top.color, tokens.amberBorder);

      await tester.tap(find.text('企业统一身份认证'));
      await tester.pump();
      expect(tapped, isTrue);
    }
  });

  testWidgets('Computer C5 脱敏微卡、截屏浏览器微卡与子会话微卡在四态主题下正确渲染', (tester) async {
    final computerItem = NativeToolCardItem(
      seq: 30,
      card: const ComputerNativeToolCard(
        toolCallId: 'tc_c5',
        executionId: 'nt_c5',
        actionKey: 'act',
        phase: NativeToolPhase.waitingApproval,
        action: NativeToolComputerAction.act,
        actCategory: 'click',
        appDisplayName: 'Xcode',
        redacted: true,
      ),
    );

    for (final tokens in fourThemes) {
      await tester.pumpWidget(
        _wrapHost(NativeToolCardRenderer(tokens: tokens, item: computerItem)),
      );
      expect(find.text('执行桌面界面操作'), findsOneWidget);
      expect(find.text('已脱敏'), findsOneWidget);
      expect(find.text('应用「Xcode」 · 点击操作'), findsOneWidget);
      expect(find.text('屏幕文本、坐标与输入内容已按隐私规范隐藏'), findsOneWidget);

      final c5Badge = tester.widget<Container>(
        find.byKey(
          const ValueKey<String>('computer_c5_badge_native-tool-tc_c5'),
        ),
      );
      expect((c5Badge.decoration! as BoxDecoration).color, tokens.lapisSoft);
    }

    // Browser screenshot + previewOnly 与 Subsession 微卡
    String? jumpedSubsessionId;
    await tester.pumpWidget(
      _wrapHost(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            NativeToolCardRenderer(
              tokens: VerdorThemeTokens.moonDark,
              item: NativeToolCardItem(
                seq: 31,
                card: const BrowserNativeToolCard(
                  toolCallId: 'tc_shot',
                  executionId: 'nt_shot',
                  actionKey: 'screenshot',
                  phase: NativeToolPhase.succeeded,
                  action: NativeToolBrowserAction.screenshot,
                  displayHost: 'verdor.dev',
                  hasScreenshot: true,
                  previewOnly: true,
                ),
              ),
            ),
            NativeToolCardRenderer(
              tokens: VerdorThemeTokens.moonDark,
              item: NativeToolCardItem(
                seq: 32,
                card: const SubsessionNativeToolCard(
                  toolCallId: 'tc_sub',
                  executionId: 'nt_sub',
                  actionKey: 'spawn',
                  phase: NativeToolPhase.running,
                  action: 'spawn',
                  targetSessionId: 'sess-child-7',
                  title: '核验单元测试',
                  isolatedWorktree: true,
                ),
              ),
              onTapSubsession: (c) => jumpedSubsessionId = c.targetSessionId,
            ),
          ],
        ),
      ),
    );
    expect(find.text('截取页面画面'), findsOneWidget);
    expect(find.text('已截屏'), findsOneWidget);
    expect(find.text('仅预览'), findsOneWidget);
    expect(find.text('独立工作目录'), findsOneWidget);
    await tester.tap(find.text('核验单元测试'));
    await tester.pump();
    expect(jumpedSubsessionId, 'sess-child-7');
  });

  testWidgets('running 状态胶囊在双配色四态下严格消费 emphasisSoft/emphasis（design/0083 §2）', (
    tester,
  ) async {
    final runningItem = NativeToolCardItem(
      seq: 35,
      card: const SubsessionNativeToolCard(
        toolCallId: 'tc_run_pill',
        executionId: 'nt_run_pill',
        actionKey: 'spawn',
        phase: NativeToolPhase.running,
        action: 'spawn',
        targetSessionId: 'sess-run-1',
        title: '执行集成核验',
      ),
    );

    for (final tokens in fourThemes) {
      await tester.pumpWidget(
        _wrapHost(NativeToolCardRenderer(tokens: tokens, item: runningItem)),
      );

      final pillTextFinder = find.text('执行中');
      expect(pillTextFinder, findsOneWidget);
      final pillText = tester.widget<Text>(pillTextFinder);
      expect(pillText.style?.color, tokens.emphasis);

      final pillContainer = tester.widget<Container>(
        find
            .ancestor(of: pillTextFinder, matching: find.byType(Container))
            .first,
      );
      expect(
        (pillContainer.decoration! as BoxDecoration).color,
        tokens.emphasisSoft,
      );
    }
  });

  testWidgets('DockedRimTray 对高危域审批隐藏「始终允许」按钮', (tester) async {
    const strictApproval = PendingApproval(
      approvalId: 'ap-c5',
      sessionId: 'sess-1',
      deviceName: 'MacBook Pro',
      projectName: '幽篁',
      title: '确认允许控制电脑应用窗口',
      commandPreview: '在应用「Terminal」执行点击操作（已脱敏）',
      requiresBiometric: true,
      disallowAllowAlways: true,
      nativeDomain: NativeToolDomainKind.computer,
    );

    await tester.pumpWidget(
      _wrapHost(
        const DockedRimTray(
          tokens: VerdorThemeTokens.qinqiLight,
          pendingApproval: strictApproval,
        ),
      ),
    );
    expect(find.text('验证并允许'), findsOneWidget);
    expect(find.text('拒绝'), findsOneWidget);
    expect(find.text('始终允许'), findsNothing);
  });
}

// ==============================
// 私有轻量渲染宿主辅助函数
// ==============================

Widget _wrapHost(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: const MediaQueryData(size: Size(390, 844)),
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(width: 358, child: child),
      ),
    ),
  );
}
