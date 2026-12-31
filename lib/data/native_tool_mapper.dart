/// Protobuf `ToolInvocationMeta` 至纯 Dart 领域模型的映射、高低信号分流与审批文案归一化。
///
/// 依据 `design/0093`、`design/0097`、`design/0062` 与 `spec/0007`：
/// - 将 `verdor.core.v1.ToolInvocationMeta` 无损映射为零 Protobuf / 零 Flutter 依赖的
///   [NativeToolCardModel] 密封领域模型（含开放插件强类型动作卡 [PluginNativeToolCard]）；
/// - 针对移动端小屏实现高低信号分流：交付类、人机接力动作与携带富卡片/实时进度或阻断态的
///   开放插件调用升级为独立 [NativeToolCardItem]，旧版轻量免审批成功插件步、高频静默只读步
///   与 C5 脱敏桌面步骤转译为自然中文短句归入 [ProcessTraceGroupItem]；
/// - 为权限审批提供基于 `nativeDomain` / `nativeAction` 的高危域判定与自然语言摘要，
///   严禁暴露 `mcp__*` / `verdor_*` / `plugin__*` 内部标识或桌面敏感明文。
library;

import 'package:verdor_mobile/core/gen/verdor/core/v1/native_tool.pb.dart'
    as ntpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

/// 移动端原生内置工具映射器、信号分流器与审批摘要生成器。
abstract final class NativeToolMapper {
  /// 清洗工具名称中的 `verdor-core` 与插件内部前缀，供无 `toolMeta` 降级路径复用（`spec/0007`）。
  static String cleanCanonicalName(String raw) => _cleanCanonicalName(raw);

  /// 将 Protobuf [ntpb.ToolInvocationMeta] 映射为纯 Dart [NativeToolCardModel]。
  ///
  /// 当 [meta] 属于底层执行引擎自有工具（`TOOL_ORIGIN_HARNESS_BUILTIN`）或未携带任何
  /// 原生/插件/外部 MCP 元数据时返回 `null`，交由既有常规过程轨路径处理。
  static NativeToolCardModel? fromProto(
    ntpb.ToolInvocationMeta meta, {
    String toolCallId = '',
    String executionId = '',
    NativeToolPhase fallbackPhase = NativeToolPhase.running,
  }) {
    if (!_isStructuredNativeOrManaged(meta)) {
      return null;
    }

    final resolvedToolCallId = toolCallId.trim();
    final resolvedExecutionId = meta.nativeExecutionId.trim().isNotEmpty
        ? meta.nativeExecutionId.trim()
        : executionId.trim();
    final phase = mapPhase(meta.phase, fallback: fallbackPhase);
    final domain = mapDomain(meta);
    final actionKey = meta.nativeAction.trim();

    switch (meta.whichDetail()) {
      case ntpb.ToolInvocationMeta_Detail.browser:
        final d = meta.browser;
        final action = _mapBrowserAction(d.action, actionKey);
        return BrowserNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : action.name,
          phase: phase,
          synthetic: meta.synthetic,
          action: action,
          tabId: d.tabId.trim(),
          displayHost: d.displayHost.trim(),
          pageTitle: d.pageTitle.trim(),
          urlSummary: d.urlSummary.trim(),
          targetLabel: d.targetLabel.trim(),
          releaseReason: d.releaseReason.trim(),
          errorCode: d.errorCode.trim(),
          hasScreenshot: d.hasScreenshot,
          tabCount: d.tabCount,
          controlEpoch: d.controlEpoch.toInt(),
          subAction: d.subAction.trim(),
          previewOnly: d.previewOnly,
        );

      case ntpb.ToolInvocationMeta_Detail.artifact:
        final d = meta.artifact;
        final action = _mapArtifactAction(d.action, actionKey);
        return ArtifactNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : action.name,
          phase: phase,
          synthetic: meta.synthetic,
          action: action,
          artifactId: d.artifactId.trim(),
          title: d.title.trim(),
          typeName: d.typeName.trim(),
          version: d.version.toInt(),
          baseVersion: d.baseVersion.toInt(),
          fileCount: d.fileCount,
          changedPathsCount: d.changedPathsCount,
          conflict: d.conflict,
          latestVersion: d.latestVersion.toInt(),
          note: d.note.trim(),
          linkedMountId: d.linkedMountId.trim(),
          linkedRelativePath: _sanitizeRelativePath(d.linkedRelativePath),
          restoredFromVersion: d.restoredFromVersion.toInt(),
          deleted: d.deleted,
          isNewArtifact: d.isNewArtifact,
        );

