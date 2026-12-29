/// 多模态附件采集配额拦截、全屏原图按需加载、`@`/`/` 候选浮层与双车道队列 Widget 测试。
///
/// 依据 `design/0083`、`design/0096`、`plan/0101`、`spec/0003` 与 `spec/0007`（单文件 <= 400 行，零 `.skip`）：
/// - 通过 [ProviderScope] 注入 [StubMediaPickerPort] 验证合法 PNG 缩略图栈、压缩包/超限文档中文拦截及四态渲染；
/// - 验证 [MediaLightboxViewer] 针对无 `inlineBytes` 的历史图片条目按需触发 `loadHighResBytes(localPath)` 完成渲染；
/// - 验证 [MentionSlashPopoverRenderer] `@` 文件候选点击回调及 `/` 不可用指令展示 `unavailableReason` 且零误触发；
/// - 验证运行态投递意图快切、[DeliveryQueueBarRenderer] 无 ID 引擎内生项零操作按钮门禁，以及经 Loopback gRPC 撤回队列项后文本与 `restored_attachments` 无损回填草稿栈。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/features/chat/chat_composer_bar.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/renderers/delivery_queue_bar_renderer.dart';
import 'package:verdor_mobile/ui/renderers/media_lightbox_viewer.dart';
import 'package:verdor_mobile/ui/renderers/mention_slash_popover_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

import 'test_hub_daemon_harness.dart';

