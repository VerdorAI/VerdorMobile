// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/node.proto.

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

import 'node.pb.dart' as $0;

export 'node.pb.dart';

/// NodeService exposes daemon identity handshake and runtime harness discovery.
@$pb.GrpcServiceName('verdor.core.v1.NodeService')
class NodeServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  NodeServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.HandshakeResponse> handshake(
    $0.HandshakeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$handshake, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListHarnessesResponse> listHarnesses(
    $0.ListHarnessesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listHarnesses, request, options: options);
  }

  $grpc.ResponseFuture<$0.WarmupHarnessResponse> warmupHarness(
    $0.WarmupHarnessRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$warmupHarness, request, options: options);
  }

  $grpc.ResponseFuture<$0.CheckDaemonUpdateResponse> checkDaemonUpdate(
    $0.CheckDaemonUpdateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkDaemonUpdate, request, options: options);
  }

  $grpc.ResponseStream<$0.UpdateDaemonResponse> updateDaemon(
    $0.UpdateDaemonRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$updateDaemon, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseStream<$0.StartHarnessAuthResponse> startHarnessAuth(
    $0.StartHarnessAuthRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$startHarnessAuth, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.LogoutHarnessResponse> logoutHarness(
    $0.LogoutHarnessRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$logoutHarness, request, options: options);
  }

  $grpc.ResponseStream<$0.InstallHarnessResponse> installHarness(
    $0.InstallHarnessRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$installHarness, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.UninstallHarnessResponse> uninstallHarness(
    $0.UninstallHarnessRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$uninstallHarness, request, options: options);
  }

  $grpc.ResponseFuture<$0.CheckHarnessCatalogUpdatesResponse>
      checkHarnessCatalogUpdates(
    $0.CheckHarnessCatalogUpdatesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkHarnessCatalogUpdates, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.IssueDirectCredentialResponse> issueDirectCredential(
    $0.IssueDirectCredentialRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$issueDirectCredential, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListDirectCredentialsResponse> listDirectCredentials(
    $0.ListDirectCredentialsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listDirectCredentials, request, options: options);
  }

  $grpc.ResponseFuture<$0.RevokeDirectCredentialResponse>
      revokeDirectCredential(
    $0.RevokeDirectCredentialRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeDirectCredential, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.CreateDirectPairLinkResponse> createDirectPairLink(
    $0.CreateDirectPairLinkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createDirectPairLink, request, options: options);
  }

  /// GetRuntimeMonitorSnapshot 返回当前节点的单次只读运行时观测快照（design/0101）。
  $grpc.ResponseFuture<$0.GetRuntimeMonitorSnapshotResponse>
      getRuntimeMonitorSnapshot(
    $0.GetRuntimeMonitorSnapshotRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getRuntimeMonitorSnapshot, request,
        options: options);
  }

  /// WatchRuntimeMonitor 按客户端请求的采样周期持续推送只读运行时快照；客户端断开即刻停止采集（design/0101）。
  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.RuntimeMonitorSnapshot> watchRuntimeMonitor(
    $0.WatchRuntimeMonitorRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchRuntimeMonitor, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// SampleLocalClientProcesses 仅允许本机 UDS/Named Pipe 调用，严格限定在内核核验的调用方进程树内，
  /// 返回与宿主机任务管理器/活动监视器一致的原生内存与整机归一化 CPU% 只读采样（design/0101）。
  $grpc.ResponseFuture<$0.SampleLocalClientProcessesResponse>
      sampleLocalClientProcesses(
    $0.SampleLocalClientProcessesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sampleLocalClientProcesses, request,
        options: options);
  }

  // method descriptors

  static final _$handshake =
      $grpc.ClientMethod<$0.HandshakeRequest, $0.HandshakeResponse>(
          '/verdor.core.v1.NodeService/Handshake',
          ($0.HandshakeRequest value) => value.writeToBuffer(),
          $0.HandshakeResponse.fromBuffer);
  static final _$listHarnesses =
      $grpc.ClientMethod<$0.ListHarnessesRequest, $0.ListHarnessesResponse>(
          '/verdor.core.v1.NodeService/ListHarnesses',
          ($0.ListHarnessesRequest value) => value.writeToBuffer(),
          $0.ListHarnessesResponse.fromBuffer);
  static final _$warmupHarness =
      $grpc.ClientMethod<$0.WarmupHarnessRequest, $0.WarmupHarnessResponse>(
          '/verdor.core.v1.NodeService/WarmupHarness',
          ($0.WarmupHarnessRequest value) => value.writeToBuffer(),
          $0.WarmupHarnessResponse.fromBuffer);
  static final _$checkDaemonUpdate = $grpc.ClientMethod<
          $0.CheckDaemonUpdateRequest, $0.CheckDaemonUpdateResponse>(
      '/verdor.core.v1.NodeService/CheckDaemonUpdate',
      ($0.CheckDaemonUpdateRequest value) => value.writeToBuffer(),
      $0.CheckDaemonUpdateResponse.fromBuffer);
  static final _$updateDaemon =
      $grpc.ClientMethod<$0.UpdateDaemonRequest, $0.UpdateDaemonResponse>(
          '/verdor.core.v1.NodeService/UpdateDaemon',
          ($0.UpdateDaemonRequest value) => value.writeToBuffer(),
          $0.UpdateDaemonResponse.fromBuffer);
  static final _$startHarnessAuth = $grpc.ClientMethod<
          $0.StartHarnessAuthRequest, $0.StartHarnessAuthResponse>(
      '/verdor.core.v1.NodeService/StartHarnessAuth',
      ($0.StartHarnessAuthRequest value) => value.writeToBuffer(),
      $0.StartHarnessAuthResponse.fromBuffer);
  static final _$logoutHarness =
      $grpc.ClientMethod<$0.LogoutHarnessRequest, $0.LogoutHarnessResponse>(
          '/verdor.core.v1.NodeService/LogoutHarness',
          ($0.LogoutHarnessRequest value) => value.writeToBuffer(),
          $0.LogoutHarnessResponse.fromBuffer);
  static final _$installHarness =
      $grpc.ClientMethod<$0.InstallHarnessRequest, $0.InstallHarnessResponse>(
          '/verdor.core.v1.NodeService/InstallHarness',
          ($0.InstallHarnessRequest value) => value.writeToBuffer(),
          $0.InstallHarnessResponse.fromBuffer);
  static final _$uninstallHarness = $grpc.ClientMethod<
          $0.UninstallHarnessRequest, $0.UninstallHarnessResponse>(
      '/verdor.core.v1.NodeService/UninstallHarness',
      ($0.UninstallHarnessRequest value) => value.writeToBuffer(),
      $0.UninstallHarnessResponse.fromBuffer);
  static final _$checkHarnessCatalogUpdates = $grpc.ClientMethod<
          $0.CheckHarnessCatalogUpdatesRequest,
          $0.CheckHarnessCatalogUpdatesResponse>(
      '/verdor.core.v1.NodeService/CheckHarnessCatalogUpdates',
      ($0.CheckHarnessCatalogUpdatesRequest value) => value.writeToBuffer(),
      $0.CheckHarnessCatalogUpdatesResponse.fromBuffer);
  static final _$issueDirectCredential = $grpc.ClientMethod<
          $0.IssueDirectCredentialRequest, $0.IssueDirectCredentialResponse>(
      '/verdor.core.v1.NodeService/IssueDirectCredential',
      ($0.IssueDirectCredentialRequest value) => value.writeToBuffer(),
      $0.IssueDirectCredentialResponse.fromBuffer);
  static final _$listDirectCredentials = $grpc.ClientMethod<
          $0.ListDirectCredentialsRequest, $0.ListDirectCredentialsResponse>(
      '/verdor.core.v1.NodeService/ListDirectCredentials',
      ($0.ListDirectCredentialsRequest value) => value.writeToBuffer(),
      $0.ListDirectCredentialsResponse.fromBuffer);
  static final _$revokeDirectCredential = $grpc.ClientMethod<
          $0.RevokeDirectCredentialRequest, $0.RevokeDirectCredentialResponse>(
      '/verdor.core.v1.NodeService/RevokeDirectCredential',
      ($0.RevokeDirectCredentialRequest value) => value.writeToBuffer(),
      $0.RevokeDirectCredentialResponse.fromBuffer);
  static final _$createDirectPairLink = $grpc.ClientMethod<
          $0.CreateDirectPairLinkRequest, $0.CreateDirectPairLinkResponse>(
      '/verdor.core.v1.NodeService/CreateDirectPairLink',
      ($0.CreateDirectPairLinkRequest value) => value.writeToBuffer(),
      $0.CreateDirectPairLinkResponse.fromBuffer);
  static final _$getRuntimeMonitorSnapshot = $grpc.ClientMethod<
          $0.GetRuntimeMonitorSnapshotRequest,
          $0.GetRuntimeMonitorSnapshotResponse>(
      '/verdor.core.v1.NodeService/GetRuntimeMonitorSnapshot',
      ($0.GetRuntimeMonitorSnapshotRequest value) => value.writeToBuffer(),
      $0.GetRuntimeMonitorSnapshotResponse.fromBuffer);
  static final _$watchRuntimeMonitor = $grpc.ClientMethod<
          $0.WatchRuntimeMonitorRequest, $0.RuntimeMonitorSnapshot>(
      '/verdor.core.v1.NodeService/WatchRuntimeMonitor',
      ($0.WatchRuntimeMonitorRequest value) => value.writeToBuffer(),
      $0.RuntimeMonitorSnapshot.fromBuffer);
  static final _$sampleLocalClientProcesses = $grpc.ClientMethod<
          $0.SampleLocalClientProcessesRequest,
          $0.SampleLocalClientProcessesResponse>(
      '/verdor.core.v1.NodeService/SampleLocalClientProcesses',
      ($0.SampleLocalClientProcessesRequest value) => value.writeToBuffer(),
      $0.SampleLocalClientProcessesResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.NodeService')
abstract class NodeServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.NodeService';

  NodeServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.HandshakeRequest, $0.HandshakeResponse>(
        'Handshake',
        handshake_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.HandshakeRequest.fromBuffer(value),
        ($0.HandshakeResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListHarnessesRequest, $0.ListHarnessesResponse>(
            'ListHarnesses',
            listHarnesses_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListHarnessesRequest.fromBuffer(value),
            ($0.ListHarnessesResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.WarmupHarnessRequest, $0.WarmupHarnessResponse>(
            'WarmupHarness',
            warmupHarness_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.WarmupHarnessRequest.fromBuffer(value),
            ($0.WarmupHarnessResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CheckDaemonUpdateRequest,
            $0.CheckDaemonUpdateResponse>(
        'CheckDaemonUpdate',
        checkDaemonUpdate_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CheckDaemonUpdateRequest.fromBuffer(value),
        ($0.CheckDaemonUpdateResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UpdateDaemonRequest, $0.UpdateDaemonResponse>(
            'UpdateDaemon',
            updateDaemon_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.UpdateDaemonRequest.fromBuffer(value),
            ($0.UpdateDaemonResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.StartHarnessAuthRequest,
            $0.StartHarnessAuthResponse>(
        'StartHarnessAuth',
        startHarnessAuth_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.StartHarnessAuthRequest.fromBuffer(value),
        ($0.StartHarnessAuthResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.LogoutHarnessRequest, $0.LogoutHarnessResponse>(
            'LogoutHarness',
            logoutHarness_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.LogoutHarnessRequest.fromBuffer(value),
            ($0.LogoutHarnessResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InstallHarnessRequest,
            $0.InstallHarnessResponse>(
        'InstallHarness',
        installHarness_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.InstallHarnessRequest.fromBuffer(value),
        ($0.InstallHarnessResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UninstallHarnessRequest,
            $0.UninstallHarnessResponse>(
        'UninstallHarness',
        uninstallHarness_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UninstallHarnessRequest.fromBuffer(value),
        ($0.UninstallHarnessResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CheckHarnessCatalogUpdatesRequest,
            $0.CheckHarnessCatalogUpdatesResponse>(
        'CheckHarnessCatalogUpdates',
        checkHarnessCatalogUpdates_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CheckHarnessCatalogUpdatesRequest.fromBuffer(value),
        ($0.CheckHarnessCatalogUpdatesResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IssueDirectCredentialRequest,
            $0.IssueDirectCredentialResponse>(
        'IssueDirectCredential',
        issueDirectCredential_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.IssueDirectCredentialRequest.fromBuffer(value),
        ($0.IssueDirectCredentialResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListDirectCredentialsRequest,
            $0.ListDirectCredentialsResponse>(
        'ListDirectCredentials',
        listDirectCredentials_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListDirectCredentialsRequest.fromBuffer(value),
        ($0.ListDirectCredentialsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeDirectCredentialRequest,
            $0.RevokeDirectCredentialResponse>(
        'RevokeDirectCredential',
        revokeDirectCredential_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RevokeDirectCredentialRequest.fromBuffer(value),
        ($0.RevokeDirectCredentialResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateDirectPairLinkRequest,
            $0.CreateDirectPairLinkResponse>(
        'CreateDirectPairLink',
        createDirectPairLink_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateDirectPairLinkRequest.fromBuffer(value),
        ($0.CreateDirectPairLinkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetRuntimeMonitorSnapshotRequest,
            $0.GetRuntimeMonitorSnapshotResponse>(
        'GetRuntimeMonitorSnapshot',
        getRuntimeMonitorSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetRuntimeMonitorSnapshotRequest.fromBuffer(value),
        ($0.GetRuntimeMonitorSnapshotResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchRuntimeMonitorRequest,
            $0.RuntimeMonitorSnapshot>(
        'WatchRuntimeMonitor',
        watchRuntimeMonitor_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.WatchRuntimeMonitorRequest.fromBuffer(value),
        ($0.RuntimeMonitorSnapshot value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SampleLocalClientProcessesRequest,
            $0.SampleLocalClientProcessesResponse>(
        'SampleLocalClientProcesses',
        sampleLocalClientProcesses_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SampleLocalClientProcessesRequest.fromBuffer(value),
        ($0.SampleLocalClientProcessesResponse value) =>
            value.writeToBuffer()));
  }

  $async.Future<$0.HandshakeResponse> handshake_Pre($grpc.ServiceCall $call,
      $async.Future<$0.HandshakeRequest> $request) async {
    return handshake($call, await $request);
  }

  $async.Future<$0.HandshakeResponse> handshake(
      $grpc.ServiceCall call, $0.HandshakeRequest request);

  $async.Future<$0.ListHarnessesResponse> listHarnesses_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListHarnessesRequest> $request) async {
    return listHarnesses($call, await $request);
  }

  $async.Future<$0.ListHarnessesResponse> listHarnesses(
      $grpc.ServiceCall call, $0.ListHarnessesRequest request);

  $async.Future<$0.WarmupHarnessResponse> warmupHarness_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WarmupHarnessRequest> $request) async {
    return warmupHarness($call, await $request);
  }

  $async.Future<$0.WarmupHarnessResponse> warmupHarness(
      $grpc.ServiceCall call, $0.WarmupHarnessRequest request);

  $async.Future<$0.CheckDaemonUpdateResponse> checkDaemonUpdate_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CheckDaemonUpdateRequest> $request) async {
    return checkDaemonUpdate($call, await $request);
  }

  $async.Future<$0.CheckDaemonUpdateResponse> checkDaemonUpdate(
      $grpc.ServiceCall call, $0.CheckDaemonUpdateRequest request);

  $async.Stream<$0.UpdateDaemonResponse> updateDaemon_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateDaemonRequest> $request) async* {
    yield* updateDaemon($call, await $request);
  }

  $async.Stream<$0.UpdateDaemonResponse> updateDaemon(
      $grpc.ServiceCall call, $0.UpdateDaemonRequest request);

  $async.Stream<$0.StartHarnessAuthResponse> startHarnessAuth_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.StartHarnessAuthRequest> $request) async* {
    yield* startHarnessAuth($call, await $request);
  }

  $async.Stream<$0.StartHarnessAuthResponse> startHarnessAuth(
      $grpc.ServiceCall call, $0.StartHarnessAuthRequest request);

  $async.Future<$0.LogoutHarnessResponse> logoutHarness_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.LogoutHarnessRequest> $request) async {
    return logoutHarness($call, await $request);
  }

  $async.Future<$0.LogoutHarnessResponse> logoutHarness(
      $grpc.ServiceCall call, $0.LogoutHarnessRequest request);

  $async.Stream<$0.InstallHarnessResponse> installHarness_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InstallHarnessRequest> $request) async* {
    yield* installHarness($call, await $request);
  }

  $async.Stream<$0.InstallHarnessResponse> installHarness(
      $grpc.ServiceCall call, $0.InstallHarnessRequest request);

  $async.Future<$0.UninstallHarnessResponse> uninstallHarness_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UninstallHarnessRequest> $request) async {
    return uninstallHarness($call, await $request);
  }

  $async.Future<$0.UninstallHarnessResponse> uninstallHarness(
      $grpc.ServiceCall call, $0.UninstallHarnessRequest request);

  $async.Future<$0.CheckHarnessCatalogUpdatesResponse>
      checkHarnessCatalogUpdates_Pre($grpc.ServiceCall $call,
          $async.Future<$0.CheckHarnessCatalogUpdatesRequest> $request) async {
    return checkHarnessCatalogUpdates($call, await $request);
  }

  $async.Future<$0.CheckHarnessCatalogUpdatesResponse>
      checkHarnessCatalogUpdates(
          $grpc.ServiceCall call, $0.CheckHarnessCatalogUpdatesRequest request);

  $async.Future<$0.IssueDirectCredentialResponse> issueDirectCredential_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.IssueDirectCredentialRequest> $request) async {
    return issueDirectCredential($call, await $request);
  }

  $async.Future<$0.IssueDirectCredentialResponse> issueDirectCredential(
      $grpc.ServiceCall call, $0.IssueDirectCredentialRequest request);

  $async.Future<$0.ListDirectCredentialsResponse> listDirectCredentials_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListDirectCredentialsRequest> $request) async {
    return listDirectCredentials($call, await $request);
  }

  $async.Future<$0.ListDirectCredentialsResponse> listDirectCredentials(
      $grpc.ServiceCall call, $0.ListDirectCredentialsRequest request);

  $async.Future<$0.RevokeDirectCredentialResponse> revokeDirectCredential_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeDirectCredentialRequest> $request) async {
    return revokeDirectCredential($call, await $request);
  }

  $async.Future<$0.RevokeDirectCredentialResponse> revokeDirectCredential(
      $grpc.ServiceCall call, $0.RevokeDirectCredentialRequest request);

  $async.Future<$0.CreateDirectPairLinkResponse> createDirectPairLink_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateDirectPairLinkRequest> $request) async {
    return createDirectPairLink($call, await $request);
  }

  $async.Future<$0.CreateDirectPairLinkResponse> createDirectPairLink(
      $grpc.ServiceCall call, $0.CreateDirectPairLinkRequest request);

  $async.Future<$0.GetRuntimeMonitorSnapshotResponse>
      getRuntimeMonitorSnapshot_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetRuntimeMonitorSnapshotRequest> $request) async {
    return getRuntimeMonitorSnapshot($call, await $request);
  }

  $async.Future<$0.GetRuntimeMonitorSnapshotResponse> getRuntimeMonitorSnapshot(
      $grpc.ServiceCall call, $0.GetRuntimeMonitorSnapshotRequest request);

  $async.Stream<$0.RuntimeMonitorSnapshot> watchRuntimeMonitor_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WatchRuntimeMonitorRequest> $request) async* {
    yield* watchRuntimeMonitor($call, await $request);
  }

  $async.Stream<$0.RuntimeMonitorSnapshot> watchRuntimeMonitor(
      $grpc.ServiceCall call, $0.WatchRuntimeMonitorRequest request);

  $async.Future<$0.SampleLocalClientProcessesResponse>
      sampleLocalClientProcesses_Pre($grpc.ServiceCall $call,
          $async.Future<$0.SampleLocalClientProcessesRequest> $request) async {
    return sampleLocalClientProcesses($call, await $request);
  }

  $async.Future<$0.SampleLocalClientProcessesResponse>
      sampleLocalClientProcesses(
          $grpc.ServiceCall call, $0.SampleLocalClientProcessesRequest request);
}