      case ntpb.ToolInvocationMeta_Detail.comment:
        final d = meta.comment;
        final action = _mapCommentAction(d.action, actionKey);
        return CommentNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : action.name,
          phase: phase,
          synthetic: meta.synthetic,
          action: action,
          artifactId: d.artifactId.trim(),
          filePath: _sanitizeRelativePath(d.filePath),
          threadId: d.threadId.trim(),
          resolved: d.resolved,
          commentCount: d.commentCount,
          targetKind: d.targetKind.trim(),
          targetId: d.targetId.trim(),
          lineNumber: d.lineNumber,
        );

      case ntpb.ToolInvocationMeta_Detail.computer:
        final d = meta.computer;
        final action = _mapComputerAction(d.action, actionKey);
        return ComputerNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : action.name,
          phase: phase,
          synthetic: meta.synthetic,
          action: action,
          actCategory: _sanitizeActCategory(d.actCategory),
          appDisplayName: _sanitizeAppDisplayName(d.appDisplayName),
          delivery: d.delivery.trim(),
          redacted: true,
        );

      case ntpb.ToolInvocationMeta_Detail.subsession:
        final d = meta.subsession;
        final subAction = d.action.trim().isNotEmpty
            ? d.action.trim()
            : actionKey;
        return SubsessionNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : subAction,
          phase: phase,
          synthetic: meta.synthetic,
          action: subAction,
          targetSessionId: d.targetSessionId.trim(),
          title: d.title.trim(),
          providerId: d.providerId.trim(),
          modelId: d.modelId.trim(),
          isolatedWorktree: d.isolatedWorktree,
          subsessionState: d.subsessionState.trim(),
          handoverToUser: d.handoverToUser,
          itemCount: d.itemCount,
        );

      case ntpb.ToolInvocationMeta_Detail.workspaceMount:
        final d = meta.workspaceMount;
        final act = d.action.trim().isNotEmpty ? d.action.trim() : actionKey;
        final repos = d.repoDisplayNames
            .map((name) => name.trim())
            .where((name) => name.isNotEmpty)
            .toList(growable: false);
        final summaryParts = <String>[
          if (d.workspaceName.trim().isNotEmpty) d.workspaceName.trim(),
          if (repos.isNotEmpty) repos.take(3).join('、'),
          if (d.branchSummary.trim().isNotEmpty) d.branchSummary.trim(),
          if (repos.isEmpty && d.totalItemCount > 0) '共 ${d.totalItemCount} 项',
        ];
        return GenericNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: NativeToolDomainKind.workspaceMount,
          actionKey: act,
          phase: phase,
          synthetic: meta.synthetic,
          title: _workspaceMountTitle(act),
          summary: summaryParts.join(' · '),
        );

      case ntpb.ToolInvocationMeta_Detail.automation:
        final d = meta.automation;
        final act = d.action.trim().isNotEmpty ? d.action.trim() : actionKey;
        final triggerText = _formatTriggerKind(d.triggerKind);
        final summaryParts = <String>[
          if (d.title.trim().isNotEmpty) '「${d.title.trim()}」',
          if (triggerText.isNotEmpty) triggerText,
        ];
        return GenericNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: NativeToolDomainKind.automation,
          actionKey: act,
          phase: phase,
          synthetic: meta.synthetic,
          title: _automationTitle(act),
          summary: summaryParts.join(' · '),
          badgeLabel: _formatAutomationStatus(d.status),
        );

      case ntpb.ToolInvocationMeta_Detail.skill:
        final d = meta.skill;
        final act = d.action.trim().isNotEmpty ? d.action.trim() : actionKey;
        final skillName = d.skillName.trim();
        final summary = skillName.isNotEmpty
            ? '「$skillName」'
            : (d.skillCount > 0 ? '共 ${d.skillCount} 项技能' : '');
        return GenericNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: NativeToolDomainKind.skill,
          actionKey: act,
          phase: phase,
          synthetic: meta.synthetic,
          title: act == 'read' ? '读取技能说明' : '查看可用技能',
          summary: summary,
        );

      case ntpb.ToolInvocationMeta_Detail.sessionMeta:
        final d = meta.sessionMeta;
        final act = d.action.trim().isNotEmpty ? d.action.trim() : actionKey;
        final summaryParts = <String>[
          if (d.proposedName.trim().isNotEmpty) '「${d.proposedName.trim()}」',
          if (d.tagNames.isNotEmpty)
            d.tagNames
                .map((t) => t.trim())
                .where((t) => t.isNotEmpty)
                .join('、'),
          if (d.worktreeAction.trim().isNotEmpty)
            _formatWorktreeAction(d.worktreeAction),
        ];
        return GenericNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: NativeToolDomainKind.sessionMeta,
          actionKey: act,
          phase: phase,
          synthetic: meta.synthetic,
          title: _sessionMetaTitle(act, d.subAction.trim()),
          summary: summaryParts.join(' · '),
        );

      case ntpb.ToolInvocationMeta_Detail.plugin:
        final d = meta.plugin;
        final pluginId = d.pluginId.trim().isNotEmpty
            ? d.pluginId.trim()
            : meta.serverId.trim();
        final toolLabel = d.toolName.trim().isNotEmpty
            ? d.toolName.trim()
            : _cleanCanonicalName(meta.canonicalName);
        final badges = d.badges
            .where((b) => b.label.trim().isNotEmpty)
            .take(4)
            .map(
              (b) => PluginToolBadgeModel(
                label: b.label.trim(),
                tone: _normalizePluginTone(b.tone),
              ),
            )
            .toList(growable: false);
        final fields = d.fields
            .where(
              (f) => f.label.trim().isNotEmpty || f.value.trim().isNotEmpty,
            )
            .take(6)
            .map(
              (f) => PluginToolFieldModel(
                label: f.label.trim(),
                value: _sanitizePluginText(f.value),
                tone: _normalizePluginTone(f.tone),
                monospace: f.monospace,
              ),
            )
            .toList(growable: false);
        final actions = d.actions
            .where((a) {
              final kind = _mapPluginToolActionKind(a.kind);
              return a.label.trim().isNotEmpty &&
                  kind != PluginToolActionKindModel.unknown;
            })
            .take(3)
            .map(
              (a) => PluginToolActionModel(
                id: a.id.trim(),
                label: a.label.trim(),
                icon: a.icon.trim(),
                tone: _normalizePluginTone(a.tone),
                kind: _mapPluginToolActionKind(a.kind),
                targetId: a.targetId.trim(),
                payloadJson: a.payloadJson.trim(),
                requiresConfirmation: a.requiresConfirmation,
              ),
            )
            .toList(growable: false);
        return PluginNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          actionKey: actionKey.isNotEmpty ? actionKey : toolLabel,
          phase: phase,
          synthetic: meta.synthetic,
          pluginId: pluginId,
          pluginDisplayName: d.pluginDisplayName.trim(),
          toolName: toolLabel,
          requiresApproval: d.requiresApproval,
          title: _sanitizePluginText(d.title),
          subtitle: _sanitizePluginText(d.subtitle),
          icon: d.icon.trim(),
          tone: d.tone.trim().isNotEmpty ? _normalizePluginTone(d.tone) : '',
          badges: List<PluginToolBadgeModel>.unmodifiable(badges),
          fields: List<PluginToolFieldModel>.unmodifiable(fields),
          actions: List<PluginToolActionModel>.unmodifiable(actions),
          compactSduiTitle: d.compactSduiTitle.trim(),
          compactSduiJson: d.compactSduiJson.trim(),
          hasLiveProgress: d.hasLiveProgress,
          cardSchemaVersion: d.cardSchemaVersion,
        );

      case ntpb.ToolInvocationMeta_Detail.quickShellRead:
        final d = meta.quickShellRead;
        final cmd = d.commandSummary.trim();
        final query = d.grepQuery.trim();
        final summaryParts = <String>[
          if (cmd.isNotEmpty) '「$cmd」',
          if (query.isNotEmpty)
            '筛选「$query」'
          else if (d.startLine > 0 && d.endLine >= d.startLine)
            '第 ${d.startLine}–${d.endLine} 行',
        ];
        return GenericNativeToolCard(
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: NativeToolDomainKind.quickShell,
          actionKey: actionKey.isNotEmpty ? actionKey : 'read_output',
          phase: phase,
          synthetic: meta.synthetic,
          title: '查阅命令输出',
          summary: summaryParts.join(' · '),
        );

      case ntpb.ToolInvocationMeta_Detail.notSet:
        return _fromDomainWithoutDetail(
          meta: meta,
          toolCallId: resolvedToolCallId,
          executionId: resolvedExecutionId,
          domain: domain,
          actionKey: actionKey,
          phase: phase,
        );
    }
  }

  /// 将 Protobuf [ntpb.NativeToolPhase] 映射为纯 Dart [NativeToolPhase]。
  static NativeToolPhase mapPhase(
    ntpb.NativeToolPhase phase, {
    NativeToolPhase fallback = NativeToolPhase.running,
  }) {
    return switch (phase) {
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_PREPARING =>
        NativeToolPhase.preparing,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_RUNNING => NativeToolPhase.running,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_WAITING_APPROVAL =>
        NativeToolPhase.waitingApproval,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_WAITING_HUMAN =>
        NativeToolPhase.waitingHuman,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_SUCCEEDED =>
        NativeToolPhase.succeeded,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_FAILED => NativeToolPhase.failed,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_DENIED => NativeToolPhase.denied,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_CANCELLED =>
        NativeToolPhase.cancelled,
      ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_UNSPECIFIED || _ => fallback,
    };
  }

  /// 将 Protobuf [ntpb.ToolInvocationMeta] 映射为领域枚举 [NativeToolDomainKind]。
  static NativeToolDomainKind mapDomain(ntpb.ToolInvocationMeta meta) {
    switch (meta.nativeDomain) {
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER:
        return NativeToolDomainKind.browser;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_ARTIFACT:
        return NativeToolDomainKind.artifact;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_COMMENT:
        return NativeToolDomainKind.comment;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_COMPUTER:
        return NativeToolDomainKind.computer;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_SUBSESSION:
        return NativeToolDomainKind.subsession;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT:
        return NativeToolDomainKind.workspaceMount;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_AUTOMATION:
        return NativeToolDomainKind.automation;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_SKILL:
        return NativeToolDomainKind.skill;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_SESSION_META:
        return NativeToolDomainKind.sessionMeta;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_QUICK_SHELL:
        return NativeToolDomainKind.quickShell;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_UNSPECIFIED:
        break;
    }

    if (meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_PLUGIN ||
        meta.whichDetail() == ntpb.ToolInvocationMeta_Detail.plugin) {
      return NativeToolDomainKind.plugin;
    }
    if (meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_EXTERNAL_MCP) {
      return NativeToolDomainKind.externalMcp;
    }

    return switch (meta.whichDetail()) {
      ntpb.ToolInvocationMeta_Detail.browser => NativeToolDomainKind.browser,
      ntpb.ToolInvocationMeta_Detail.artifact => NativeToolDomainKind.artifact,
      ntpb.ToolInvocationMeta_Detail.comment => NativeToolDomainKind.comment,
      ntpb.ToolInvocationMeta_Detail.computer => NativeToolDomainKind.computer,
      ntpb.ToolInvocationMeta_Detail.subsession =>
        NativeToolDomainKind.subsession,
      ntpb.ToolInvocationMeta_Detail.workspaceMount =>
        NativeToolDomainKind.workspaceMount,
      ntpb.ToolInvocationMeta_Detail.automation =>
        NativeToolDomainKind.automation,
      ntpb.ToolInvocationMeta_Detail.skill => NativeToolDomainKind.skill,
      ntpb.ToolInvocationMeta_Detail.sessionMeta =>
        NativeToolDomainKind.sessionMeta,
      ntpb.ToolInvocationMeta_Detail.plugin => NativeToolDomainKind.plugin,
      ntpb.ToolInvocationMeta_Detail.quickShellRead =>
        NativeToolDomainKind.quickShell,
      ntpb.ToolInvocationMeta_Detail.notSet => NativeToolDomainKind.externalMcp,
    };
  }

  /// 判定给定 [card] 是否属于移动端高信号操作，应独立展示为 [NativeToolCardItem]。
  ///
  /// 依据 `design/0093` 移动端防刷屏约束：
  /// - Artifact 写/导入/恢复/删除与冲突、Comment 回复/解决、Browser 打开/导航/截屏/人工接力
  ///   （以及任意 `WAITING_HUMAN` / `WAITING_APPROVAL` / 失败或被拒步）、SubSession 派生/新建对话
  ///   独立呈现微卡；
  /// - 其余高频静默只读步（如 Browser `snapshot`/`scroll`/`wait`/`click`/`fill`、Artifact
  ///   `read`/`list`、Computer 常规脱敏步、Skill `read` 等）归入折叠 [ProcessTraceGroupItem]。
  static bool shouldPromoteToNativeCard(NativeToolCardModel card) {
    final isBlockedOrError =
        card.phase == NativeToolPhase.waitingHuman ||
        card.phase == NativeToolPhase.waitingApproval ||
        card.phase == NativeToolPhase.failed ||
        card.phase == NativeToolPhase.denied;

    return switch (card) {
      ArtifactNativeToolCard() =>
        card.conflict ||
            isBlockedOrError ||
            switch (card.action) {
              NativeToolArtifactAction.create ||
              NativeToolArtifactAction.update ||
              NativeToolArtifactAction.import ||
              NativeToolArtifactAction.restore ||
              NativeToolArtifactAction.delete => true,
              NativeToolArtifactAction.read ||
              NativeToolArtifactAction.list ||
              NativeToolArtifactAction.versions ||
              NativeToolArtifactAction.listTypes ||
              NativeToolArtifactAction.readType ||
              NativeToolArtifactAction.unknown => false,
            },
      CommentNativeToolCard() =>
        isBlockedOrError ||
            card.action == NativeToolCommentAction.reply ||
            card.action == NativeToolCommentAction.resolve,
      BrowserNativeToolCard() =>
        isBlockedOrError ||
            switch (card.action) {
              NativeToolBrowserAction.open ||
              NativeToolBrowserAction.navigate ||
              NativeToolBrowserAction.screenshot ||
              NativeToolBrowserAction.temporaryRelease => true,
              _ => false,
            },
      SubsessionNativeToolCard() =>
        isBlockedOrError ||
            card.handoverToUser ||
            card.action == 'spawn' ||
            card.action == 'create_session',
      ComputerNativeToolCard() => card.phase == NativeToolPhase.waitingApproval,
      PluginNativeToolCard() =>
        isBlockedOrError || card.hasRichContent || card.hasLiveProgress,
      GenericNativeToolCard() =>
        card.phase == NativeToolPhase.waitingHuman ||
            card.phase == NativeToolPhase.waitingApproval,
    };
  }

  /// 将低信号原生工具步骤格式化为符合 `spec/0007` 与 C5 脱敏的自然中文短句。
  static String formatLowSignalTraceStep(NativeToolCardModel card) {
    return switch (card) {
      BrowserNativeToolCard() => _formatBrowserTraceStep(card),
      ArtifactNativeToolCard() => _formatArtifactTraceStep(card),
      CommentNativeToolCard() => _formatCommentTraceStep(card),
      ComputerNativeToolCard() => _formatComputerTraceStep(card),
      SubsessionNativeToolCard() => _formatSubsessionTraceStep(card),
      PluginNativeToolCard() => _formatPluginTraceStep(card),
      GenericNativeToolCard() =>
        card.summary.isNotEmpty
            ? '${card.title} · ${card.summary}'
            : card.title,
    };
  }

  /// 判断当前时间线 [timeline] 中是否已存在与 [card] 对应的独立微卡节点。
  static bool hasMatchingNativeCard(
    List<TimelineItem> timeline,
    NativeToolCardModel card,
  ) {
    final targetId = NativeToolCardItem.resolveItemId(card);
    final trimmedToolCallId = card.toolCallId.trim();
    final trimmedExecId = card.executionId.trim();
    return timeline.any(
      (item) =>
          item is NativeToolCardItem &&
          (item.id == targetId ||
              (trimmedToolCallId.isNotEmpty &&
                  item.card.toolCallId == trimmedToolCallId) ||
              (trimmedExecId.isNotEmpty &&
                  item.card.executionId == trimmedExecId)),
    );
  }

  /// 按高低信号分流规则将 [card] 合并进 [timeline]（或低信号入 [ProcessTraceGroupItem]）。
  static List<TimelineItem> applyNativeToolToTimeline(
    List<TimelineItem> timeline, {
    required int seq,
    required String traceGroupId,
    required NativeToolCardModel card,
  }) {
    if (shouldPromoteToNativeCard(card) ||
        hasMatchingNativeCard(timeline, card)) {
      return TimelineReducer.upsertNativeToolCard(
        timeline,
        seq: seq,
        card: card,
      );
    }
    return TimelineReducer.upsertProcessStep(
      timeline,
      seq: seq,
      groupId: traceGroupId,
      stepDescription: formatLowSignalTraceStep(card),
    );
  }

  /// 判断审批携带的 [meta] 是否属于服务端严禁「始终允许」的高危域（`design/0093`）。
  ///
  /// 覆盖：`COMPUTER`、`WORKSPACE_MOUNT`、`AUTOMATION` 及 `SESSION_META(request_archive)`。
  static bool isStrictHighRiskApprovalMeta(ntpb.ToolInvocationMeta meta) {
    switch (meta.nativeDomain) {
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_COMPUTER:
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT:
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_AUTOMATION:
        return true;
      case ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_SESSION_META:
        final act = meta.nativeAction.trim().isNotEmpty
            ? meta.nativeAction.trim()
            : (meta.hasSessionMeta() ? meta.sessionMeta.action.trim() : '');
        return act == 'request_archive';
      default:
        return false;
    }
  }

  /// 判断审批携带的 [meta] 在移动端是否必须触发高危生物识别确认。
  static bool requiresBiometricForMeta(ntpb.ToolInvocationMeta meta) {
    if (isStrictHighRiskApprovalMeta(meta)) {
      return true;
    }
    if (meta.nativeDomain == ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER) {
      final act = meta.hasBrowser()
          ? _mapBrowserAction(meta.browser.action, meta.nativeAction)
          : _mapBrowserAction(
              ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_UNSPECIFIED,
              meta.nativeAction,
            );
      return act == NativeToolBrowserAction.evaluate ||
          act == NativeToolBrowserAction.cdpCommand;
    }
    if (meta.nativeDomain ==
        ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_ARTIFACT) {
      final act = meta.hasArtifact()
          ? _mapArtifactAction(meta.artifact.action, meta.nativeAction)
          : _mapArtifactAction(
              ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_UNSPECIFIED,
              meta.nativeAction,
            );
      return act == NativeToolArtifactAction.delete;
    }
    return false;
  }

  /// 基于 [meta] 为权限审批生成面向用户的自然中文标题与脱敏预览摘要（`spec/0007`）。
  static ({String title, String preview}) formatApprovalCopy(
    sessionv1.PendingApproval approval, {
    required ntpb.ToolInvocationMeta meta,
  }) {
    final card = fromProto(
      meta,
      toolCallId: approval.toolCallId,
      fallbackPhase: NativeToolPhase.waitingApproval,
    );
    final rawReason = approval.reason.trim();
    if (card == null) {
      return (
        title: rawReason.isNotEmpty
            ? rawReason
            : '确认执行 ${_cleanCanonicalName(approval.toolName)}',
        preview: approval.inputJson.isNotEmpty
            ? approval.inputJson
            : approval.toolName,
      );
    }

    final defaultTitle = switch (card) {
      ComputerNativeToolCard() => '确认允许控制电脑应用窗口',
      BrowserNativeToolCard() => switch (card.action) {
        NativeToolBrowserAction.evaluate => '确认在网页中执行脚本',
        NativeToolBrowserAction.cdpCommand => '确认执行高级页面调试',
        _ => '确认浏览器访问与交互操作',
      },
      ArtifactNativeToolCard() =>
        card.action == NativeToolArtifactAction.delete
            ? '确认删除会话产物'
            : '确认修改会话产物',
      CommentNativeToolCard() => '确认提交评论变更',
      SubsessionNativeToolCard() =>
        card.handoverToUser || card.action == 'create_session'
            ? '确认创建新对话'
            : '确认创建协作子会话',
      PluginNativeToolCard() =>
        card.title.isNotEmpty ? '确认执行「${card.title}」' : '确认调用扩展能力',
      GenericNativeToolCard() => switch (card.domain) {
        NativeToolDomainKind.workspaceMount => '确认变更关联项目目录',
        NativeToolDomainKind.automation => '确认配置自动化任务',
        NativeToolDomainKind.sessionMeta =>
          card.actionKey == 'request_archive' ? '确认归档当前会话' : '确认更新会话信息',
        NativeToolDomainKind.plugin => '确认调用扩展能力',
        NativeToolDomainKind.externalMcp => '确认调用外部 MCP 工具',
        _ => '确认执行${card.title}',
      },
    };

    final preview = switch (card) {
      ComputerNativeToolCard() => _formatComputerTraceStep(card),
      BrowserNativeToolCard() => _formatBrowserApprovalPreview(card),
      ArtifactNativeToolCard() => _formatArtifactApprovalPreview(card),
      CommentNativeToolCard() => _formatCommentTraceStep(card),
      SubsessionNativeToolCard() => _formatSubsessionApprovalPreview(card),
      PluginNativeToolCard() => _formatPluginApprovalPreview(card),
      GenericNativeToolCard() =>
        card.summary.isNotEmpty
            ? '${card.title} · ${card.summary}'
            : card.title,
    };

    return (
      title: rawReason.isNotEmpty ? rawReason : defaultTitle,
      preview: preview,
    );
  }
}