void main() {
  setUpAll(() => HttpOverrides.global = null);

  testWidgets('多模态配额友好拦截、运行态意图切换、Loopback 队列撤回无损回填与 Lightbox 按需原图加载', (
    tester,
  ) async {
    _configureViewport(tester);
    await tester.runAsync(() async {
      final loopbackSvc = _LoopbackQueueSessionService();
      final server = grpc.Server.create(services: <grpc.Service>[loopbackSvc]);
      await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
      final channel = grpc.ClientChannel(
        '127.0.0.1',
        port: server.port!,
        options: const grpc.ChannelOptions(
          credentials: grpc.ChannelCredentials.insecure(),
        ),
      );

      var pickBatch = <PickedMediaPayload>[
        _payload('wireframe.png', 'image/png', _kValid1x1Png),
        _payload(
          'archive.zip',
          'application/zip',
          Uint8List.fromList(<int>[1, 2]),
        ),
      ];

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              mediaPickerPortProvider.overrideWithValue(
                StubMediaPickerPort(onPick: (_, _, _) async => pickBatch),
              ),
              sessionRepositoryFactoryProvider.overrideWithValue(
                (_) => GrpcSessionRepository(channel),
              ),
              mobileWorkspaceProvider.overrideWith(
                () => _SeededWorkspaceNotifier(_kDualLaneQueue),
              ),
            ],
            child: _wrapHost(
              VerdorThemeTokens.qinqiDark,
              ChatComposerBar(
                tokens: VerdorThemeTokens.qinqiDark,
                sessionId: 'sess-w1',
                onOpenWorkspace: () {},
                onOpenRollback: () {},
              ),
            ),
          ),
        );
        await tester.pump();

        final container = ProviderScope.containerOf(
          tester.element(find.byType(ChatComposerBar)),
        );
        final notifier = container.read(sessionDeliveryProvider.notifier);
        SessionDeliveryState readDelivery() =>
            container.read(sessionDeliveryProvider);

        // 1. 多模态采集：合法 PNG 进入缩略图栈，.zip 与 >4MiB 文档触发自然中文拦截且不崩
        await notifier.pickAttachments(MobileMediaSource.document);
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(readDelivery().attachments, hasLength(1));
        expect(find.byType(ComposerAttachmentStrip), findsOneWidget);
        expect(
          find.textContaining('暂不支持直接发送压缩包或安装包文件（archive.zip）'),
          findsOneWidget,
        );

        final bigPdf = Uint8List(
          AttachmentQuotaValidator.maxInlineFileBytes + 1,
        );
        pickBatch = <PickedMediaPayload>[
          _payload('oversized.pdf', 'application/pdf', bigPdf),
        ];
        await notifier.pickAttachments(MobileMediaSource.document);
        await tester.pump();
        expect(readDelivery().attachments, hasLength(1));
        expect(find.textContaining('超过 4 MB 上限'), findsOneWidget);

        // 2. 运行态投递意图快切与 Loopback gRPC 撤回队列草稿无损回填
        notifier.clearDraftExtras();
        await tester.pump();
        expect(readDelivery().attachments, isEmpty);

        for (final (key, expected) in const <(String, MobileDeliveryIntent)>[
          ('chat_intent_insert', MobileDeliveryIntent.insert),
          ('chat_intent_send_now', MobileDeliveryIntent.sendNow),
          ('chat_intent_enqueue', MobileDeliveryIntent.enqueue),
        ]) {
          await tester.tap(_byKey(key));
          await tester.pump();
          expect(readDelivery().runningIntent, expected);
        }

        await tester.tap(_byKey('queue_withdraw_dlv-host-9'));
        await waitUntilFound(tester, find.byType(ComposerAttachmentStrip));
        expect(loopbackSvc.lastWithdrawId, 'dlv-host-9');
        expect(loopbackSvc.lastExpectedQueueRevision, 9);

        final restored = readDelivery().attachments;
        expect(restored.single.name, 'restored-spec.png');
        expect(restored.single.bytes, _kValid1x1Png);
        final editor = tester.widget<EditableText>(find.byType(EditableText));
        expect(editor.controller.text, '撤回后继续补充架构图细节');
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await channel.shutdown();
        await server.shutdown();
      }
    });

    // 3. 打开不含 inlineBytes 的历史图片条目：验证按需触发 loadHighResBytes(localPath) 渲染
    final requestedPaths = <String>[];
    final highResCompleter = Completer<Uint8List?>();
    var closed = false;
    const histEntry = LightboxMediaEntry(
      name: 'history-diagram.png',
      mimeType: 'image/png',
      localPath: '/var/verdor/cas/history-diagram.png',
    );
    await tester.pumpWidget(
      _wrapHost(
        VerdorThemeTokens.moonDark,
        SizedBox.expand(
          child: MediaLightboxViewer(
            tokens: VerdorThemeTokens.moonDark,
            entries: const <LightboxMediaEntry>[histEntry],
            loadHighResBytes: (path) {
              requestedPaths.add(path);
              return highResCompleter.future;
            },
            onClose: () => closed = true,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(requestedPaths, <String>['/var/verdor/cas/history-diagram.png']);
    expect(find.text('正在加载高清原图…'), findsOneWidget);

    highResCompleter.complete(_kValid1x1Png);
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('正在加载高清原图…'), findsNothing);
    expect(_byKey('lightbox_img_0_hi'), findsOneWidget);
    await tester.tap(_byKey('media_lightbox_close'));
    await tester.pump();
    expect(closed, isTrue);
  });

  testWidgets('四态遍历：@文件引用、/不可用指令门禁与双车道队列边界保护', (tester) async {
    _configureViewport(tester);

    for (final tokens in _kFourTokens) {
      Future<void> pumpInTheme(Widget child) async {
        await tester.pumpWidget(_wrapHost(tokens, child));
        await tester.pump();
      }

      final pickedMentions = <ComposerFileMention>[];
      final pickedSlash = <SlashCommandCandidate>[];
      const mentionPath = 'lib/features/chat/chat_composer_bar.dart';

      await pumpInTheme(
        MentionSlashPopoverRenderer(
          tokens: tokens,
          triggerKind: ComposerTriggerKind.mention,
          mentions: const <ComposerFileMention>[
            ComposerFileMention(path: mentionPath, label: 'chat_composer'),
          ],
          onSelectMention: pickedMentions.add,
        ),
      );
      await tester.tap(_byKey('mention_candidate_$mentionPath'));
      expect(pickedMentions.single.path, mentionPath);

      await pumpInTheme(
        MentionSlashPopoverRenderer(
          tokens: tokens,
          triggerKind: ComposerTriggerKind.slash,
          slashCommands: const <SlashCommandCandidate>[
            SlashCommandCandidate(
              name: 'review',
              description: '审阅当前工作区改动',
              available: false,
              unavailableReason: '当前回合推理中暂不可用',
            ),
            SlashCommandCandidate(name: 'compact', description: '压缩上下文'),
          ],
          onSelectSlashCommand: pickedSlash.add,
        ),
      );
      expect(find.text('当前回合推理中暂不可用'), findsOneWidget);
      await tester.tap(_byKey('slash_candidate_review'));
      await tester.pump();
      expect(pickedSlash, isEmpty);
      await tester.tap(_byKey('slash_candidate_compact'));
      await tester.pump();
      expect(pickedSlash.single.cleanName, 'compact');

      var pausedToggled = 0;
      final inserted = <String>[];
      final promoted = <String>[];
      final withdrawn = <MobileQueuedDelivery>[];
      await pumpInTheme(
        DeliveryQueueBarRenderer(
          tokens: tokens,
          queue: _kDualLaneQueue,
          onTogglePause: () => pausedToggled++,
          onInsertNow: inserted.add,
          onPromote: promoted.add,
          onWithdraw: withdrawn.add,
        ),
      );
      expect(tester.takeException(), isNull);

      final engineTile = _byKey('queued_engine_item_steering_0');
      expect(_inDescendant(engineTile, '引擎处理中'), findsOneWidget);
      for (final label in const <String>['撤回修改', '移至队首', '立即插队']) {
        expect(_inDescendant(engineTile, label), findsNothing);
      }

      await tester.tap(_byKey('queue_insert_now_dlv-host-9'));
      await tester.tap(_byKey('queue_promote_dlv-host-9'));
      await tester.tap(_byKey('queue_withdraw_dlv-host-9'));
      await tester.tap(_byKey('delivery_queue_pause_resume'));
      await tester.pump();
      expect(inserted, <String>['dlv-host-9']);
      expect(promoted, <String>['dlv-host-9']);
      expect(withdrawn.single.deliveryId, 'dlv-host-9');
      expect(pausedToggled, 1);
    }
  });
}

