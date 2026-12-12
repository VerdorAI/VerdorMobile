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
}