// ==============================
// 私有枚举、脱敏与自然中文短句辅助函数
// ==============================

bool _isStructuredNativeOrManaged(ntpb.ToolInvocationMeta meta) {
  if (meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_HARNESS_BUILTIN) {
    return false;
  }
  if (meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE ||
      meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_PLUGIN ||
      meta.origin == ntpb.ToolOrigin.TOOL_ORIGIN_EXTERNAL_MCP) {
    return true;
  }
  if (meta.nativeDomain !=
      ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_UNSPECIFIED) {
    return true;
  }
  return meta.whichDetail() != ntpb.ToolInvocationMeta_Detail.notSet;
}

NativeToolCardModel _fromDomainWithoutDetail({
  required ntpb.ToolInvocationMeta meta,
  required String toolCallId,
  required String executionId,
  required NativeToolDomainKind domain,
  required String actionKey,
  required NativeToolPhase phase,
}) {
  switch (domain) {
    case NativeToolDomainKind.browser:
      final action = _mapBrowserAction(
        ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_UNSPECIFIED,
        actionKey,
      );
      return BrowserNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey.isNotEmpty ? actionKey : action.name,
        phase: phase,
        synthetic: meta.synthetic,
        action: action,
      );
    case NativeToolDomainKind.artifact:
      final action = _mapArtifactAction(
        ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_UNSPECIFIED,
        actionKey,
      );
      return ArtifactNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey.isNotEmpty ? actionKey : action.name,
        phase: phase,
        synthetic: meta.synthetic,
        action: action,
      );
    case NativeToolDomainKind.comment:
      final action = _mapCommentAction(
        ntpb.CommentToolAction.COMMENT_TOOL_ACTION_UNSPECIFIED,
        actionKey,
      );
      return CommentNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey.isNotEmpty ? actionKey : action.name,
        phase: phase,
        synthetic: meta.synthetic,
        action: action,
      );
    case NativeToolDomainKind.computer:
      final action = _mapComputerAction(
        ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_UNSPECIFIED,
        actionKey,
      );
      return ComputerNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey.isNotEmpty ? actionKey : action.name,
        phase: phase,
        synthetic: meta.synthetic,
        action: action,
        redacted: true,
      );
    case NativeToolDomainKind.subsession:
      return SubsessionNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: meta.synthetic,
        action: actionKey,
      );
    case NativeToolDomainKind.workspaceMount:
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey,
        phase: phase,
        synthetic: meta.synthetic,
        title: _workspaceMountTitle(actionKey),
      );
    case NativeToolDomainKind.automation:
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey,
        phase: phase,
        synthetic: meta.synthetic,
        title: _automationTitle(actionKey),
      );
    case NativeToolDomainKind.skill:
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey,
        phase: phase,
        synthetic: meta.synthetic,
        title: actionKey == 'read' ? '读取技能说明' : '查看可用技能',
      );
    case NativeToolDomainKind.sessionMeta:
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey,
        phase: phase,
        synthetic: meta.synthetic,
        title: _sessionMetaTitle(actionKey, ''),
      );
    case NativeToolDomainKind.quickShell:
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey.isNotEmpty ? actionKey : 'read_output',
        phase: phase,
        synthetic: meta.synthetic,
        title: '查阅命令输出',
      );
    case NativeToolDomainKind.plugin:
      final label = _cleanCanonicalName(meta.canonicalName);
      return PluginNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey.isNotEmpty ? actionKey : label,
        phase: phase,
        synthetic: meta.synthetic,
        pluginId: meta.serverId.trim(),
        toolName: label,
      );
    case NativeToolDomainKind.externalMcp:
      final label = _cleanCanonicalName(meta.canonicalName);
      final server = meta.serverId.trim();
      return GenericNativeToolCard(
        toolCallId: toolCallId,
        executionId: executionId,
        domain: domain,
        actionKey: actionKey.isNotEmpty ? actionKey : label,
        phase: phase,
        synthetic: meta.synthetic,
        title: '调用外部 MCP 工具',
        summary: server.isNotEmpty && label.isNotEmpty
            ? '$server · $label'
            : (label.isNotEmpty ? label : server),
        badgeLabel: server,
      );
  }
}