// ==============================
// 私有 PNG 夹具、双车道队列快照与 Loopback gRPC 服务桩
// ==============================

final Uint8List _kValid1x1Png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

const DeliveryQueueSnapshot _kDualLaneQueue = DeliveryQueueSnapshot(
  queueRevision: 9,
  steering: <MobileQueuedDelivery>[
    MobileQueuedDelivery(prompt: '引擎内生边界纠偏指令', lane: 'steering'),
  ],
  followUp: <MobileQueuedDelivery>[
    MobileQueuedDelivery(
      deliveryId: 'dlv-host-9',
      prompt: '撤回后继续补充架构图细节',
      lane: 'followUp',
      localAttachmentCount: 1,
    ),
  ],
);

PickedMediaPayload _payload(String name, String mime, Uint8List bytes) =>
    PickedMediaPayload(fileName: name, mimeType: mime, bytes: bytes);

Finder _byKey(String key) => find.byKey(ValueKey<String>(key));

Finder _inDescendant(Finder of, String text) =>
    find.descendant(of: of, matching: find.text(text));

void _configureViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

const List<PaperInkTokens> _kFourTokens = <PaperInkTokens>[
  VerdorThemeTokens.qinqiLight,
  VerdorThemeTokens.qinqiDark,
  VerdorThemeTokens.moonLight,
  VerdorThemeTokens.moonDark,
];

Widget _wrapHost(PaperInkTokens tokens, Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: MediaQuery(
    data: const MediaQueryData(size: Size(390, 844)),
    child: VerdorThemeScope(tokens: tokens, child: child),
  ),
);

class _SeededWorkspaceNotifier extends MobileWorkspaceNotifier {
  _SeededWorkspaceNotifier(this._queue);
  final DeliveryQueueSnapshot _queue;

  @override
  MobileWorkspaceState build() => const MobileWorkspaceState(
    isBootstrapping: false,
    connectionStatus: DeviceConnectionStatus.connected,
    activeSessionId: 'sess-w1',
    activeWorkspaceRoot: '/repo/verdor',
    activeTurnRunning: true,
    activeSegmentId: 3,
  );

  @override
  HydratedSessionSnapshot? latestHydratedSnapshotFor(String sessionId) =>
      HydratedSessionSnapshot(
        latestSeq: 12,
        workspaceRoot: '/repo/verdor',
        timeline: const <Never>[],
        approvals: const <Never>[],
        serverPlans: const <Never>[],
        planToolEvents: const <Never>[],
        planSteps: const <Never>[],
        contextWindow: null,
        configOptions: const <Never>[],
        deliveryQueue: _queue,
      );
}

class _LoopbackQueueSessionService extends sessionv1.SessionServiceBase {
  String? lastWithdrawId;
  int? lastExpectedQueueRevision;

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    grpc.ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async {
    if (request.hasManageDelivery()) {
      lastWithdrawId = request.manageDelivery.withdrawDeliveryId;
      lastExpectedQueueRevision = request.manageDelivery.expectedQueueRevision
          .toInt();
    }
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
      seq: Int64(13),
      restoredAttachments: <sessionv1.TurnAttachment>[
        if (request.hasManageDelivery())
          sessionv1.TurnAttachment(
            name: 'restored-spec.png',
            mimeType: 'image/png',
            kind: sessionv1.AttachmentKind.ATTACHMENT_KIND_IMAGE,
            data: _kValid1x1Png,
            thumbnailData: _kValid1x1Png,
            sizeBytes: Int64(_kValid1x1Png.length),
          ),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
