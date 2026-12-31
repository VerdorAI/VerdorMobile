// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/plugin.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'plugin.pb.dart' as $0;

export 'plugin.pb.dart';

/// PluginService exposes link preview resolution, plugin discovery/trust governance,
/// sandboxed static asset reading, SDUI views/actions, board status aggregation,
/// and RustTUI differential rendering.
@$pb.GrpcServiceName('verdor.core.v1.PluginService')
class PluginServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  PluginServiceClient(super.channel, {super.options, super.interceptors});

  /// PreviewLink resolves a URL via enabled plugins, built-in entity providers,
  /// or the SSRF-guarded WebPreviewService into a unified LinkCard payload.
  $grpc.ResponseFuture<$0.PreviewLinkResponse> previewLink(
    $0.PreviewLinkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$previewLink, request, options: options);
  }

  /// ListPlugins returns discovered global, workspace, and built-in plugins with
  /// runtime state, abilities, permissions, and trust status.
  $grpc.ResponseFuture<$0.ListPluginsResponse> listPlugins(
    $0.ListPluginsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listPlugins, request, options: options);
  }

  /// SetPluginTrust updates user trust approval, granted permissions, or enabled state
  /// for a plugin (including hash-pinned workspace plugins under .verdor/plugins/).
  $grpc.ResponseFuture<$0.SetPluginTrustResponse> setPluginTrust(
    $0.SetPluginTrustRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setPluginTrust, request, options: options);
  }

  /// ReadPluginAsset safely serves a static asset under a plugin's ui/ directory
  /// using os.Root confinement, <= 5 MiB cap, and manifest_hash ETag negotiation.
  $grpc.ResponseFuture<$0.ReadPluginAssetResponse> readPluginAsset(
    $0.ReadPluginAssetRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readPluginAsset, request, options: options);
  }

  /// ReadPluginBundleFile safely serves a read-only UTF-8 text document (README.md,
  /// skills/*/SKILL.md, commands/*.md, agents/*.md, etc.) inside an installed plugin bundle.
  $grpc.ResponseFuture<$0.ReadPluginBundleFileResponse> readPluginBundleFile(
    $0.ReadPluginBundleFileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readPluginBundleFile, request, options: options);
  }

  /// GetPluginView retrieves a plugin's SDUI ViewDocument with (layout_hash, data_rev)
  /// caching negotiation to avoid redundant re-renders on reconnect.
  $grpc.ResponseFuture<$0.GetPluginViewResponse> getPluginView(
    $0.GetPluginViewRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getPluginView, request, options: options);
  }

  /// InvokePluginAction executes an explicit plugin UI action or loads paginated data.
  $grpc.ResponseFuture<$0.InvokePluginActionResponse> invokePluginAction(
    $0.InvokePluginActionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$invokePluginAction, request, options: options);
  }

  /// RenderPluginTui requests an ANSI/UTF-8 terminal frame or dirty_rows diff from a
  /// plugin providing ui.tui_canvas@v1.
  $grpc.ResponseFuture<$0.RenderPluginTuiResponse> renderPluginTui(
    $0.RenderPluginTuiRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$renderPluginTui, request, options: options);
  }

  /// ListPluginBoardStatus aggregates compact semantic status rows from enabled
  /// plugins providing board.status@v1.
  $grpc.ResponseFuture<$0.ListPluginBoardStatusResponse> listPluginBoardStatus(
    $0.ListPluginBoardStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listPluginBoardStatus, request, options: options);
  }

  /// ScanLocalExternalPlugins inspects local Claude Code and Codex plugin caches
  /// without modifying disk or enabling any external plugins.
  $grpc.ResponseFuture<$0.ScanLocalExternalPluginsResponse>
      scanLocalExternalPlugins(
    $0.ScanLocalExternalPluginsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$scanLocalExternalPlugins, request,
        options: options);
  }

  /// InspectExternalPlugin probes a local path, Git repository, marketplace URL,
  /// or local cache selector and builds a compatibility and permission preview.
  $grpc.ResponseFuture<$0.InspectExternalPluginResponse> inspectExternalPlugin(
    $0.InspectExternalPluginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$inspectExternalPlugin, request, options: options);
  }

  /// InstallExternalPlugin converts and atomically installs an external Claude/Codex
  /// plugin into ~/.verdor/daemon/plugins/<plugin-id>/ with optional secret isolation.
  $grpc.ResponseFuture<$0.InstallExternalPluginResponse> installExternalPlugin(
    $0.InstallExternalPluginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$installExternalPlugin, request, options: options);
  }

  /// UpdateImportedPlugin checks or applies updates from the recorded import origin.
  $grpc.ResponseFuture<$0.UpdateImportedPluginResponse> updateImportedPlugin(
    $0.UpdateImportedPluginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateImportedPlugin, request, options: options);
  }

  /// UninstallPlugin stops and removes an installed global plugin directory and grant.
  $grpc.ResponseFuture<$0.UninstallPluginResponse> uninstallPlugin(
    $0.UninstallPluginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$uninstallPlugin, request, options: options);
  }

  /// BrowserImportCookies syncs cookies from the desktop built-in browser into the Daemon cookie store.
  $grpc.ResponseFuture<$0.BrowserImportCookiesResponse> browserImportCookies(
    $0.BrowserImportCookiesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$browserImportCookies, request, options: options);
  }

  /// ListMarketSources returns all configured Verdor market sources (official built-in and custom sources).
  $grpc.ResponseFuture<$0.ListMarketSourcesResponse> listMarketSources(
    $0.ListMarketSourcesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listMarketSources, request, options: options);
  }

  /// UpsertMarketSource adds or updates a custom market source (or toggles an existing source).
  $grpc.ResponseFuture<$0.UpsertMarketSourceResponse> upsertMarketSource(
    $0.UpsertMarketSourceRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertMarketSource, request, options: options);
  }

  /// RemoveMarketSource removes a non-builtin custom market source by ID.
  $grpc.ResponseFuture<$0.RemoveMarketSourceResponse> removeMarketSource(
    $0.RemoveMarketSourceRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$removeMarketSource, request, options: options);
  }

  /// SearchMarket queries enabled market sources with section/kind/tier/badge filters and pagination.
  $grpc.ResponseFuture<$0.SearchMarketResponse> searchMarket(
    $0.SearchMarketRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$searchMarket, request, options: options);
  }

  /// GetMarketItem returns full details, OVERVIEW.md, versions, and platform artifacts for a market listing.
  $grpc.ResponseFuture<$0.GetMarketItemResponse> getMarketItem(
    $0.GetMarketItemRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMarketItem, request, options: options);
  }

  /// InspectMarketItem resolves target platform artifact, trust tier, permissions, and env requirements before installation.
  $grpc.ResponseFuture<$0.InspectMarketItemResponse> inspectMarketItem(
    $0.InspectMarketItemRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$inspectMarketItem, request, options: options);
  }

  /// InstallMarketItem downloads, verifies SHA-256/signature, atomically installs, and optionally trusts a market item.
  $grpc.ResponseFuture<$0.InstallMarketItemResponse> installMarketItem(
    $0.InstallMarketItemRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$installMarketItem, request, options: options);
  }

  /// CheckMarketUpdates checks installed market plugins against configured sources for updates and yanked advisories.
  $grpc.ResponseFuture<$0.CheckMarketUpdatesResponse> checkMarketUpdates(
    $0.CheckMarketUpdatesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkMarketUpdates, request, options: options);
  }

  /// ListPendingPluginApprovals returns pending host-side plugin action approval requests.
  $grpc.ResponseFuture<$0.ListPendingPluginApprovalsResponse>
      listPendingPluginApprovals(
    $0.ListPendingPluginApprovalsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listPendingPluginApprovals, request,
        options: options);
  }

  /// ResolvePluginApproval approves or denies a pending host-side plugin action approval request.
  $grpc.ResponseFuture<$0.ResolvePluginApprovalResponse> resolvePluginApproval(
    $0.ResolvePluginApprovalRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$resolvePluginApproval, request, options: options);
  }

  /// ListPluginSlashCommands aggregates namespaced slash commands from enabled command.slash@v1 plugins.
  $grpc.ResponseFuture<$0.ListPluginSlashCommandsResponse>
      listPluginSlashCommands(
    $0.ListPluginSlashCommandsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listPluginSlashCommands, request,
        options: options);
  }

  /// InvokePluginSlashCommand executes a namespaced plugin slash command within the active scope.
  $grpc.ResponseFuture<$0.InvokePluginSlashCommandResponse>
      invokePluginSlashCommand(
    $0.InvokePluginSlashCommandRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$invokePluginSlashCommand, request,
        options: options);
  }

  /// CompletePluginMention aggregates @-mention candidates from enabled context.mention@v1 plugins.
  $grpc.ResponseFuture<$0.CompletePluginMentionResponse> completePluginMention(
    $0.CompletePluginMentionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$completePluginMention, request, options: options);
  }

  /// ResolvePluginMention expands a selected plugin @-mention candidate for preview before insertion.
  $grpc.ResponseFuture<$0.ResolvePluginMentionResponse> resolvePluginMention(
    $0.ResolvePluginMentionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$resolvePluginMention, request, options: options);
  }

  /// SuggestPluginCommitMessage requests a commit message draft from an enabled git.commit_message@v1 plugin.
  $grpc.ResponseFuture<$0.SuggestPluginCommitMessageResponse>
      suggestPluginCommitMessage(
    $0.SuggestPluginCommitMessageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$suggestPluginCommitMessage, request,
        options: options);
  }

  /// GetPluginSecretStatus returns whether each secret:<key> declared in the plugin
  /// manifest is currently configured (never returns plaintext secret values).
  $grpc.ResponseFuture<$0.GetPluginSecretStatusResponse> getPluginSecretStatus(
    $0.GetPluginSecretStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getPluginSecretStatus, request, options: options);
  }

  /// SetPluginSecrets atomically updates or deletes declared secret:<key> entries
  /// in ~/.verdor/daemon/plugin-data/<plugin-id>/secrets.json (0600, no symlinks).
  $grpc.ResponseFuture<$0.SetPluginSecretsResponse> setPluginSecrets(
    $0.SetPluginSecretsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setPluginSecrets, request, options: options);
  }

  /// QueryPluginData fetches sliced plugin data by data_key (e.g. "pr:251:files",
  /// "pr:251:diff:plugins/github/client.go") with ETag 304 negotiation.
  $grpc.ResponseFuture<$0.QueryPluginDataResponse> queryPluginData(
    $0.QueryPluginDataRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$queryPluginData, request, options: options);
  }

  /// TrackPluginBoardStatus tracks a plugin entity in the current session's LiveBoard
  /// Status section (manual drag-to-track or explicit pin).
  $grpc.ResponseFuture<$0.TrackPluginBoardStatusResponse>
      trackPluginBoardStatus(
    $0.TrackPluginBoardStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$trackPluginBoardStatus, request,
        options: options);
  }

  /// UntrackPluginBoardStatus removes a tracked item from the current session's LiveBoard
  /// Status section (row action or drag-to-trash discard).
  $grpc.ResponseFuture<$0.UntrackPluginBoardStatusResponse>
      untrackPluginBoardStatus(
    $0.UntrackPluginBoardStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$untrackPluginBoardStatus, request,
        options: options);
  }

  /// RescanMarketplaceCapabilities triggers an immediate rescan of configured market sources
  /// and standard-folder capabilities, returning fresh live counts (design/0087).
  $grpc.ResponseFuture<$0.RescanMarketplaceCapabilitiesResponse>
      rescanMarketplaceCapabilities(
    $0.RescanMarketplaceCapabilitiesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$rescanMarketplaceCapabilities, request,
        options: options);
  }

  /// SetExternalCapabilityDecision records user approval (hash-pinned) or Verdor-side disablement
  /// for a read-only externally discovered capability without modifying host files (design/0087).
  $grpc.ResponseFuture<$0.SetExternalCapabilityDecisionResponse>
      setExternalCapabilityDecision(
    $0.SetExternalCapabilityDecisionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setExternalCapabilityDecision, request,
        options: options);
  }

  /// ReadPluginAssetChunk streams static assets under a plugin's sandboxed ui/ root (or read-only
  /// external allowlist) in <= 1 MiB unary chunks up to 64 MiB with SHA-256 and ETag negotiation (design/0091).
  $grpc.ResponseFuture<$0.ReadPluginAssetChunkResponse> readPluginAssetChunk(
    $0.ReadPluginAssetChunkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readPluginAssetChunk, request, options: options);
  }

  /// ReportPluginWindowState reports redacted metadata of open plugin-owned independent windows
  /// from a client host back to VerdorDaemon for host.window@v1 ListPluginWindows (design/0091).
  $grpc.ResponseFuture<$0.ReportPluginWindowStateResponse>
      reportPluginWindowState(
    $0.ReportPluginWindowStateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$reportPluginWindowState, request,
        options: options);
  }

  /// EvaluatePluginActivations evaluates daemon-backed static activation rules (files/settings/secrets)
  /// and optional dynamicCheck hooks for enabled plugins in batch (design/0102).
  $grpc.ResponseFuture<$0.EvaluatePluginActivationsResponse>
      evaluatePluginActivations(
    $0.EvaluatePluginActivationsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$evaluatePluginActivations, request,
        options: options);
  }

  // method descriptors

  static final _$previewLink =
      $grpc.ClientMethod<$0.PreviewLinkRequest, $0.PreviewLinkResponse>(
          '/verdor.core.v1.PluginService/PreviewLink',
          ($0.PreviewLinkRequest value) => value.writeToBuffer(),
          $0.PreviewLinkResponse.fromBuffer);
  static final _$listPlugins =
      $grpc.ClientMethod<$0.ListPluginsRequest, $0.ListPluginsResponse>(
          '/verdor.core.v1.PluginService/ListPlugins',
          ($0.ListPluginsRequest value) => value.writeToBuffer(),
          $0.ListPluginsResponse.fromBuffer);
  static final _$setPluginTrust =
      $grpc.ClientMethod<$0.SetPluginTrustRequest, $0.SetPluginTrustResponse>(
          '/verdor.core.v1.PluginService/SetPluginTrust',
          ($0.SetPluginTrustRequest value) => value.writeToBuffer(),
          $0.SetPluginTrustResponse.fromBuffer);
  static final _$readPluginAsset =
      $grpc.ClientMethod<$0.ReadPluginAssetRequest, $0.ReadPluginAssetResponse>(
          '/verdor.core.v1.PluginService/ReadPluginAsset',
          ($0.ReadPluginAssetRequest value) => value.writeToBuffer(),
          $0.ReadPluginAssetResponse.fromBuffer);
  static final _$readPluginBundleFile = $grpc.ClientMethod<
          $0.ReadPluginBundleFileRequest, $0.ReadPluginBundleFileResponse>(
      '/verdor.core.v1.PluginService/ReadPluginBundleFile',
      ($0.ReadPluginBundleFileRequest value) => value.writeToBuffer(),
      $0.ReadPluginBundleFileResponse.fromBuffer);
  static final _$getPluginView =
      $grpc.ClientMethod<$0.GetPluginViewRequest, $0.GetPluginViewResponse>(
          '/verdor.core.v1.PluginService/GetPluginView',
          ($0.GetPluginViewRequest value) => value.writeToBuffer(),
          $0.GetPluginViewResponse.fromBuffer);
  static final _$invokePluginAction = $grpc.ClientMethod<
          $0.InvokePluginActionRequest, $0.InvokePluginActionResponse>(
      '/verdor.core.v1.PluginService/InvokePluginAction',
      ($0.InvokePluginActionRequest value) => value.writeToBuffer(),
      $0.InvokePluginActionResponse.fromBuffer);
  static final _$renderPluginTui =
      $grpc.ClientMethod<$0.RenderPluginTuiRequest, $0.RenderPluginTuiResponse>(
          '/verdor.core.v1.PluginService/RenderPluginTui',
          ($0.RenderPluginTuiRequest value) => value.writeToBuffer(),
          $0.RenderPluginTuiResponse.fromBuffer);
  static final _$listPluginBoardStatus = $grpc.ClientMethod<
          $0.ListPluginBoardStatusRequest, $0.ListPluginBoardStatusResponse>(
      '/verdor.core.v1.PluginService/ListPluginBoardStatus',
      ($0.ListPluginBoardStatusRequest value) => value.writeToBuffer(),
      $0.ListPluginBoardStatusResponse.fromBuffer);
  static final _$scanLocalExternalPlugins = $grpc.ClientMethod<
          $0.ScanLocalExternalPluginsRequest,
          $0.ScanLocalExternalPluginsResponse>(
      '/verdor.core.v1.PluginService/ScanLocalExternalPlugins',
      ($0.ScanLocalExternalPluginsRequest value) => value.writeToBuffer(),
      $0.ScanLocalExternalPluginsResponse.fromBuffer);
  static final _$inspectExternalPlugin = $grpc.ClientMethod<
          $0.InspectExternalPluginRequest, $0.InspectExternalPluginResponse>(
      '/verdor.core.v1.PluginService/InspectExternalPlugin',
      ($0.InspectExternalPluginRequest value) => value.writeToBuffer(),
      $0.InspectExternalPluginResponse.fromBuffer);
  static final _$installExternalPlugin = $grpc.ClientMethod<
          $0.InstallExternalPluginRequest, $0.InstallExternalPluginResponse>(
      '/verdor.core.v1.PluginService/InstallExternalPlugin',
      ($0.InstallExternalPluginRequest value) => value.writeToBuffer(),
      $0.InstallExternalPluginResponse.fromBuffer);
  static final _$updateImportedPlugin = $grpc.ClientMethod<
          $0.UpdateImportedPluginRequest, $0.UpdateImportedPluginResponse>(
      '/verdor.core.v1.PluginService/UpdateImportedPlugin',
      ($0.UpdateImportedPluginRequest value) => value.writeToBuffer(),
      $0.UpdateImportedPluginResponse.fromBuffer);
  static final _$uninstallPlugin =
      $grpc.ClientMethod<$0.UninstallPluginRequest, $0.UninstallPluginResponse>(
          '/verdor.core.v1.PluginService/UninstallPlugin',
          ($0.UninstallPluginRequest value) => value.writeToBuffer(),
          $0.UninstallPluginResponse.fromBuffer);
  static final _$browserImportCookies = $grpc.ClientMethod<
          $0.BrowserImportCookiesRequest, $0.BrowserImportCookiesResponse>(
      '/verdor.core.v1.PluginService/BrowserImportCookies',
      ($0.BrowserImportCookiesRequest value) => value.writeToBuffer(),
      $0.BrowserImportCookiesResponse.fromBuffer);
  static final _$listMarketSources = $grpc.ClientMethod<
          $0.ListMarketSourcesRequest, $0.ListMarketSourcesResponse>(
      '/verdor.core.v1.PluginService/ListMarketSources',
      ($0.ListMarketSourcesRequest value) => value.writeToBuffer(),
      $0.ListMarketSourcesResponse.fromBuffer);
  static final _$upsertMarketSource = $grpc.ClientMethod<
          $0.UpsertMarketSourceRequest, $0.UpsertMarketSourceResponse>(
      '/verdor.core.v1.PluginService/UpsertMarketSource',
      ($0.UpsertMarketSourceRequest value) => value.writeToBuffer(),
      $0.UpsertMarketSourceResponse.fromBuffer);
  static final _$removeMarketSource = $grpc.ClientMethod<
          $0.RemoveMarketSourceRequest, $0.RemoveMarketSourceResponse>(
      '/verdor.core.v1.PluginService/RemoveMarketSource',
      ($0.RemoveMarketSourceRequest value) => value.writeToBuffer(),
      $0.RemoveMarketSourceResponse.fromBuffer);
  static final _$searchMarket =
      $grpc.ClientMethod<$0.SearchMarketRequest, $0.SearchMarketResponse>(
          '/verdor.core.v1.PluginService/SearchMarket',
          ($0.SearchMarketRequest value) => value.writeToBuffer(),
          $0.SearchMarketResponse.fromBuffer);
  static final _$getMarketItem =
      $grpc.ClientMethod<$0.GetMarketItemRequest, $0.GetMarketItemResponse>(
          '/verdor.core.v1.PluginService/GetMarketItem',
          ($0.GetMarketItemRequest value) => value.writeToBuffer(),
          $0.GetMarketItemResponse.fromBuffer);
  static final _$inspectMarketItem = $grpc.ClientMethod<
          $0.InspectMarketItemRequest, $0.InspectMarketItemResponse>(
      '/verdor.core.v1.PluginService/InspectMarketItem',
      ($0.InspectMarketItemRequest value) => value.writeToBuffer(),
      $0.InspectMarketItemResponse.fromBuffer);
  static final _$installMarketItem = $grpc.ClientMethod<
          $0.InstallMarketItemRequest, $0.InstallMarketItemResponse>(
      '/verdor.core.v1.PluginService/InstallMarketItem',
      ($0.InstallMarketItemRequest value) => value.writeToBuffer(),
      $0.InstallMarketItemResponse.fromBuffer);
  static final _$checkMarketUpdates = $grpc.ClientMethod<
          $0.CheckMarketUpdatesRequest, $0.CheckMarketUpdatesResponse>(
      '/verdor.core.v1.PluginService/CheckMarketUpdates',
      ($0.CheckMarketUpdatesRequest value) => value.writeToBuffer(),
      $0.CheckMarketUpdatesResponse.fromBuffer);
  static final _$listPendingPluginApprovals = $grpc.ClientMethod<
          $0.ListPendingPluginApprovalsRequest,
          $0.ListPendingPluginApprovalsResponse>(
      '/verdor.core.v1.PluginService/ListPendingPluginApprovals',
      ($0.ListPendingPluginApprovalsRequest value) => value.writeToBuffer(),
      $0.ListPendingPluginApprovalsResponse.fromBuffer);
  static final _$resolvePluginApproval = $grpc.ClientMethod<
          $0.ResolvePluginApprovalRequest, $0.ResolvePluginApprovalResponse>(
      '/verdor.core.v1.PluginService/ResolvePluginApproval',
      ($0.ResolvePluginApprovalRequest value) => value.writeToBuffer(),
      $0.ResolvePluginApprovalResponse.fromBuffer);
  static final _$listPluginSlashCommands = $grpc.ClientMethod<
          $0.ListPluginSlashCommandsRequest,
          $0.ListPluginSlashCommandsResponse>(
      '/verdor.core.v1.PluginService/ListPluginSlashCommands',
      ($0.ListPluginSlashCommandsRequest value) => value.writeToBuffer(),
      $0.ListPluginSlashCommandsResponse.fromBuffer);
  static final _$invokePluginSlashCommand = $grpc.ClientMethod<
          $0.InvokePluginSlashCommandRequest,
          $0.InvokePluginSlashCommandResponse>(
      '/verdor.core.v1.PluginService/InvokePluginSlashCommand',
      ($0.InvokePluginSlashCommandRequest value) => value.writeToBuffer(),
      $0.InvokePluginSlashCommandResponse.fromBuffer);
  static final _$completePluginMention = $grpc.ClientMethod<
          $0.CompletePluginMentionRequest, $0.CompletePluginMentionResponse>(
      '/verdor.core.v1.PluginService/CompletePluginMention',
      ($0.CompletePluginMentionRequest value) => value.writeToBuffer(),
      $0.CompletePluginMentionResponse.fromBuffer);
  static final _$resolvePluginMention = $grpc.ClientMethod<
          $0.ResolvePluginMentionRequest, $0.ResolvePluginMentionResponse>(
      '/verdor.core.v1.PluginService/ResolvePluginMention',
      ($0.ResolvePluginMentionRequest value) => value.writeToBuffer(),
      $0.ResolvePluginMentionResponse.fromBuffer);
  static final _$suggestPluginCommitMessage = $grpc.ClientMethod<
          $0.SuggestPluginCommitMessageRequest,
          $0.SuggestPluginCommitMessageResponse>(
      '/verdor.core.v1.PluginService/SuggestPluginCommitMessage',
      ($0.SuggestPluginCommitMessageRequest value) => value.writeToBuffer(),
      $0.SuggestPluginCommitMessageResponse.fromBuffer);
  static final _$getPluginSecretStatus = $grpc.ClientMethod<
          $0.GetPluginSecretStatusRequest, $0.GetPluginSecretStatusResponse>(
      '/verdor.core.v1.PluginService/GetPluginSecretStatus',
      ($0.GetPluginSecretStatusRequest value) => value.writeToBuffer(),
      $0.GetPluginSecretStatusResponse.fromBuffer);
  static final _$setPluginSecrets = $grpc.ClientMethod<
          $0.SetPluginSecretsRequest, $0.SetPluginSecretsResponse>(
      '/verdor.core.v1.PluginService/SetPluginSecrets',
      ($0.SetPluginSecretsRequest value) => value.writeToBuffer(),
      $0.SetPluginSecretsResponse.fromBuffer);
  static final _$queryPluginData =
      $grpc.ClientMethod<$0.QueryPluginDataRequest, $0.QueryPluginDataResponse>(
          '/verdor.core.v1.PluginService/QueryPluginData',
          ($0.QueryPluginDataRequest value) => value.writeToBuffer(),
          $0.QueryPluginDataResponse.fromBuffer);
  static final _$trackPluginBoardStatus = $grpc.ClientMethod<
          $0.TrackPluginBoardStatusRequest, $0.TrackPluginBoardStatusResponse>(
      '/verdor.core.v1.PluginService/TrackPluginBoardStatus',
      ($0.TrackPluginBoardStatusRequest value) => value.writeToBuffer(),
      $0.TrackPluginBoardStatusResponse.fromBuffer);
  static final _$untrackPluginBoardStatus = $grpc.ClientMethod<
          $0.UntrackPluginBoardStatusRequest,
          $0.UntrackPluginBoardStatusResponse>(
      '/verdor.core.v1.PluginService/UntrackPluginBoardStatus',
      ($0.UntrackPluginBoardStatusRequest value) => value.writeToBuffer(),
      $0.UntrackPluginBoardStatusResponse.fromBuffer);
  static final _$rescanMarketplaceCapabilities = $grpc.ClientMethod<
          $0.RescanMarketplaceCapabilitiesRequest,
          $0.RescanMarketplaceCapabilitiesResponse>(
      '/verdor.core.v1.PluginService/RescanMarketplaceCapabilities',
      ($0.RescanMarketplaceCapabilitiesRequest value) => value.writeToBuffer(),
      $0.RescanMarketplaceCapabilitiesResponse.fromBuffer);
  static final _$setExternalCapabilityDecision = $grpc.ClientMethod<
          $0.SetExternalCapabilityDecisionRequest,
          $0.SetExternalCapabilityDecisionResponse>(
      '/verdor.core.v1.PluginService/SetExternalCapabilityDecision',
      ($0.SetExternalCapabilityDecisionRequest value) => value.writeToBuffer(),
      $0.SetExternalCapabilityDecisionResponse.fromBuffer);
  static final _$readPluginAssetChunk = $grpc.ClientMethod<
          $0.ReadPluginAssetChunkRequest, $0.ReadPluginAssetChunkResponse>(
      '/verdor.core.v1.PluginService/ReadPluginAssetChunk',
      ($0.ReadPluginAssetChunkRequest value) => value.writeToBuffer(),
      $0.ReadPluginAssetChunkResponse.fromBuffer);
  static final _$reportPluginWindowState = $grpc.ClientMethod<
          $0.ReportPluginWindowStateRequest,
          $0.ReportPluginWindowStateResponse>(
      '/verdor.core.v1.PluginService/ReportPluginWindowState',
      ($0.ReportPluginWindowStateRequest value) => value.writeToBuffer(),
      $0.ReportPluginWindowStateResponse.fromBuffer);
  static final _$evaluatePluginActivations = $grpc.ClientMethod<
          $0.EvaluatePluginActivationsRequest,
          $0.EvaluatePluginActivationsResponse>(
      '/verdor.core.v1.PluginService/EvaluatePluginActivations',
      ($0.EvaluatePluginActivationsRequest value) => value.writeToBuffer(),
      $0.EvaluatePluginActivationsResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.PluginService')
abstract class PluginServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.PluginService';

  PluginServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.PreviewLinkRequest, $0.PreviewLinkResponse>(
            'PreviewLink',
            previewLink_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.PreviewLinkRequest.fromBuffer(value),
            ($0.PreviewLinkResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListPluginsRequest, $0.ListPluginsResponse>(
            'ListPlugins',
            listPlugins_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListPluginsRequest.fromBuffer(value),
            ($0.ListPluginsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetPluginTrustRequest,
            $0.SetPluginTrustResponse>(
        'SetPluginTrust',
        setPluginTrust_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetPluginTrustRequest.fromBuffer(value),
        ($0.SetPluginTrustResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadPluginAssetRequest,
            $0.ReadPluginAssetResponse>(
        'ReadPluginAsset',
        readPluginAsset_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadPluginAssetRequest.fromBuffer(value),
        ($0.ReadPluginAssetResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadPluginBundleFileRequest,
            $0.ReadPluginBundleFileResponse>(
        'ReadPluginBundleFile',
        readPluginBundleFile_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadPluginBundleFileRequest.fromBuffer(value),
        ($0.ReadPluginBundleFileResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetPluginViewRequest, $0.GetPluginViewResponse>(
            'GetPluginView',
            getPluginView_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetPluginViewRequest.fromBuffer(value),
            ($0.GetPluginViewResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InvokePluginActionRequest,
            $0.InvokePluginActionResponse>(
        'InvokePluginAction',
        invokePluginAction_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InvokePluginActionRequest.fromBuffer(value),
        ($0.InvokePluginActionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RenderPluginTuiRequest,
            $0.RenderPluginTuiResponse>(
        'RenderPluginTui',
        renderPluginTui_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RenderPluginTuiRequest.fromBuffer(value),
        ($0.RenderPluginTuiResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListPluginBoardStatusRequest,
            $0.ListPluginBoardStatusResponse>(
        'ListPluginBoardStatus',
        listPluginBoardStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListPluginBoardStatusRequest.fromBuffer(value),
        ($0.ListPluginBoardStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ScanLocalExternalPluginsRequest,
            $0.ScanLocalExternalPluginsResponse>(
        'ScanLocalExternalPlugins',
        scanLocalExternalPlugins_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ScanLocalExternalPluginsRequest.fromBuffer(value),
        ($0.ScanLocalExternalPluginsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InspectExternalPluginRequest,
            $0.InspectExternalPluginResponse>(
        'InspectExternalPlugin',
        inspectExternalPlugin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InspectExternalPluginRequest.fromBuffer(value),
        ($0.InspectExternalPluginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InstallExternalPluginRequest,
            $0.InstallExternalPluginResponse>(
        'InstallExternalPlugin',
        installExternalPlugin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InstallExternalPluginRequest.fromBuffer(value),
        ($0.InstallExternalPluginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateImportedPluginRequest,
            $0.UpdateImportedPluginResponse>(
        'UpdateImportedPlugin',
        updateImportedPlugin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateImportedPluginRequest.fromBuffer(value),
        ($0.UpdateImportedPluginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UninstallPluginRequest,
            $0.UninstallPluginResponse>(
        'UninstallPlugin',
        uninstallPlugin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UninstallPluginRequest.fromBuffer(value),
        ($0.UninstallPluginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BrowserImportCookiesRequest,
            $0.BrowserImportCookiesResponse>(
        'BrowserImportCookies',
        browserImportCookies_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BrowserImportCookiesRequest.fromBuffer(value),
        ($0.BrowserImportCookiesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListMarketSourcesRequest,
            $0.ListMarketSourcesResponse>(
        'ListMarketSources',
        listMarketSources_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListMarketSourcesRequest.fromBuffer(value),
        ($0.ListMarketSourcesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertMarketSourceRequest,
            $0.UpsertMarketSourceResponse>(
        'UpsertMarketSource',
        upsertMarketSource_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertMarketSourceRequest.fromBuffer(value),
        ($0.UpsertMarketSourceResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RemoveMarketSourceRequest,
            $0.RemoveMarketSourceResponse>(
        'RemoveMarketSource',
        removeMarketSource_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RemoveMarketSourceRequest.fromBuffer(value),
        ($0.RemoveMarketSourceResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.SearchMarketRequest, $0.SearchMarketResponse>(
            'SearchMarket',
            searchMarket_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.SearchMarketRequest.fromBuffer(value),
            ($0.SearchMarketResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetMarketItemRequest, $0.GetMarketItemResponse>(
            'GetMarketItem',
            getMarketItem_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetMarketItemRequest.fromBuffer(value),
            ($0.GetMarketItemResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InspectMarketItemRequest,
            $0.InspectMarketItemResponse>(
        'InspectMarketItem',
        inspectMarketItem_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InspectMarketItemRequest.fromBuffer(value),
        ($0.InspectMarketItemResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InstallMarketItemRequest,
            $0.InstallMarketItemResponse>(
        'InstallMarketItem',
        installMarketItem_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InstallMarketItemRequest.fromBuffer(value),
        ($0.InstallMarketItemResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CheckMarketUpdatesRequest,
            $0.CheckMarketUpdatesResponse>(
        'CheckMarketUpdates',
        checkMarketUpdates_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CheckMarketUpdatesRequest.fromBuffer(value),
        ($0.CheckMarketUpdatesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListPendingPluginApprovalsRequest,
            $0.ListPendingPluginApprovalsResponse>(
        'ListPendingPluginApprovals',
        listPendingPluginApprovals_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListPendingPluginApprovalsRequest.fromBuffer(value),
        ($0.ListPendingPluginApprovalsResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ResolvePluginApprovalRequest,
            $0.ResolvePluginApprovalResponse>(
        'ResolvePluginApproval',
        resolvePluginApproval_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ResolvePluginApprovalRequest.fromBuffer(value),
        ($0.ResolvePluginApprovalResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListPluginSlashCommandsRequest,
            $0.ListPluginSlashCommandsResponse>(
        'ListPluginSlashCommands',
        listPluginSlashCommands_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListPluginSlashCommandsRequest.fromBuffer(value),
        ($0.ListPluginSlashCommandsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InvokePluginSlashCommandRequest,
            $0.InvokePluginSlashCommandResponse>(
        'InvokePluginSlashCommand',
        invokePluginSlashCommand_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InvokePluginSlashCommandRequest.fromBuffer(value),
        ($0.InvokePluginSlashCommandResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CompletePluginMentionRequest,
            $0.CompletePluginMentionResponse>(
        'CompletePluginMention',
        completePluginMention_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CompletePluginMentionRequest.fromBuffer(value),
        ($0.CompletePluginMentionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ResolvePluginMentionRequest,
            $0.ResolvePluginMentionResponse>(
        'ResolvePluginMention',
        resolvePluginMention_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ResolvePluginMentionRequest.fromBuffer(value),
        ($0.ResolvePluginMentionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SuggestPluginCommitMessageRequest,
            $0.SuggestPluginCommitMessageResponse>(
        'SuggestPluginCommitMessage',
        suggestPluginCommitMessage_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SuggestPluginCommitMessageRequest.fromBuffer(value),
        ($0.SuggestPluginCommitMessageResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetPluginSecretStatusRequest,
            $0.GetPluginSecretStatusResponse>(
        'GetPluginSecretStatus',
        getPluginSecretStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetPluginSecretStatusRequest.fromBuffer(value),
        ($0.GetPluginSecretStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetPluginSecretsRequest,
            $0.SetPluginSecretsResponse>(
        'SetPluginSecrets',
        setPluginSecrets_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetPluginSecretsRequest.fromBuffer(value),
        ($0.SetPluginSecretsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.QueryPluginDataRequest,
            $0.QueryPluginDataResponse>(
        'QueryPluginData',
        queryPluginData_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.QueryPluginDataRequest.fromBuffer(value),
        ($0.QueryPluginDataResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrackPluginBoardStatusRequest,
            $0.TrackPluginBoardStatusResponse>(
        'TrackPluginBoardStatus',
        trackPluginBoardStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TrackPluginBoardStatusRequest.fromBuffer(value),
        ($0.TrackPluginBoardStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UntrackPluginBoardStatusRequest,
            $0.UntrackPluginBoardStatusResponse>(
        'UntrackPluginBoardStatus',
        untrackPluginBoardStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UntrackPluginBoardStatusRequest.fromBuffer(value),
        ($0.UntrackPluginBoardStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RescanMarketplaceCapabilitiesRequest,
            $0.RescanMarketplaceCapabilitiesResponse>(
        'RescanMarketplaceCapabilities',
        rescanMarketplaceCapabilities_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RescanMarketplaceCapabilitiesRequest.fromBuffer(value),
        ($0.RescanMarketplaceCapabilitiesResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetExternalCapabilityDecisionRequest,
            $0.SetExternalCapabilityDecisionResponse>(
        'SetExternalCapabilityDecision',
        setExternalCapabilityDecision_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetExternalCapabilityDecisionRequest.fromBuffer(value),
        ($0.SetExternalCapabilityDecisionResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadPluginAssetChunkRequest,
            $0.ReadPluginAssetChunkResponse>(
        'ReadPluginAssetChunk',
        readPluginAssetChunk_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadPluginAssetChunkRequest.fromBuffer(value),
        ($0.ReadPluginAssetChunkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReportPluginWindowStateRequest,
            $0.ReportPluginWindowStateResponse>(
        'ReportPluginWindowState',
        reportPluginWindowState_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReportPluginWindowStateRequest.fromBuffer(value),
        ($0.ReportPluginWindowStateResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EvaluatePluginActivationsRequest,
            $0.EvaluatePluginActivationsResponse>(
        'EvaluatePluginActivations',
        evaluatePluginActivations_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.EvaluatePluginActivationsRequest.fromBuffer(value),
        ($0.EvaluatePluginActivationsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.PreviewLinkResponse> previewLink_Pre($grpc.ServiceCall $call,
      $async.Future<$0.PreviewLinkRequest> $request) async {
    return previewLink($call, await $request);
  }

  $async.Future<$0.PreviewLinkResponse> previewLink(
      $grpc.ServiceCall call, $0.PreviewLinkRequest request);

  $async.Future<$0.ListPluginsResponse> listPlugins_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListPluginsRequest> $request) async {
    return listPlugins($call, await $request);
  }

  $async.Future<$0.ListPluginsResponse> listPlugins(
      $grpc.ServiceCall call, $0.ListPluginsRequest request);

  $async.Future<$0.SetPluginTrustResponse> setPluginTrust_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetPluginTrustRequest> $request) async {
    return setPluginTrust($call, await $request);
  }

  $async.Future<$0.SetPluginTrustResponse> setPluginTrust(
      $grpc.ServiceCall call, $0.SetPluginTrustRequest request);

  $async.Future<$0.ReadPluginAssetResponse> readPluginAsset_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadPluginAssetRequest> $request) async {
    return readPluginAsset($call, await $request);
  }

  $async.Future<$0.ReadPluginAssetResponse> readPluginAsset(
      $grpc.ServiceCall call, $0.ReadPluginAssetRequest request);

  $async.Future<$0.ReadPluginBundleFileResponse> readPluginBundleFile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadPluginBundleFileRequest> $request) async {
    return readPluginBundleFile($call, await $request);
  }

  $async.Future<$0.ReadPluginBundleFileResponse> readPluginBundleFile(
      $grpc.ServiceCall call, $0.ReadPluginBundleFileRequest request);

  $async.Future<$0.GetPluginViewResponse> getPluginView_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetPluginViewRequest> $request) async {
    return getPluginView($call, await $request);
  }

  $async.Future<$0.GetPluginViewResponse> getPluginView(
      $grpc.ServiceCall call, $0.GetPluginViewRequest request);

  $async.Future<$0.InvokePluginActionResponse> invokePluginAction_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InvokePluginActionRequest> $request) async {
    return invokePluginAction($call, await $request);
  }

  $async.Future<$0.InvokePluginActionResponse> invokePluginAction(
      $grpc.ServiceCall call, $0.InvokePluginActionRequest request);

  $async.Future<$0.RenderPluginTuiResponse> renderPluginTui_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RenderPluginTuiRequest> $request) async {
    return renderPluginTui($call, await $request);
  }

  $async.Future<$0.RenderPluginTuiResponse> renderPluginTui(
      $grpc.ServiceCall call, $0.RenderPluginTuiRequest request);

  $async.Future<$0.ListPluginBoardStatusResponse> listPluginBoardStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListPluginBoardStatusRequest> $request) async {
    return listPluginBoardStatus($call, await $request);
  }

  $async.Future<$0.ListPluginBoardStatusResponse> listPluginBoardStatus(
      $grpc.ServiceCall call, $0.ListPluginBoardStatusRequest request);

  $async.Future<$0.ScanLocalExternalPluginsResponse>
      scanLocalExternalPlugins_Pre($grpc.ServiceCall $call,
          $async.Future<$0.ScanLocalExternalPluginsRequest> $request) async {
    return scanLocalExternalPlugins($call, await $request);
  }

  $async.Future<$0.ScanLocalExternalPluginsResponse> scanLocalExternalPlugins(
      $grpc.ServiceCall call, $0.ScanLocalExternalPluginsRequest request);

  $async.Future<$0.InspectExternalPluginResponse> inspectExternalPlugin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InspectExternalPluginRequest> $request) async {
    return inspectExternalPlugin($call, await $request);
  }

  $async.Future<$0.InspectExternalPluginResponse> inspectExternalPlugin(
      $grpc.ServiceCall call, $0.InspectExternalPluginRequest request);

  $async.Future<$0.InstallExternalPluginResponse> installExternalPlugin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InstallExternalPluginRequest> $request) async {
    return installExternalPlugin($call, await $request);
  }

  $async.Future<$0.InstallExternalPluginResponse> installExternalPlugin(
      $grpc.ServiceCall call, $0.InstallExternalPluginRequest request);

  $async.Future<$0.UpdateImportedPluginResponse> updateImportedPlugin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateImportedPluginRequest> $request) async {
    return updateImportedPlugin($call, await $request);
  }

  $async.Future<$0.UpdateImportedPluginResponse> updateImportedPlugin(
      $grpc.ServiceCall call, $0.UpdateImportedPluginRequest request);

  $async.Future<$0.UninstallPluginResponse> uninstallPlugin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UninstallPluginRequest> $request) async {
    return uninstallPlugin($call, await $request);
  }

  $async.Future<$0.UninstallPluginResponse> uninstallPlugin(
      $grpc.ServiceCall call, $0.UninstallPluginRequest request);

  $async.Future<$0.BrowserImportCookiesResponse> browserImportCookies_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BrowserImportCookiesRequest> $request) async {
    return browserImportCookies($call, await $request);
  }

  $async.Future<$0.BrowserImportCookiesResponse> browserImportCookies(
      $grpc.ServiceCall call, $0.BrowserImportCookiesRequest request);

  $async.Future<$0.ListMarketSourcesResponse> listMarketSources_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListMarketSourcesRequest> $request) async {
    return listMarketSources($call, await $request);
  }

  $async.Future<$0.ListMarketSourcesResponse> listMarketSources(
      $grpc.ServiceCall call, $0.ListMarketSourcesRequest request);

  $async.Future<$0.UpsertMarketSourceResponse> upsertMarketSource_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertMarketSourceRequest> $request) async {
    return upsertMarketSource($call, await $request);
  }

  $async.Future<$0.UpsertMarketSourceResponse> upsertMarketSource(
      $grpc.ServiceCall call, $0.UpsertMarketSourceRequest request);

  $async.Future<$0.RemoveMarketSourceResponse> removeMarketSource_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RemoveMarketSourceRequest> $request) async {
    return removeMarketSource($call, await $request);
  }

  $async.Future<$0.RemoveMarketSourceResponse> removeMarketSource(
      $grpc.ServiceCall call, $0.RemoveMarketSourceRequest request);

  $async.Future<$0.SearchMarketResponse> searchMarket_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SearchMarketRequest> $request) async {
    return searchMarket($call, await $request);
  }

  $async.Future<$0.SearchMarketResponse> searchMarket(
      $grpc.ServiceCall call, $0.SearchMarketRequest request);

  $async.Future<$0.GetMarketItemResponse> getMarketItem_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetMarketItemRequest> $request) async {
    return getMarketItem($call, await $request);
  }

  $async.Future<$0.GetMarketItemResponse> getMarketItem(
      $grpc.ServiceCall call, $0.GetMarketItemRequest request);

  $async.Future<$0.InspectMarketItemResponse> inspectMarketItem_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InspectMarketItemRequest> $request) async {
    return inspectMarketItem($call, await $request);
  }

  $async.Future<$0.InspectMarketItemResponse> inspectMarketItem(
      $grpc.ServiceCall call, $0.InspectMarketItemRequest request);

  $async.Future<$0.InstallMarketItemResponse> installMarketItem_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InstallMarketItemRequest> $request) async {
    return installMarketItem($call, await $request);
  }

  $async.Future<$0.InstallMarketItemResponse> installMarketItem(
      $grpc.ServiceCall call, $0.InstallMarketItemRequest request);

  $async.Future<$0.CheckMarketUpdatesResponse> checkMarketUpdates_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CheckMarketUpdatesRequest> $request) async {
    return checkMarketUpdates($call, await $request);
  }

  $async.Future<$0.CheckMarketUpdatesResponse> checkMarketUpdates(
      $grpc.ServiceCall call, $0.CheckMarketUpdatesRequest request);

  $async.Future<$0.ListPendingPluginApprovalsResponse>
      listPendingPluginApprovals_Pre($grpc.ServiceCall $call,
          $async.Future<$0.ListPendingPluginApprovalsRequest> $request) async {
    return listPendingPluginApprovals($call, await $request);
  }

  $async.Future<$0.ListPendingPluginApprovalsResponse>
      listPendingPluginApprovals(
          $grpc.ServiceCall call, $0.ListPendingPluginApprovalsRequest request);

  $async.Future<$0.ResolvePluginApprovalResponse> resolvePluginApproval_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ResolvePluginApprovalRequest> $request) async {
    return resolvePluginApproval($call, await $request);
  }

  $async.Future<$0.ResolvePluginApprovalResponse> resolvePluginApproval(
      $grpc.ServiceCall call, $0.ResolvePluginApprovalRequest request);

  $async.Future<$0.ListPluginSlashCommandsResponse> listPluginSlashCommands_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListPluginSlashCommandsRequest> $request) async {
    return listPluginSlashCommands($call, await $request);
  }

  $async.Future<$0.ListPluginSlashCommandsResponse> listPluginSlashCommands(
      $grpc.ServiceCall call, $0.ListPluginSlashCommandsRequest request);

  $async.Future<$0.InvokePluginSlashCommandResponse>
      invokePluginSlashCommand_Pre($grpc.ServiceCall $call,
          $async.Future<$0.InvokePluginSlashCommandRequest> $request) async {
    return invokePluginSlashCommand($call, await $request);
  }

  $async.Future<$0.InvokePluginSlashCommandResponse> invokePluginSlashCommand(
      $grpc.ServiceCall call, $0.InvokePluginSlashCommandRequest request);

  $async.Future<$0.CompletePluginMentionResponse> completePluginMention_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CompletePluginMentionRequest> $request) async {
    return completePluginMention($call, await $request);
  }

  $async.Future<$0.CompletePluginMentionResponse> completePluginMention(
      $grpc.ServiceCall call, $0.CompletePluginMentionRequest request);

  $async.Future<$0.ResolvePluginMentionResponse> resolvePluginMention_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ResolvePluginMentionRequest> $request) async {
    return resolvePluginMention($call, await $request);
  }

  $async.Future<$0.ResolvePluginMentionResponse> resolvePluginMention(
      $grpc.ServiceCall call, $0.ResolvePluginMentionRequest request);

  $async.Future<$0.SuggestPluginCommitMessageResponse>
      suggestPluginCommitMessage_Pre($grpc.ServiceCall $call,
          $async.Future<$0.SuggestPluginCommitMessageRequest> $request) async {
    return suggestPluginCommitMessage($call, await $request);
  }

  $async.Future<$0.SuggestPluginCommitMessageResponse>
      suggestPluginCommitMessage(
          $grpc.ServiceCall call, $0.SuggestPluginCommitMessageRequest request);

  $async.Future<$0.GetPluginSecretStatusResponse> getPluginSecretStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetPluginSecretStatusRequest> $request) async {
    return getPluginSecretStatus($call, await $request);
  }

  $async.Future<$0.GetPluginSecretStatusResponse> getPluginSecretStatus(
      $grpc.ServiceCall call, $0.GetPluginSecretStatusRequest request);

  $async.Future<$0.SetPluginSecretsResponse> setPluginSecrets_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetPluginSecretsRequest> $request) async {
    return setPluginSecrets($call, await $request);
  }

  $async.Future<$0.SetPluginSecretsResponse> setPluginSecrets(
      $grpc.ServiceCall call, $0.SetPluginSecretsRequest request);

  $async.Future<$0.QueryPluginDataResponse> queryPluginData_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.QueryPluginDataRequest> $request) async {
    return queryPluginData($call, await $request);
  }

  $async.Future<$0.QueryPluginDataResponse> queryPluginData(
      $grpc.ServiceCall call, $0.QueryPluginDataRequest request);

  $async.Future<$0.TrackPluginBoardStatusResponse> trackPluginBoardStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TrackPluginBoardStatusRequest> $request) async {
    return trackPluginBoardStatus($call, await $request);
  }

  $async.Future<$0.TrackPluginBoardStatusResponse> trackPluginBoardStatus(
      $grpc.ServiceCall call, $0.TrackPluginBoardStatusRequest request);

  $async.Future<$0.UntrackPluginBoardStatusResponse>
      untrackPluginBoardStatus_Pre($grpc.ServiceCall $call,
          $async.Future<$0.UntrackPluginBoardStatusRequest> $request) async {
    return untrackPluginBoardStatus($call, await $request);
  }

  $async.Future<$0.UntrackPluginBoardStatusResponse> untrackPluginBoardStatus(
      $grpc.ServiceCall call, $0.UntrackPluginBoardStatusRequest request);

  $async.Future<$0.RescanMarketplaceCapabilitiesResponse>
      rescanMarketplaceCapabilities_Pre(
          $grpc.ServiceCall $call,
          $async.Future<$0.RescanMarketplaceCapabilitiesRequest>
              $request) async {
    return rescanMarketplaceCapabilities($call, await $request);
  }

  $async.Future<$0.RescanMarketplaceCapabilitiesResponse>
      rescanMarketplaceCapabilities($grpc.ServiceCall call,
          $0.RescanMarketplaceCapabilitiesRequest request);

  $async.Future<$0.SetExternalCapabilityDecisionResponse>
      setExternalCapabilityDecision_Pre(
          $grpc.ServiceCall $call,
          $async.Future<$0.SetExternalCapabilityDecisionRequest>
              $request) async {
    return setExternalCapabilityDecision($call, await $request);
  }

  $async.Future<$0.SetExternalCapabilityDecisionResponse>
      setExternalCapabilityDecision($grpc.ServiceCall call,
          $0.SetExternalCapabilityDecisionRequest request);

  $async.Future<$0.ReadPluginAssetChunkResponse> readPluginAssetChunk_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadPluginAssetChunkRequest> $request) async {
    return readPluginAssetChunk($call, await $request);
  }

  $async.Future<$0.ReadPluginAssetChunkResponse> readPluginAssetChunk(
      $grpc.ServiceCall call, $0.ReadPluginAssetChunkRequest request);

  $async.Future<$0.ReportPluginWindowStateResponse> reportPluginWindowState_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReportPluginWindowStateRequest> $request) async {
    return reportPluginWindowState($call, await $request);
  }

  $async.Future<$0.ReportPluginWindowStateResponse> reportPluginWindowState(
      $grpc.ServiceCall call, $0.ReportPluginWindowStateRequest request);

  $async.Future<$0.EvaluatePluginActivationsResponse>
      evaluatePluginActivations_Pre($grpc.ServiceCall $call,
          $async.Future<$0.EvaluatePluginActivationsRequest> $request) async {
    return evaluatePluginActivations($call, await $request);
  }

  $async.Future<$0.EvaluatePluginActivationsResponse> evaluatePluginActivations(
      $grpc.ServiceCall call, $0.EvaluatePluginActivationsRequest request);
}