NativeToolBrowserAction _mapBrowserAction(
  ntpb.BrowserToolAction action,
  String fallbackKey,
) {
  switch (action) {
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_LIST_TABS:
      return NativeToolBrowserAction.listTabs;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_OPEN:
      return NativeToolBrowserAction.open;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_NAVIGATE:
      return NativeToolBrowserAction.navigate;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_SNAPSHOT:
      return NativeToolBrowserAction.snapshot;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_CLICK:
      return NativeToolBrowserAction.click;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_HOVER:
      return NativeToolBrowserAction.hover;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_DRAG:
      return NativeToolBrowserAction.drag;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_FILL:
      return NativeToolBrowserAction.fill;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_SELECT:
      return NativeToolBrowserAction.select;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_UPLOAD_FILE:
      return NativeToolBrowserAction.uploadFile;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_PRESS:
      return NativeToolBrowserAction.press;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_SCROLL:
      return NativeToolBrowserAction.scroll;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_HANDLE_DIALOG:
      return NativeToolBrowserAction.handleDialog;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_TEMPORARY_RELEASE:
      return NativeToolBrowserAction.temporaryRelease;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_WAIT:
      return NativeToolBrowserAction.wait;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_SCREENSHOT:
      return NativeToolBrowserAction.screenshot;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_CONSOLE:
      return NativeToolBrowserAction.console;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_NETWORK:
      return NativeToolBrowserAction.network;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_CLOSE_TAB:
      return NativeToolBrowserAction.closeTab;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_EVALUATE:
      return NativeToolBrowserAction.evaluate;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_CDP_COMMAND:
      return NativeToolBrowserAction.cdpCommand;
    case ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_UNSPECIFIED:
      break;
  }
  return switch (fallbackKey.trim().toLowerCase()) {
    'list_tabs' => NativeToolBrowserAction.listTabs,
    'open' => NativeToolBrowserAction.open,
    'navigate' => NativeToolBrowserAction.navigate,
    'snapshot' => NativeToolBrowserAction.snapshot,
    'click' => NativeToolBrowserAction.click,
    'hover' => NativeToolBrowserAction.hover,
    'drag' => NativeToolBrowserAction.drag,
    'fill' => NativeToolBrowserAction.fill,
    'select' => NativeToolBrowserAction.select,
    'upload_file' => NativeToolBrowserAction.uploadFile,
    'press' => NativeToolBrowserAction.press,
    'scroll' => NativeToolBrowserAction.scroll,
    'handle_dialog' => NativeToolBrowserAction.handleDialog,
    'temporary_release' => NativeToolBrowserAction.temporaryRelease,
    'wait' => NativeToolBrowserAction.wait,
    'screenshot' => NativeToolBrowserAction.screenshot,
    'console' => NativeToolBrowserAction.console,
    'network' => NativeToolBrowserAction.network,
    'close_tab' => NativeToolBrowserAction.closeTab,
    'evaluate' => NativeToolBrowserAction.evaluate,
    'cdp_command' => NativeToolBrowserAction.cdpCommand,
    _ => NativeToolBrowserAction.unknown,
  };
}

