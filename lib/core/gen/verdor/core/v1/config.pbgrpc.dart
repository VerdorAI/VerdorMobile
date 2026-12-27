// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/config.proto.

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

import 'config.pb.dart' as $0;

export 'config.pb.dart';

/// ConfigService manages non-secret settings, model catalog, redacted auth status, MCP and diagnostics.
@$pb.GrpcServiceName('verdor.core.v1.ConfigService')
class ConfigServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ConfigServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetConfigSummaryResponse> getConfigSummary(
    $0.GetConfigSummaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getConfigSummary, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateSettingsResponse> updateSettings(
    $0.UpdateSettingsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateSettings, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertModelProviderResponse> upsertModelProvider(
    $0.UpsertModelProviderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertModelProvider, request, options: options);
  }

  $grpc.ResponseFuture<$0.SetProviderAuthResponse> setProviderAuth(
    $0.SetProviderAuthRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setProviderAuth, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteProviderAuthResponse> deleteProviderAuth(
    $0.DeleteProviderAuthRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteProviderAuth, request, options: options);
  }

  $grpc.ResponseFuture<$0.TestProviderConnectionResponse>
      testProviderConnection(
    $0.TestProviderConnectionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$testProviderConnection, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.ListMcpServersResponse> listMcpServers(
    $0.ListMcpServersRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listMcpServers, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertMcpServerResponse> upsertMcpServer(
    $0.UpsertMcpServerRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertMcpServer, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteMcpServerResponse> deleteMcpServer(
    $0.DeleteMcpServerRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteMcpServer, request, options: options);
  }

  $grpc.ResponseFuture<$0.SetMcpServerEnabledResponse> setMcpServerEnabled(
    $0.SetMcpServerEnabledRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setMcpServerEnabled, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReconnectMcpServerResponse> reconnectMcpServer(
    $0.ReconnectMcpServerRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$reconnectMcpServer, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateHarnessConfigResponse> updateHarnessConfig(
    $0.UpdateHarnessConfigRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateHarnessConfig, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetIdentityResponse> getIdentity(
    $0.GetIdentityRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getIdentity, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetDiagnosticsResponse> getDiagnostics(
    $0.GetDiagnosticsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getDiagnostics, request, options: options);
  }

  $grpc.ResponseFuture<$0.ExportDiagnosticLogsResponse> exportDiagnosticLogs(
    $0.ExportDiagnosticLogsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$exportDiagnosticLogs, request, options: options);
  }

  $grpc.ResponseFuture<$0.ResolveModelMetadataResponse> resolveModelMetadata(
    $0.ResolveModelMetadataRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$resolveModelMetadata, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteModelProviderResponse> deleteModelProvider(
    $0.DeleteModelProviderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteModelProvider, request, options: options);
  }

  $grpc.ResponseFuture<$0.FetchProviderModelsResponse> fetchProviderModels(
    $0.FetchProviderModelsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$fetchProviderModels, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListProviderPresetsResponse> listProviderPresets(
    $0.ListProviderPresetsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listProviderPresets, request, options: options);
  }

  $grpc.ResponseFuture<$0.SetHubRelayConfigResponse> setHubRelayConfig(
    $0.SetHubRelayConfigRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setHubRelayConfig, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetHubRelayStatusResponse> getHubRelayStatus(
    $0.GetHubRelayStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getHubRelayStatus, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertCustomAcpProviderResponse>
      upsertCustomAcpProvider(
    $0.UpsertCustomAcpProviderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertCustomAcpProvider, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteCustomAcpProviderResponse>
      deleteCustomAcpProvider(
    $0.DeleteCustomAcpProviderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteCustomAcpProvider, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.TestCapabilityModelResponse> testCapabilityModel(
    $0.TestCapabilityModelRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$testCapabilityModel, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetPlatformAICapabilityStatusResponse>
      getPlatformAICapabilityStatus(
    $0.GetPlatformAICapabilityStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getPlatformAICapabilityStatus, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.ListHarnessAccountsResponse> listHarnessAccounts(
    $0.ListHarnessAccountsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listHarnessAccounts, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateHarnessAccountResponse> createHarnessAccount(
    $0.CreateHarnessAccountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createHarnessAccount, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateHarnessAccountResponse> updateHarnessAccount(
    $0.UpdateHarnessAccountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateHarnessAccount, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteHarnessAccountResponse> deleteHarnessAccount(
    $0.DeleteHarnessAccountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteHarnessAccount, request, options: options);
  }

  $grpc.ResponseFuture<$0.SetDefaultHarnessAccountResponse>
      setDefaultHarnessAccount(
    $0.SetDefaultHarnessAccountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setDefaultHarnessAccount, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.GetHarnessThirdPartyModelsResponse>
      getHarnessThirdPartyModels(
    $0.GetHarnessThirdPartyModelsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getHarnessThirdPartyModels, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.SaveHarnessThirdPartyModelsResponse>
      saveHarnessThirdPartyModels(
    $0.SaveHarnessThirdPartyModelsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$saveHarnessThirdPartyModels, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.SearchModelCatalogResponse> searchModelCatalog(
    $0.SearchModelCatalogRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$searchModelCatalog, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListModelRegistryOverviewResponse>
      listModelRegistryOverview(
    $0.ListModelRegistryOverviewRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listModelRegistryOverview, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.UpsertModelCatalogBindingResponse>
      upsertModelCatalogBinding(
    $0.UpsertModelCatalogBindingRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertModelCatalogBinding, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteModelCatalogBindingResponse>
      deleteModelCatalogBinding(
    $0.DeleteModelCatalogBindingRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteModelCatalogBinding, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DetectSystemProxyResponse> detectSystemProxy(
    $0.DetectSystemProxyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$detectSystemProxy, request, options: options);
  }

  $grpc.ResponseFuture<$0.TestNetworkProxyResponse> testNetworkProxy(
    $0.TestNetworkProxyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$testNetworkProxy, request, options: options);
  }

  // method descriptors

  static final _$getConfigSummary = $grpc.ClientMethod<
          $0.GetConfigSummaryRequest, $0.GetConfigSummaryResponse>(
      '/verdor.core.v1.ConfigService/GetConfigSummary',
      ($0.GetConfigSummaryRequest value) => value.writeToBuffer(),
      $0.GetConfigSummaryResponse.fromBuffer);
  static final _$updateSettings =
      $grpc.ClientMethod<$0.UpdateSettingsRequest, $0.UpdateSettingsResponse>(
          '/verdor.core.v1.ConfigService/UpdateSettings',
          ($0.UpdateSettingsRequest value) => value.writeToBuffer(),
          $0.UpdateSettingsResponse.fromBuffer);
  static final _$upsertModelProvider = $grpc.ClientMethod<
          $0.UpsertModelProviderRequest, $0.UpsertModelProviderResponse>(
      '/verdor.core.v1.ConfigService/UpsertModelProvider',
      ($0.UpsertModelProviderRequest value) => value.writeToBuffer(),
      $0.UpsertModelProviderResponse.fromBuffer);
  static final _$setProviderAuth =
      $grpc.ClientMethod<$0.SetProviderAuthRequest, $0.SetProviderAuthResponse>(
          '/verdor.core.v1.ConfigService/SetProviderAuth',
          ($0.SetProviderAuthRequest value) => value.writeToBuffer(),
          $0.SetProviderAuthResponse.fromBuffer);
  static final _$deleteProviderAuth = $grpc.ClientMethod<
          $0.DeleteProviderAuthRequest, $0.DeleteProviderAuthResponse>(
      '/verdor.core.v1.ConfigService/DeleteProviderAuth',
      ($0.DeleteProviderAuthRequest value) => value.writeToBuffer(),
      $0.DeleteProviderAuthResponse.fromBuffer);
  static final _$testProviderConnection = $grpc.ClientMethod<
          $0.TestProviderConnectionRequest, $0.TestProviderConnectionResponse>(
      '/verdor.core.v1.ConfigService/TestProviderConnection',
      ($0.TestProviderConnectionRequest value) => value.writeToBuffer(),
      $0.TestProviderConnectionResponse.fromBuffer);
  static final _$listMcpServers =
      $grpc.ClientMethod<$0.ListMcpServersRequest, $0.ListMcpServersResponse>(
          '/verdor.core.v1.ConfigService/ListMcpServers',
          ($0.ListMcpServersRequest value) => value.writeToBuffer(),
          $0.ListMcpServersResponse.fromBuffer);
  static final _$upsertMcpServer =
      $grpc.ClientMethod<$0.UpsertMcpServerRequest, $0.UpsertMcpServerResponse>(
          '/verdor.core.v1.ConfigService/UpsertMcpServer',
          ($0.UpsertMcpServerRequest value) => value.writeToBuffer(),
          $0.UpsertMcpServerResponse.fromBuffer);
  static final _$deleteMcpServer =
      $grpc.ClientMethod<$0.DeleteMcpServerRequest, $0.DeleteMcpServerResponse>(
          '/verdor.core.v1.ConfigService/DeleteMcpServer',
          ($0.DeleteMcpServerRequest value) => value.writeToBuffer(),
          $0.DeleteMcpServerResponse.fromBuffer);
  static final _$setMcpServerEnabled = $grpc.ClientMethod<
          $0.SetMcpServerEnabledRequest, $0.SetMcpServerEnabledResponse>(
      '/verdor.core.v1.ConfigService/SetMcpServerEnabled',
      ($0.SetMcpServerEnabledRequest value) => value.writeToBuffer(),
      $0.SetMcpServerEnabledResponse.fromBuffer);
  static final _$reconnectMcpServer = $grpc.ClientMethod<
          $0.ReconnectMcpServerRequest, $0.ReconnectMcpServerResponse>(
      '/verdor.core.v1.ConfigService/ReconnectMcpServer',
      ($0.ReconnectMcpServerRequest value) => value.writeToBuffer(),
      $0.ReconnectMcpServerResponse.fromBuffer);
  static final _$updateHarnessConfig = $grpc.ClientMethod<
          $0.UpdateHarnessConfigRequest, $0.UpdateHarnessConfigResponse>(
      '/verdor.core.v1.ConfigService/UpdateHarnessConfig',
      ($0.UpdateHarnessConfigRequest value) => value.writeToBuffer(),
      $0.UpdateHarnessConfigResponse.fromBuffer);
  static final _$getIdentity =
      $grpc.ClientMethod<$0.GetIdentityRequest, $0.GetIdentityResponse>(
          '/verdor.core.v1.ConfigService/GetIdentity',
          ($0.GetIdentityRequest value) => value.writeToBuffer(),
          $0.GetIdentityResponse.fromBuffer);
  static final _$getDiagnostics =
      $grpc.ClientMethod<$0.GetDiagnosticsRequest, $0.GetDiagnosticsResponse>(
          '/verdor.core.v1.ConfigService/GetDiagnostics',
          ($0.GetDiagnosticsRequest value) => value.writeToBuffer(),
          $0.GetDiagnosticsResponse.fromBuffer);
  static final _$exportDiagnosticLogs = $grpc.ClientMethod<
          $0.ExportDiagnosticLogsRequest, $0.ExportDiagnosticLogsResponse>(
      '/verdor.core.v1.ConfigService/ExportDiagnosticLogs',
      ($0.ExportDiagnosticLogsRequest value) => value.writeToBuffer(),
      $0.ExportDiagnosticLogsResponse.fromBuffer);
  static final _$resolveModelMetadata = $grpc.ClientMethod<
          $0.ResolveModelMetadataRequest, $0.ResolveModelMetadataResponse>(
      '/verdor.core.v1.ConfigService/ResolveModelMetadata',
      ($0.ResolveModelMetadataRequest value) => value.writeToBuffer(),
      $0.ResolveModelMetadataResponse.fromBuffer);
  static final _$deleteModelProvider = $grpc.ClientMethod<
          $0.DeleteModelProviderRequest, $0.DeleteModelProviderResponse>(
      '/verdor.core.v1.ConfigService/DeleteModelProvider',
      ($0.DeleteModelProviderRequest value) => value.writeToBuffer(),
      $0.DeleteModelProviderResponse.fromBuffer);
  static final _$fetchProviderModels = $grpc.ClientMethod<
          $0.FetchProviderModelsRequest, $0.FetchProviderModelsResponse>(
      '/verdor.core.v1.ConfigService/FetchProviderModels',
      ($0.FetchProviderModelsRequest value) => value.writeToBuffer(),
      $0.FetchProviderModelsResponse.fromBuffer);
  static final _$listProviderPresets = $grpc.ClientMethod<
          $0.ListProviderPresetsRequest, $0.ListProviderPresetsResponse>(
      '/verdor.core.v1.ConfigService/ListProviderPresets',
      ($0.ListProviderPresetsRequest value) => value.writeToBuffer(),
      $0.ListProviderPresetsResponse.fromBuffer);
  static final _$setHubRelayConfig = $grpc.ClientMethod<
          $0.SetHubRelayConfigRequest, $0.SetHubRelayConfigResponse>(
      '/verdor.core.v1.ConfigService/SetHubRelayConfig',
      ($0.SetHubRelayConfigRequest value) => value.writeToBuffer(),
      $0.SetHubRelayConfigResponse.fromBuffer);
  static final _$getHubRelayStatus = $grpc.ClientMethod<
          $0.GetHubRelayStatusRequest, $0.GetHubRelayStatusResponse>(
      '/verdor.core.v1.ConfigService/GetHubRelayStatus',
      ($0.GetHubRelayStatusRequest value) => value.writeToBuffer(),
      $0.GetHubRelayStatusResponse.fromBuffer);
  static final _$upsertCustomAcpProvider = $grpc.ClientMethod<
          $0.UpsertCustomAcpProviderRequest,
          $0.UpsertCustomAcpProviderResponse>(
      '/verdor.core.v1.ConfigService/UpsertCustomAcpProvider',
      ($0.UpsertCustomAcpProviderRequest value) => value.writeToBuffer(),
      $0.UpsertCustomAcpProviderResponse.fromBuffer);
  static final _$deleteCustomAcpProvider = $grpc.ClientMethod<
          $0.DeleteCustomAcpProviderRequest,
          $0.DeleteCustomAcpProviderResponse>(
      '/verdor.core.v1.ConfigService/DeleteCustomAcpProvider',
      ($0.DeleteCustomAcpProviderRequest value) => value.writeToBuffer(),
      $0.DeleteCustomAcpProviderResponse.fromBuffer);
  static final _$testCapabilityModel = $grpc.ClientMethod<
          $0.TestCapabilityModelRequest, $0.TestCapabilityModelResponse>(
      '/verdor.core.v1.ConfigService/TestCapabilityModel',
      ($0.TestCapabilityModelRequest value) => value.writeToBuffer(),
      $0.TestCapabilityModelResponse.fromBuffer);
  static final _$getPlatformAICapabilityStatus = $grpc.ClientMethod<
          $0.GetPlatformAICapabilityStatusRequest,
          $0.GetPlatformAICapabilityStatusResponse>(
      '/verdor.core.v1.ConfigService/GetPlatformAICapabilityStatus',
      ($0.GetPlatformAICapabilityStatusRequest value) => value.writeToBuffer(),
      $0.GetPlatformAICapabilityStatusResponse.fromBuffer);
  static final _$listHarnessAccounts = $grpc.ClientMethod<
          $0.ListHarnessAccountsRequest, $0.ListHarnessAccountsResponse>(
      '/verdor.core.v1.ConfigService/ListHarnessAccounts',
      ($0.ListHarnessAccountsRequest value) => value.writeToBuffer(),
      $0.ListHarnessAccountsResponse.fromBuffer);
  static final _$createHarnessAccount = $grpc.ClientMethod<
          $0.CreateHarnessAccountRequest, $0.CreateHarnessAccountResponse>(
      '/verdor.core.v1.ConfigService/CreateHarnessAccount',
      ($0.CreateHarnessAccountRequest value) => value.writeToBuffer(),
      $0.CreateHarnessAccountResponse.fromBuffer);
  static final _$updateHarnessAccount = $grpc.ClientMethod<
          $0.UpdateHarnessAccountRequest, $0.UpdateHarnessAccountResponse>(
      '/verdor.core.v1.ConfigService/UpdateHarnessAccount',
      ($0.UpdateHarnessAccountRequest value) => value.writeToBuffer(),
      $0.UpdateHarnessAccountResponse.fromBuffer);
  static final _$deleteHarnessAccount = $grpc.ClientMethod<
          $0.DeleteHarnessAccountRequest, $0.DeleteHarnessAccountResponse>(
      '/verdor.core.v1.ConfigService/DeleteHarnessAccount',
      ($0.DeleteHarnessAccountRequest value) => value.writeToBuffer(),
      $0.DeleteHarnessAccountResponse.fromBuffer);
  static final _$setDefaultHarnessAccount = $grpc.ClientMethod<
          $0.SetDefaultHarnessAccountRequest,
          $0.SetDefaultHarnessAccountResponse>(
      '/verdor.core.v1.ConfigService/SetDefaultHarnessAccount',
      ($0.SetDefaultHarnessAccountRequest value) => value.writeToBuffer(),
      $0.SetDefaultHarnessAccountResponse.fromBuffer);
  static final _$getHarnessThirdPartyModels = $grpc.ClientMethod<
          $0.GetHarnessThirdPartyModelsRequest,
          $0.GetHarnessThirdPartyModelsResponse>(
      '/verdor.core.v1.ConfigService/GetHarnessThirdPartyModels',
      ($0.GetHarnessThirdPartyModelsRequest value) => value.writeToBuffer(),
      $0.GetHarnessThirdPartyModelsResponse.fromBuffer);
  static final _$saveHarnessThirdPartyModels = $grpc.ClientMethod<
          $0.SaveHarnessThirdPartyModelsRequest,
          $0.SaveHarnessThirdPartyModelsResponse>(
      '/verdor.core.v1.ConfigService/SaveHarnessThirdPartyModels',
      ($0.SaveHarnessThirdPartyModelsRequest value) => value.writeToBuffer(),
      $0.SaveHarnessThirdPartyModelsResponse.fromBuffer);
  static final _$searchModelCatalog = $grpc.ClientMethod<
          $0.SearchModelCatalogRequest, $0.SearchModelCatalogResponse>(
      '/verdor.core.v1.ConfigService/SearchModelCatalog',
      ($0.SearchModelCatalogRequest value) => value.writeToBuffer(),
      $0.SearchModelCatalogResponse.fromBuffer);
  static final _$listModelRegistryOverview = $grpc.ClientMethod<
          $0.ListModelRegistryOverviewRequest,
          $0.ListModelRegistryOverviewResponse>(
      '/verdor.core.v1.ConfigService/ListModelRegistryOverview',
      ($0.ListModelRegistryOverviewRequest value) => value.writeToBuffer(),
      $0.ListModelRegistryOverviewResponse.fromBuffer);
  static final _$upsertModelCatalogBinding = $grpc.ClientMethod<
          $0.UpsertModelCatalogBindingRequest,
          $0.UpsertModelCatalogBindingResponse>(
      '/verdor.core.v1.ConfigService/UpsertModelCatalogBinding',
      ($0.UpsertModelCatalogBindingRequest value) => value.writeToBuffer(),
      $0.UpsertModelCatalogBindingResponse.fromBuffer);
  static final _$deleteModelCatalogBinding = $grpc.ClientMethod<
          $0.DeleteModelCatalogBindingRequest,
          $0.DeleteModelCatalogBindingResponse>(
      '/verdor.core.v1.ConfigService/DeleteModelCatalogBinding',
      ($0.DeleteModelCatalogBindingRequest value) => value.writeToBuffer(),
      $0.DeleteModelCatalogBindingResponse.fromBuffer);
  static final _$detectSystemProxy = $grpc.ClientMethod<
          $0.DetectSystemProxyRequest, $0.DetectSystemProxyResponse>(
      '/verdor.core.v1.ConfigService/DetectSystemProxy',
      ($0.DetectSystemProxyRequest value) => value.writeToBuffer(),
      $0.DetectSystemProxyResponse.fromBuffer);
  static final _$testNetworkProxy = $grpc.ClientMethod<
          $0.TestNetworkProxyRequest, $0.TestNetworkProxyResponse>(
      '/verdor.core.v1.ConfigService/TestNetworkProxy',
      ($0.TestNetworkProxyRequest value) => value.writeToBuffer(),
      $0.TestNetworkProxyResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.ConfigService')
abstract class ConfigServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.ConfigService';

  ConfigServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.GetConfigSummaryRequest,
            $0.GetConfigSummaryResponse>(
        'GetConfigSummary',
        getConfigSummary_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetConfigSummaryRequest.fromBuffer(value),
        ($0.GetConfigSummaryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateSettingsRequest,
            $0.UpdateSettingsResponse>(
        'UpdateSettings',
        updateSettings_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateSettingsRequest.fromBuffer(value),
        ($0.UpdateSettingsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertModelProviderRequest,
            $0.UpsertModelProviderResponse>(
        'UpsertModelProvider',
        upsertModelProvider_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertModelProviderRequest.fromBuffer(value),
        ($0.UpsertModelProviderResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetProviderAuthRequest,
            $0.SetProviderAuthResponse>(
        'SetProviderAuth',
        setProviderAuth_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetProviderAuthRequest.fromBuffer(value),
        ($0.SetProviderAuthResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteProviderAuthRequest,
            $0.DeleteProviderAuthResponse>(
        'DeleteProviderAuth',
        deleteProviderAuth_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteProviderAuthRequest.fromBuffer(value),
        ($0.DeleteProviderAuthResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TestProviderConnectionRequest,
            $0.TestProviderConnectionResponse>(
        'TestProviderConnection',
        testProviderConnection_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TestProviderConnectionRequest.fromBuffer(value),
        ($0.TestProviderConnectionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListMcpServersRequest,
            $0.ListMcpServersResponse>(
        'ListMcpServers',
        listMcpServers_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListMcpServersRequest.fromBuffer(value),
        ($0.ListMcpServersResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertMcpServerRequest,
            $0.UpsertMcpServerResponse>(
        'UpsertMcpServer',
        upsertMcpServer_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertMcpServerRequest.fromBuffer(value),
        ($0.UpsertMcpServerResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteMcpServerRequest,
            $0.DeleteMcpServerResponse>(
        'DeleteMcpServer',
        deleteMcpServer_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteMcpServerRequest.fromBuffer(value),
        ($0.DeleteMcpServerResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetMcpServerEnabledRequest,
            $0.SetMcpServerEnabledResponse>(
        'SetMcpServerEnabled',
        setMcpServerEnabled_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetMcpServerEnabledRequest.fromBuffer(value),
        ($0.SetMcpServerEnabledResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReconnectMcpServerRequest,
            $0.ReconnectMcpServerResponse>(
        'ReconnectMcpServer',
        reconnectMcpServer_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReconnectMcpServerRequest.fromBuffer(value),
        ($0.ReconnectMcpServerResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateHarnessConfigRequest,
            $0.UpdateHarnessConfigResponse>(
        'UpdateHarnessConfig',
        updateHarnessConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateHarnessConfigRequest.fromBuffer(value),
        ($0.UpdateHarnessConfigResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetIdentityRequest, $0.GetIdentityResponse>(
            'GetIdentity',
            getIdentity_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetIdentityRequest.fromBuffer(value),
            ($0.GetIdentityResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetDiagnosticsRequest,
            $0.GetDiagnosticsResponse>(
        'GetDiagnostics',
        getDiagnostics_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetDiagnosticsRequest.fromBuffer(value),
        ($0.GetDiagnosticsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ExportDiagnosticLogsRequest,
            $0.ExportDiagnosticLogsResponse>(
        'ExportDiagnosticLogs',
        exportDiagnosticLogs_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ExportDiagnosticLogsRequest.fromBuffer(value),
        ($0.ExportDiagnosticLogsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ResolveModelMetadataRequest,
            $0.ResolveModelMetadataResponse>(
        'ResolveModelMetadata',
        resolveModelMetadata_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ResolveModelMetadataRequest.fromBuffer(value),
        ($0.ResolveModelMetadataResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteModelProviderRequest,
            $0.DeleteModelProviderResponse>(
        'DeleteModelProvider',
        deleteModelProvider_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteModelProviderRequest.fromBuffer(value),
        ($0.DeleteModelProviderResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.FetchProviderModelsRequest,
            $0.FetchProviderModelsResponse>(
        'FetchProviderModels',
        fetchProviderModels_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.FetchProviderModelsRequest.fromBuffer(value),
        ($0.FetchProviderModelsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListProviderPresetsRequest,
            $0.ListProviderPresetsResponse>(
        'ListProviderPresets',
        listProviderPresets_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListProviderPresetsRequest.fromBuffer(value),
        ($0.ListProviderPresetsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetHubRelayConfigRequest,
            $0.SetHubRelayConfigResponse>(
        'SetHubRelayConfig',
        setHubRelayConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetHubRelayConfigRequest.fromBuffer(value),
        ($0.SetHubRelayConfigResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetHubRelayStatusRequest,
            $0.GetHubRelayStatusResponse>(
        'GetHubRelayStatus',
        getHubRelayStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetHubRelayStatusRequest.fromBuffer(value),
        ($0.GetHubRelayStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertCustomAcpProviderRequest,
            $0.UpsertCustomAcpProviderResponse>(
        'UpsertCustomAcpProvider',
        upsertCustomAcpProvider_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertCustomAcpProviderRequest.fromBuffer(value),
        ($0.UpsertCustomAcpProviderResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteCustomAcpProviderRequest,
            $0.DeleteCustomAcpProviderResponse>(
        'DeleteCustomAcpProvider',
        deleteCustomAcpProvider_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteCustomAcpProviderRequest.fromBuffer(value),
        ($0.DeleteCustomAcpProviderResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TestCapabilityModelRequest,
            $0.TestCapabilityModelResponse>(
        'TestCapabilityModel',
        testCapabilityModel_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TestCapabilityModelRequest.fromBuffer(value),
        ($0.TestCapabilityModelResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetPlatformAICapabilityStatusRequest,
            $0.GetPlatformAICapabilityStatusResponse>(
        'GetPlatformAICapabilityStatus',
        getPlatformAICapabilityStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetPlatformAICapabilityStatusRequest.fromBuffer(value),
        ($0.GetPlatformAICapabilityStatusResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListHarnessAccountsRequest,
            $0.ListHarnessAccountsResponse>(
        'ListHarnessAccounts',
        listHarnessAccounts_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListHarnessAccountsRequest.fromBuffer(value),
        ($0.ListHarnessAccountsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateHarnessAccountRequest,
            $0.CreateHarnessAccountResponse>(
        'CreateHarnessAccount',
        createHarnessAccount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateHarnessAccountRequest.fromBuffer(value),
        ($0.CreateHarnessAccountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateHarnessAccountRequest,
            $0.UpdateHarnessAccountResponse>(
        'UpdateHarnessAccount',
        updateHarnessAccount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateHarnessAccountRequest.fromBuffer(value),
        ($0.UpdateHarnessAccountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteHarnessAccountRequest,
            $0.DeleteHarnessAccountResponse>(
        'DeleteHarnessAccount',
        deleteHarnessAccount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteHarnessAccountRequest.fromBuffer(value),
        ($0.DeleteHarnessAccountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetDefaultHarnessAccountRequest,
            $0.SetDefaultHarnessAccountResponse>(
        'SetDefaultHarnessAccount',
        setDefaultHarnessAccount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetDefaultHarnessAccountRequest.fromBuffer(value),
        ($0.SetDefaultHarnessAccountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetHarnessThirdPartyModelsRequest,
            $0.GetHarnessThirdPartyModelsResponse>(
        'GetHarnessThirdPartyModels',
        getHarnessThirdPartyModels_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetHarnessThirdPartyModelsRequest.fromBuffer(value),
        ($0.GetHarnessThirdPartyModelsResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SaveHarnessThirdPartyModelsRequest,
            $0.SaveHarnessThirdPartyModelsResponse>(
        'SaveHarnessThirdPartyModels',
        saveHarnessThirdPartyModels_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SaveHarnessThirdPartyModelsRequest.fromBuffer(value),
        ($0.SaveHarnessThirdPartyModelsResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SearchModelCatalogRequest,
            $0.SearchModelCatalogResponse>(
        'SearchModelCatalog',
        searchModelCatalog_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SearchModelCatalogRequest.fromBuffer(value),
        ($0.SearchModelCatalogResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListModelRegistryOverviewRequest,
            $0.ListModelRegistryOverviewResponse>(
        'ListModelRegistryOverview',
        listModelRegistryOverview_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListModelRegistryOverviewRequest.fromBuffer(value),
        ($0.ListModelRegistryOverviewResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertModelCatalogBindingRequest,
            $0.UpsertModelCatalogBindingResponse>(
        'UpsertModelCatalogBinding',
        upsertModelCatalogBinding_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertModelCatalogBindingRequest.fromBuffer(value),
        ($0.UpsertModelCatalogBindingResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteModelCatalogBindingRequest,
            $0.DeleteModelCatalogBindingResponse>(
        'DeleteModelCatalogBinding',
        deleteModelCatalogBinding_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteModelCatalogBindingRequest.fromBuffer(value),
        ($0.DeleteModelCatalogBindingResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DetectSystemProxyRequest,
            $0.DetectSystemProxyResponse>(
        'DetectSystemProxy',
        detectSystemProxy_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DetectSystemProxyRequest.fromBuffer(value),
        ($0.DetectSystemProxyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TestNetworkProxyRequest,
            $0.TestNetworkProxyResponse>(
        'TestNetworkProxy',
        testNetworkProxy_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TestNetworkProxyRequest.fromBuffer(value),
        ($0.TestNetworkProxyResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetConfigSummaryResponse> getConfigSummary_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetConfigSummaryRequest> $request) async {
    return getConfigSummary($call, await $request);
  }

  $async.Future<$0.GetConfigSummaryResponse> getConfigSummary(
      $grpc.ServiceCall call, $0.GetConfigSummaryRequest request);

  $async.Future<$0.UpdateSettingsResponse> updateSettings_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateSettingsRequest> $request) async {
    return updateSettings($call, await $request);
  }

  $async.Future<$0.UpdateSettingsResponse> updateSettings(
      $grpc.ServiceCall call, $0.UpdateSettingsRequest request);

  $async.Future<$0.UpsertModelProviderResponse> upsertModelProvider_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertModelProviderRequest> $request) async {
    return upsertModelProvider($call, await $request);
  }

  $async.Future<$0.UpsertModelProviderResponse> upsertModelProvider(
      $grpc.ServiceCall call, $0.UpsertModelProviderRequest request);

  $async.Future<$0.SetProviderAuthResponse> setProviderAuth_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetProviderAuthRequest> $request) async {
    return setProviderAuth($call, await $request);
  }

  $async.Future<$0.SetProviderAuthResponse> setProviderAuth(
      $grpc.ServiceCall call, $0.SetProviderAuthRequest request);

  $async.Future<$0.DeleteProviderAuthResponse> deleteProviderAuth_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteProviderAuthRequest> $request) async {
    return deleteProviderAuth($call, await $request);
  }

  $async.Future<$0.DeleteProviderAuthResponse> deleteProviderAuth(
      $grpc.ServiceCall call, $0.DeleteProviderAuthRequest request);

  $async.Future<$0.TestProviderConnectionResponse> testProviderConnection_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TestProviderConnectionRequest> $request) async {
    return testProviderConnection($call, await $request);
  }

  $async.Future<$0.TestProviderConnectionResponse> testProviderConnection(
      $grpc.ServiceCall call, $0.TestProviderConnectionRequest request);

  $async.Future<$0.ListMcpServersResponse> listMcpServers_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListMcpServersRequest> $request) async {
    return listMcpServers($call, await $request);
  }

  $async.Future<$0.ListMcpServersResponse> listMcpServers(
      $grpc.ServiceCall call, $0.ListMcpServersRequest request);

  $async.Future<$0.UpsertMcpServerResponse> upsertMcpServer_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertMcpServerRequest> $request) async {
    return upsertMcpServer($call, await $request);
  }

  $async.Future<$0.UpsertMcpServerResponse> upsertMcpServer(
      $grpc.ServiceCall call, $0.UpsertMcpServerRequest request);

  $async.Future<$0.DeleteMcpServerResponse> deleteMcpServer_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteMcpServerRequest> $request) async {
    return deleteMcpServer($call, await $request);
  }

  $async.Future<$0.DeleteMcpServerResponse> deleteMcpServer(
      $grpc.ServiceCall call, $0.DeleteMcpServerRequest request);

  $async.Future<$0.SetMcpServerEnabledResponse> setMcpServerEnabled_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetMcpServerEnabledRequest> $request) async {
    return setMcpServerEnabled($call, await $request);
  }

  $async.Future<$0.SetMcpServerEnabledResponse> setMcpServerEnabled(
      $grpc.ServiceCall call, $0.SetMcpServerEnabledRequest request);

  $async.Future<$0.ReconnectMcpServerResponse> reconnectMcpServer_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReconnectMcpServerRequest> $request) async {
    return reconnectMcpServer($call, await $request);
  }

  $async.Future<$0.ReconnectMcpServerResponse> reconnectMcpServer(
      $grpc.ServiceCall call, $0.ReconnectMcpServerRequest request);

  $async.Future<$0.UpdateHarnessConfigResponse> updateHarnessConfig_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateHarnessConfigRequest> $request) async {
    return updateHarnessConfig($call, await $request);
  }

  $async.Future<$0.UpdateHarnessConfigResponse> updateHarnessConfig(
      $grpc.ServiceCall call, $0.UpdateHarnessConfigRequest request);

  $async.Future<$0.GetIdentityResponse> getIdentity_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetIdentityRequest> $request) async {
    return getIdentity($call, await $request);
  }

  $async.Future<$0.GetIdentityResponse> getIdentity(
      $grpc.ServiceCall call, $0.GetIdentityRequest request);

  $async.Future<$0.GetDiagnosticsResponse> getDiagnostics_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetDiagnosticsRequest> $request) async {
    return getDiagnostics($call, await $request);
  }

  $async.Future<$0.GetDiagnosticsResponse> getDiagnostics(
      $grpc.ServiceCall call, $0.GetDiagnosticsRequest request);

  $async.Future<$0.ExportDiagnosticLogsResponse> exportDiagnosticLogs_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ExportDiagnosticLogsRequest> $request) async {
    return exportDiagnosticLogs($call, await $request);
  }

  $async.Future<$0.ExportDiagnosticLogsResponse> exportDiagnosticLogs(
      $grpc.ServiceCall call, $0.ExportDiagnosticLogsRequest request);

  $async.Future<$0.ResolveModelMetadataResponse> resolveModelMetadata_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ResolveModelMetadataRequest> $request) async {
    return resolveModelMetadata($call, await $request);
  }

  $async.Future<$0.ResolveModelMetadataResponse> resolveModelMetadata(
      $grpc.ServiceCall call, $0.ResolveModelMetadataRequest request);

  $async.Future<$0.DeleteModelProviderResponse> deleteModelProvider_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteModelProviderRequest> $request) async {
    return deleteModelProvider($call, await $request);
  }

  $async.Future<$0.DeleteModelProviderResponse> deleteModelProvider(
      $grpc.ServiceCall call, $0.DeleteModelProviderRequest request);

  $async.Future<$0.FetchProviderModelsResponse> fetchProviderModels_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.FetchProviderModelsRequest> $request) async {
    return fetchProviderModels($call, await $request);
  }

  $async.Future<$0.FetchProviderModelsResponse> fetchProviderModels(
      $grpc.ServiceCall call, $0.FetchProviderModelsRequest request);

  $async.Future<$0.ListProviderPresetsResponse> listProviderPresets_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListProviderPresetsRequest> $request) async {
    return listProviderPresets($call, await $request);
  }

  $async.Future<$0.ListProviderPresetsResponse> listProviderPresets(
      $grpc.ServiceCall call, $0.ListProviderPresetsRequest request);

  $async.Future<$0.SetHubRelayConfigResponse> setHubRelayConfig_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetHubRelayConfigRequest> $request) async {
    return setHubRelayConfig($call, await $request);
  }

  $async.Future<$0.SetHubRelayConfigResponse> setHubRelayConfig(
      $grpc.ServiceCall call, $0.SetHubRelayConfigRequest request);

  $async.Future<$0.GetHubRelayStatusResponse> getHubRelayStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetHubRelayStatusRequest> $request) async {
    return getHubRelayStatus($call, await $request);
  }

  $async.Future<$0.GetHubRelayStatusResponse> getHubRelayStatus(
      $grpc.ServiceCall call, $0.GetHubRelayStatusRequest request);

  $async.Future<$0.UpsertCustomAcpProviderResponse> upsertCustomAcpProvider_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertCustomAcpProviderRequest> $request) async {
    return upsertCustomAcpProvider($call, await $request);
  }

  $async.Future<$0.UpsertCustomAcpProviderResponse> upsertCustomAcpProvider(
      $grpc.ServiceCall call, $0.UpsertCustomAcpProviderRequest request);

  $async.Future<$0.DeleteCustomAcpProviderResponse> deleteCustomAcpProvider_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteCustomAcpProviderRequest> $request) async {
    return deleteCustomAcpProvider($call, await $request);
  }

  $async.Future<$0.DeleteCustomAcpProviderResponse> deleteCustomAcpProvider(
      $grpc.ServiceCall call, $0.DeleteCustomAcpProviderRequest request);

  $async.Future<$0.TestCapabilityModelResponse> testCapabilityModel_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TestCapabilityModelRequest> $request) async {
    return testCapabilityModel($call, await $request);
  }

  $async.Future<$0.TestCapabilityModelResponse> testCapabilityModel(
      $grpc.ServiceCall call, $0.TestCapabilityModelRequest request);

  $async.Future<$0.GetPlatformAICapabilityStatusResponse>
      getPlatformAICapabilityStatus_Pre(
          $grpc.ServiceCall $call,
          $async.Future<$0.GetPlatformAICapabilityStatusRequest>
              $request) async {
    return getPlatformAICapabilityStatus($call, await $request);
  }

  $async.Future<$0.GetPlatformAICapabilityStatusResponse>
      getPlatformAICapabilityStatus($grpc.ServiceCall call,
          $0.GetPlatformAICapabilityStatusRequest request);

  $async.Future<$0.ListHarnessAccountsResponse> listHarnessAccounts_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListHarnessAccountsRequest> $request) async {
    return listHarnessAccounts($call, await $request);
  }

  $async.Future<$0.ListHarnessAccountsResponse> listHarnessAccounts(
      $grpc.ServiceCall call, $0.ListHarnessAccountsRequest request);

  $async.Future<$0.CreateHarnessAccountResponse> createHarnessAccount_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateHarnessAccountRequest> $request) async {
    return createHarnessAccount($call, await $request);
  }

  $async.Future<$0.CreateHarnessAccountResponse> createHarnessAccount(
      $grpc.ServiceCall call, $0.CreateHarnessAccountRequest request);

  $async.Future<$0.UpdateHarnessAccountResponse> updateHarnessAccount_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateHarnessAccountRequest> $request) async {
    return updateHarnessAccount($call, await $request);
  }

  $async.Future<$0.UpdateHarnessAccountResponse> updateHarnessAccount(
      $grpc.ServiceCall call, $0.UpdateHarnessAccountRequest request);

  $async.Future<$0.DeleteHarnessAccountResponse> deleteHarnessAccount_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteHarnessAccountRequest> $request) async {
    return deleteHarnessAccount($call, await $request);
  }

  $async.Future<$0.DeleteHarnessAccountResponse> deleteHarnessAccount(
      $grpc.ServiceCall call, $0.DeleteHarnessAccountRequest request);

  $async.Future<$0.SetDefaultHarnessAccountResponse>
      setDefaultHarnessAccount_Pre($grpc.ServiceCall $call,
          $async.Future<$0.SetDefaultHarnessAccountRequest> $request) async {
    return setDefaultHarnessAccount($call, await $request);
  }

  $async.Future<$0.SetDefaultHarnessAccountResponse> setDefaultHarnessAccount(
      $grpc.ServiceCall call, $0.SetDefaultHarnessAccountRequest request);

  $async.Future<$0.GetHarnessThirdPartyModelsResponse>
      getHarnessThirdPartyModels_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetHarnessThirdPartyModelsRequest> $request) async {
    return getHarnessThirdPartyModels($call, await $request);
  }

  $async.Future<$0.GetHarnessThirdPartyModelsResponse>
      getHarnessThirdPartyModels(
          $grpc.ServiceCall call, $0.GetHarnessThirdPartyModelsRequest request);

  $async.Future<$0.SaveHarnessThirdPartyModelsResponse>
      saveHarnessThirdPartyModels_Pre($grpc.ServiceCall $call,
          $async.Future<$0.SaveHarnessThirdPartyModelsRequest> $request) async {
    return saveHarnessThirdPartyModels($call, await $request);
  }

  $async.Future<$0.SaveHarnessThirdPartyModelsResponse>
      saveHarnessThirdPartyModels($grpc.ServiceCall call,
          $0.SaveHarnessThirdPartyModelsRequest request);

  $async.Future<$0.SearchModelCatalogResponse> searchModelCatalog_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SearchModelCatalogRequest> $request) async {
    return searchModelCatalog($call, await $request);
  }

  $async.Future<$0.SearchModelCatalogResponse> searchModelCatalog(
      $grpc.ServiceCall call, $0.SearchModelCatalogRequest request);

  $async.Future<$0.ListModelRegistryOverviewResponse>
      listModelRegistryOverview_Pre($grpc.ServiceCall $call,
          $async.Future<$0.ListModelRegistryOverviewRequest> $request) async {
    return listModelRegistryOverview($call, await $request);
  }

  $async.Future<$0.ListModelRegistryOverviewResponse> listModelRegistryOverview(
      $grpc.ServiceCall call, $0.ListModelRegistryOverviewRequest request);

  $async.Future<$0.UpsertModelCatalogBindingResponse>
      upsertModelCatalogBinding_Pre($grpc.ServiceCall $call,
          $async.Future<$0.UpsertModelCatalogBindingRequest> $request) async {
    return upsertModelCatalogBinding($call, await $request);
  }

  $async.Future<$0.UpsertModelCatalogBindingResponse> upsertModelCatalogBinding(
      $grpc.ServiceCall call, $0.UpsertModelCatalogBindingRequest request);

  $async.Future<$0.DeleteModelCatalogBindingResponse>
      deleteModelCatalogBinding_Pre($grpc.ServiceCall $call,
          $async.Future<$0.DeleteModelCatalogBindingRequest> $request) async {
    return deleteModelCatalogBinding($call, await $request);
  }

  $async.Future<$0.DeleteModelCatalogBindingResponse> deleteModelCatalogBinding(
      $grpc.ServiceCall call, $0.DeleteModelCatalogBindingRequest request);

  $async.Future<$0.DetectSystemProxyResponse> detectSystemProxy_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DetectSystemProxyRequest> $request) async {
    return detectSystemProxy($call, await $request);
  }

  $async.Future<$0.DetectSystemProxyResponse> detectSystemProxy(
      $grpc.ServiceCall call, $0.DetectSystemProxyRequest request);

  $async.Future<$0.TestNetworkProxyResponse> testNetworkProxy_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TestNetworkProxyRequest> $request) async {
    return testNetworkProxy($call, await $request);
  }

  $async.Future<$0.TestNetworkProxyResponse> testNetworkProxy(
      $grpc.ServiceCall call, $0.TestNetworkProxyRequest request);
}