NativeToolArtifactAction _mapArtifactAction(
  ntpb.ArtifactToolAction action,
  String fallbackKey,
) {
  switch (action) {
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_CREATE:
      return NativeToolArtifactAction.create;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_UPDATE:
      return NativeToolArtifactAction.update;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_IMPORT:
      return NativeToolArtifactAction.import;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_READ:
      return NativeToolArtifactAction.read;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_LIST:
      return NativeToolArtifactAction.list;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_DELETE:
      return NativeToolArtifactAction.delete;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_VERSIONS:
      return NativeToolArtifactAction.versions;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_RESTORE:
      return NativeToolArtifactAction.restore;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_LIST_TYPES:
      return NativeToolArtifactAction.listTypes;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_READ_TYPE:
      return NativeToolArtifactAction.readType;
    case ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_UNSPECIFIED:
      break;
  }
  return switch (fallbackKey.trim().toLowerCase()) {
    'create' => NativeToolArtifactAction.create,
    'update' => NativeToolArtifactAction.update,
    'import' => NativeToolArtifactAction.import,
    'read' => NativeToolArtifactAction.read,
    'list' => NativeToolArtifactAction.list,
    'delete' => NativeToolArtifactAction.delete,
    'versions' => NativeToolArtifactAction.versions,
    'restore' => NativeToolArtifactAction.restore,
    'list_types' => NativeToolArtifactAction.listTypes,
    'read_type' => NativeToolArtifactAction.readType,
    _ => NativeToolArtifactAction.unknown,
  };
}

NativeToolCommentAction _mapCommentAction(
  ntpb.CommentToolAction action,
  String fallbackKey,
) {
  switch (action) {
    case ntpb.CommentToolAction.COMMENT_TOOL_ACTION_READ:
      return NativeToolCommentAction.read;
    case ntpb.CommentToolAction.COMMENT_TOOL_ACTION_REPLY:
      return NativeToolCommentAction.reply;
    case ntpb.CommentToolAction.COMMENT_TOOL_ACTION_RESOLVE:
      return NativeToolCommentAction.resolve;
    case ntpb.CommentToolAction.COMMENT_TOOL_ACTION_UNSPECIFIED:
      break;
  }
  return switch (fallbackKey.trim().toLowerCase()) {
    'read' => NativeToolCommentAction.read,
    'reply' => NativeToolCommentAction.reply,
    'resolve' => NativeToolCommentAction.resolve,
    _ => NativeToolCommentAction.unknown,
  };
}

NativeToolComputerAction _mapComputerAction(
  ntpb.ComputerToolAction action,
  String fallbackKey,
) {
  switch (action) {
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_STATUS:
      return NativeToolComputerAction.status;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_LIST_WINDOWS:
      return NativeToolComputerAction.listWindows;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_SELECT_WINDOW:
      return NativeToolComputerAction.selectWindow;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_OPEN_APP:
      return NativeToolComputerAction.openApp;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_OBSERVE:
      return NativeToolComputerAction.observe;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_ACT:
      return NativeToolComputerAction.act;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_RELEASE:
      return NativeToolComputerAction.release;
    case ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_UNSPECIFIED:
      break;
  }
  return switch (fallbackKey.trim().toLowerCase()) {
    'status' => NativeToolComputerAction.status,
    'list_windows' => NativeToolComputerAction.listWindows,
    'select_window' => NativeToolComputerAction.selectWindow,
    'open_app' => NativeToolComputerAction.openApp,
    'observe' => NativeToolComputerAction.observe,
    'act' => NativeToolComputerAction.act,
    'release' => NativeToolComputerAction.release,
    _ => NativeToolComputerAction.unknown,
  };
}

String _formatBrowserTraceStep(BrowserNativeToolCard card) {
  final hostSuffix = card.displayHost.isNotEmpty
      ? ' · ${card.displayHost}'
      : '';
  final target = card.targetLabel.trim();
  return switch (card.action) {
    NativeToolBrowserAction.snapshot => '读取页面结构$hostSuffix',
    NativeToolBrowserAction.scroll => switch (card.subAction.toLowerCase()) {
      'up' => '向上滚动页面$hostSuffix',
      'down' => '向下滚动页面$hostSuffix',
      _ => '滚动浏览页面$hostSuffix',
    },
    NativeToolBrowserAction.wait => '等待页面就绪$hostSuffix',
    NativeToolBrowserAction.click =>
      target.isNotEmpty ? '点击页面元素「$target」' : '点击页面元素$hostSuffix',
    NativeToolBrowserAction.hover =>
      target.isNotEmpty ? '悬停在「$target」' : '悬停页面元素$hostSuffix',
    NativeToolBrowserAction.drag => '拖拽页面元素$hostSuffix',
    NativeToolBrowserAction.fill =>
      target.isNotEmpty ? '在「$target」中填写表单' : '填写页面表单$hostSuffix',
    NativeToolBrowserAction.select =>
      target.isNotEmpty ? '选择「$target」选项' : '选择页面选项$hostSuffix',
    NativeToolBrowserAction.uploadFile => '上传页面文件$hostSuffix',
    NativeToolBrowserAction.press => '发送页面按键$hostSuffix',
    NativeToolBrowserAction.handleDialog => '处理网页弹窗$hostSuffix',
    NativeToolBrowserAction.console => '检查页面控制台$hostSuffix',
    NativeToolBrowserAction.network => '检查页面网络请求$hostSuffix',
    NativeToolBrowserAction.listTabs =>
      card.tabCount > 0 ? '查看已打开的 ${card.tabCount} 个网页标签' : '查看已打开网页标签',
    NativeToolBrowserAction.closeTab => '关闭网页标签$hostSuffix',
    NativeToolBrowserAction.evaluate => '执行页面脚本$hostSuffix',
    NativeToolBrowserAction.cdpCommand => '执行高级页面调试$hostSuffix',
    NativeToolBrowserAction.open => '打开网页$hostSuffix',
    NativeToolBrowserAction.navigate => '前往网页$hostSuffix',
    NativeToolBrowserAction.screenshot => '截取页面画面$hostSuffix',
    NativeToolBrowserAction.temporaryRelease => '等待人工协助操作网页',
    NativeToolBrowserAction.unknown => '浏览器页面操作$hostSuffix',
  };
}

String _formatArtifactTraceStep(ArtifactNativeToolCard card) {
  final title = card.title.trim();
  final quoted = title.isNotEmpty ? '「$title」' : '';
  return switch (card.action) {
    NativeToolArtifactAction.read => '读取产物$quoted',
    NativeToolArtifactAction.list => '查看会话产物列表',
    NativeToolArtifactAction.versions => '查看产物$quoted版本记录',
    NativeToolArtifactAction.listTypes => '查看支持的产物类型',
    NativeToolArtifactAction.readType =>
      card.typeName.isNotEmpty ? '查看产物类型「${card.typeName}」说明' : '查看产物类型说明',
    NativeToolArtifactAction.create => '创建产物$quoted',
    NativeToolArtifactAction.update => '更新产物$quoted',
    NativeToolArtifactAction.import => '导入产物$quoted',
    NativeToolArtifactAction.restore => '恢复产物$quoted版本',
    NativeToolArtifactAction.delete => '删除产物$quoted',
    NativeToolArtifactAction.unknown => '读取产物信息',
  };
}

String _formatCommentTraceStep(CommentNativeToolCard card) {
  final path = card.filePath.trim();
  final location = path.isNotEmpty
      ? (card.lineNumber > 0 ? '「$path:${card.lineNumber}」' : '「$path」')
      : '';
  return switch (card.action) {
    NativeToolCommentAction.read =>
      location.isNotEmpty ? '查看$location评论' : '查看评论记录',
    NativeToolCommentAction.reply =>
      location.isNotEmpty ? '回复$location评论' : '回复评论讨论',
    NativeToolCommentAction.resolve =>
      location.isNotEmpty ? '解决$location评论' : '标记解决评论讨论',
    NativeToolCommentAction.unknown => '处理评论记录',
  };
}

String _formatComputerTraceStep(ComputerNativeToolCard card) {
  final app = card.appDisplayName.trim();
  final appLabel = app.isNotEmpty ? '应用「$app」' : '桌面应用';
  return switch (card.action) {
    NativeToolComputerAction.status => '检查桌面控制状态（已脱敏）',
    NativeToolComputerAction.listWindows => '查看桌面应用窗口列表（已脱敏）',
    NativeToolComputerAction.selectWindow => '切换至$appLabel（已脱敏）',
    NativeToolComputerAction.openApp => '打开$appLabel（已脱敏）',
    NativeToolComputerAction.observe => '观察$appLabel界面（已脱敏）',
    NativeToolComputerAction.act =>
      '在$appLabel执行${_formatActCategory(card.actCategory)}（已脱敏）',
    NativeToolComputerAction.release => '结束桌面窗口控制（已脱敏）',
    NativeToolComputerAction.unknown => '桌面窗口操作（已脱敏）',
  };
}

String _formatSubsessionTraceStep(SubsessionNativeToolCard card) {
  final title = card.title.trim();
  final quoted = title.isNotEmpty ? '「$title」' : '';
  return switch (card.action.toLowerCase()) {
    'list' => card.itemCount > 0 ? '查看 ${card.itemCount} 个子会话状态' : '查看子会话列表',
    'read' => '读取子会话$quoted进展',
    'wait' => '等待协作子会话完成',
    'message' => '向子会话$quoted发送消息',
    'cancel' => '取消子会话$quoted执行',
    'list_providers' => '查看可用智能体服务',
    'spawn' => '创建协作子会话$quoted',
    'create_session' => '新建对话$quoted',
    _ => '协作子会话操作',
  };
}

String _formatBrowserApprovalPreview(BrowserNativeToolCard card) {
  final host = card.displayHost.isNotEmpty ? card.displayHost : card.urlSummary;
  final prefix = switch (card.action) {
    NativeToolBrowserAction.evaluate => '执行页面脚本',
    NativeToolBrowserAction.cdpCommand => '执行高级页面调试',
    NativeToolBrowserAction.open => '打开网页',
    NativeToolBrowserAction.navigate => '前往网页',
    _ => _formatBrowserTraceStep(card),
  };
  if (host.isNotEmpty && !prefix.contains(host)) {
    return '$prefix · $host';
  }
  return prefix;
}

String _formatArtifactApprovalPreview(ArtifactNativeToolCard card) {
  final label = _formatArtifactTraceStep(card);
  if (card.version > 0) {
    return '$label · v${card.version}';
  }
  return label;
}

String _formatSubsessionApprovalPreview(SubsessionNativeToolCard card) {
  final base = _formatSubsessionTraceStep(card);
  if (card.isolatedWorktree) {
    return '$base · 独立工作目录';
  }
  return base;
}

PluginToolActionKindModel _mapPluginToolActionKind(
  ntpb.PluginToolActionKind kind,
) {
  return switch (kind) {
    ntpb.PluginToolActionKind.PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW =>
      PluginToolActionKindModel.openView,
    ntpb.PluginToolActionKind.PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW =>
      PluginToolActionKindModel.openWindow,
    ntpb.PluginToolActionKind.PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION =>
      PluginToolActionKindModel.invokeAction,
    ntpb.PluginToolActionKind.PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET =>
      PluginToolActionKindModel.navigateTarget,
    ntpb.PluginToolActionKind.PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED || _ =>
      PluginToolActionKindModel.unknown,
  };
}

String _normalizePluginTone(String raw) {
  return switch (raw.trim().toLowerCase()) {
    'primary' => 'primary',
    'muted' => 'muted',
    'amber' => 'amber',
    'done' => 'done',
    'destructive' => 'destructive',
    _ => 'default',
  };
}

final RegExp _inlineVirtualPathPattern = RegExp(
  r'(?:[^\s/\\]*[/\\])?\.verdor[/\\]daemon[/\\]p[/\\][0-9a-fA-F]{8,64}',
);

String _sanitizePluginText(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return '';
  }
  return trimmed.replaceAll(_inlineVirtualPathPattern, '<workspace>');
}

String _formatPluginTraceStep(PluginNativeToolCard card) {
  if (card.title.isNotEmpty) {
    return card.subtitle.isNotEmpty
        ? '${card.title} · ${card.subtitle}'
        : card.title;
  }
  final pluginName = card.effectivePluginName;
  final toolLabel = card.toolName.isNotEmpty ? card.toolName : card.actionKey;
  if (toolLabel.isNotEmpty) {
    return '调用扩展「$pluginName」· $toolLabel';
  }
  return '调用扩展「$pluginName」';
}

String _formatPluginApprovalPreview(PluginNativeToolCard card) {
  final pluginName = card.effectivePluginName;
  if (card.title.isNotEmpty) {
    final base = '扩展「$pluginName」· ${card.title}';
    return card.subtitle.isNotEmpty ? '$base · ${card.subtitle}' : base;
  }
  return _formatPluginTraceStep(card);
}

String _workspaceMountTitle(String action) {
  return switch (action.toLowerCase()) {
    'list_repos' => '查看已登记项目库',
    'detach' || 'batch_detach' || 'detach_workspace' => '解除项目目录关联',
    'switch_worktree' => '切换独立工作目录',
    _ => '关联项目目录',
  };
}

String _automationTitle(String action) {
  return switch (action.toLowerCase()) {
    'list' => '查看自动化任务列表',
    'get' => '查看自动化任务详情',
    'create' => '创建自动化任务',
    'update' => '更新自动化任务',
    'delete' => '删除自动化任务',
    'run' => '运行自动化任务',
    'list_runs' => '查看自动化运行记录',
    _ => '管理自动化任务',
  };
}

String _sessionMetaTitle(String action, String subAction) {
  return switch (action.toLowerCase()) {
    'manage_tags' => switch (subAction.toLowerCase()) {
      'add' => '添加会话标签',
      'remove' => '移除会话标签',
      'list' => '查看会话标签',
      _ => '管理会话标签',
    },
    'propose_rename' => '建议更新项目名称',
    'request_archive' => '申请归档当前会话',
    _ => '更新会话信息',
  };
}

String _formatTriggerKind(String triggerKind) {
  return switch (triggerKind.trim().toLowerCase()) {
    'cron' => '定时触发',
    'manual' => '手动触发',
    'git' => '代码变更触发',
    'webhook' => '外部回调触发',
    _ => '',
  };
}

String _formatAutomationStatus(String status) {
  return switch (status.trim().toLowerCase()) {
    'active' || 'enabled' => '已启用',
    'paused' || 'disabled' => '已暂停',
    'running' => '运行中',
    'succeeded' || 'completed' => '已完成',
    'failed' => '失败',
    _ => '',
  };
}

String _formatWorktreeAction(String worktreeAction) {
  return switch (worktreeAction.trim().toLowerCase()) {
    'keep' => '保留独立工作目录',
    'remove' || 'delete' => '清理独立工作目录',
    'merge' => '合并独立工作目录',
    _ => '',
  };
}

String _formatActCategory(String category) {
  return switch (category.trim().toLowerCase()) {
    'click' => '点击操作',
    'press' => '按键操作',
    'type' || 'set_value' => '输入操作',
    'key' => '快捷键操作',
    'scroll' => '滚动操作',
    _ => '界面操作',
  };
}

String _sanitizeActCategory(String raw) {
  final normalized = raw.trim().toLowerCase();
  const allowed = <String>{
    'press',
    'set_value',
    'click',
    'type',
    'key',
    'scroll',
  };
  return allowed.contains(normalized) ? normalized : '';
}

String _sanitizeAppDisplayName(String raw) {
  final trimmed = raw.trim().replaceAll(RegExp(r'[\r\n\t]+'), ' ');
  if (trimmed.length <= 64) {
    return trimmed;
  }
  return trimmed.substring(0, 64);
}

final RegExp _virtualPathPattern = RegExp(
  r'(^|/)(\.verdor/daemon/)?p/[0-9a-fA-F]{8,64}(/|$)',
);

String _sanitizeRelativePath(String raw) {
  final normalized = raw.trim().replaceAll(r'\', '/');
  if (normalized.isEmpty || _virtualPathPattern.hasMatch(normalized)) {
    return '';
  }
  return normalized;
}

final RegExp _singleUnderscoreVerdorCorePrefixPattern = RegExp(
  r'^(?:(?:default_api|functions):)?mcp_verdor-core(?:-[a-z0-9-]+)?_(?:[0-9a-f]{6,}_)?',
  caseSensitive: false,
);

String _cleanCanonicalName(String raw) {
  var name = raw.trim().replaceFirst(_singleUnderscoreVerdorCorePrefixPattern, '');
  for (final prefix in const <String>[
    'mcp__verdor-core__',
    'verdor-core/',
    'verdor-core:',
    'verdor-core.',
  ]) {
    if (name.startsWith(prefix)) {
      name = name.substring(prefix.length);
    }
  }
  if (name.startsWith('plugin__')) {
    final rest = name.substring('plugin__'.length);
    final sep = rest.indexOf('__');
    if (sep >= 0 && sep + 2 < rest.length) {
      return rest.substring(sep + 2);
    }
  }
  return name;
}
