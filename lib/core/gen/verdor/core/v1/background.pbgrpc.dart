// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/background.proto.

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

import 'background.pb.dart' as $0;

export 'background.pb.dart';

/// BackgroundService manages workspace user interactive PTYs, session-scoped background tasks,
/// ACP hosted read-only terminals, external observed async tasks/schedules, and historical logs.
@$pb.GrpcServiceName('verdor.core.v1.BackgroundService')
class BackgroundServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  BackgroundServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.CreateUserTerminalResponse> createUserTerminal(
    $0.CreateUserTerminalRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createUserTerminal, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListBackgroundTasksResponse> listBackgroundTasks(
    $0.ListBackgroundTasksRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listBackgroundTasks, request, options: options);
  }

  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.BackgroundServerFrame> watchBackground(
    $0.WatchBackgroundRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchBackground, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.ControlBackgroundResponse> controlBackground(
    $0.ControlBackgroundRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$controlBackground, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetBackgroundTaskHistoryResponse>
      getBackgroundTaskHistory(
    $0.GetBackgroundTaskHistoryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getBackgroundTaskHistory, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteBackgroundTaskHistoryResponse>
      deleteBackgroundTaskHistory(
    $0.DeleteBackgroundTaskHistoryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteBackgroundTaskHistory, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.RunQuickShellResponse> runQuickShell(
    $0.RunQuickShellRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$runQuickShell, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetQuickShellTranscriptResponse>
      getQuickShellTranscript(
    $0.GetQuickShellTranscriptRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getQuickShellTranscript, request,
        options: options);
  }

  // method descriptors

  static final _$createUserTerminal = $grpc.ClientMethod<
          $0.CreateUserTerminalRequest, $0.CreateUserTerminalResponse>(
      '/verdor.core.v1.BackgroundService/CreateUserTerminal',
      ($0.CreateUserTerminalRequest value) => value.writeToBuffer(),
      $0.CreateUserTerminalResponse.fromBuffer);
  static final _$listBackgroundTasks = $grpc.ClientMethod<
          $0.ListBackgroundTasksRequest, $0.ListBackgroundTasksResponse>(
      '/verdor.core.v1.BackgroundService/ListBackgroundTasks',
      ($0.ListBackgroundTasksRequest value) => value.writeToBuffer(),
      $0.ListBackgroundTasksResponse.fromBuffer);
  static final _$watchBackground =
      $grpc.ClientMethod<$0.WatchBackgroundRequest, $0.BackgroundServerFrame>(
          '/verdor.core.v1.BackgroundService/WatchBackground',
          ($0.WatchBackgroundRequest value) => value.writeToBuffer(),
          $0.BackgroundServerFrame.fromBuffer);
  static final _$controlBackground = $grpc.ClientMethod<
          $0.ControlBackgroundRequest, $0.ControlBackgroundResponse>(
      '/verdor.core.v1.BackgroundService/ControlBackground',
      ($0.ControlBackgroundRequest value) => value.writeToBuffer(),
      $0.ControlBackgroundResponse.fromBuffer);
  static final _$getBackgroundTaskHistory = $grpc.ClientMethod<
          $0.GetBackgroundTaskHistoryRequest,
          $0.GetBackgroundTaskHistoryResponse>(
      '/verdor.core.v1.BackgroundService/GetBackgroundTaskHistory',
      ($0.GetBackgroundTaskHistoryRequest value) => value.writeToBuffer(),
      $0.GetBackgroundTaskHistoryResponse.fromBuffer);
  static final _$deleteBackgroundTaskHistory = $grpc.ClientMethod<
          $0.DeleteBackgroundTaskHistoryRequest,
          $0.DeleteBackgroundTaskHistoryResponse>(
      '/verdor.core.v1.BackgroundService/DeleteBackgroundTaskHistory',
      ($0.DeleteBackgroundTaskHistoryRequest value) => value.writeToBuffer(),
      $0.DeleteBackgroundTaskHistoryResponse.fromBuffer);
  static final _$runQuickShell =
      $grpc.ClientMethod<$0.RunQuickShellRequest, $0.RunQuickShellResponse>(
          '/verdor.core.v1.BackgroundService/RunQuickShell',
          ($0.RunQuickShellRequest value) => value.writeToBuffer(),
          $0.RunQuickShellResponse.fromBuffer);
  static final _$getQuickShellTranscript = $grpc.ClientMethod<
          $0.GetQuickShellTranscriptRequest,
          $0.GetQuickShellTranscriptResponse>(
      '/verdor.core.v1.BackgroundService/GetQuickShellTranscript',
      ($0.GetQuickShellTranscriptRequest value) => value.writeToBuffer(),
      $0.GetQuickShellTranscriptResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.BackgroundService')
abstract class BackgroundServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.BackgroundService';

  BackgroundServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CreateUserTerminalRequest,
            $0.CreateUserTerminalResponse>(
        'CreateUserTerminal',
        createUserTerminal_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateUserTerminalRequest.fromBuffer(value),
        ($0.CreateUserTerminalResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListBackgroundTasksRequest,
            $0.ListBackgroundTasksResponse>(
        'ListBackgroundTasks',
        listBackgroundTasks_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListBackgroundTasksRequest.fromBuffer(value),
        ($0.ListBackgroundTasksResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchBackgroundRequest,
            $0.BackgroundServerFrame>(
        'WatchBackground',
        watchBackground_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.WatchBackgroundRequest.fromBuffer(value),
        ($0.BackgroundServerFrame value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ControlBackgroundRequest,
            $0.ControlBackgroundResponse>(
        'ControlBackground',
        controlBackground_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ControlBackgroundRequest.fromBuffer(value),
        ($0.ControlBackgroundResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetBackgroundTaskHistoryRequest,
            $0.GetBackgroundTaskHistoryResponse>(
        'GetBackgroundTaskHistory',
        getBackgroundTaskHistory_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetBackgroundTaskHistoryRequest.fromBuffer(value),
        ($0.GetBackgroundTaskHistoryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteBackgroundTaskHistoryRequest,
            $0.DeleteBackgroundTaskHistoryResponse>(
        'DeleteBackgroundTaskHistory',
        deleteBackgroundTaskHistory_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteBackgroundTaskHistoryRequest.fromBuffer(value),
        ($0.DeleteBackgroundTaskHistoryResponse value) =>
            value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RunQuickShellRequest, $0.RunQuickShellResponse>(
            'RunQuickShell',
            runQuickShell_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RunQuickShellRequest.fromBuffer(value),
            ($0.RunQuickShellResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetQuickShellTranscriptRequest,
            $0.GetQuickShellTranscriptResponse>(
        'GetQuickShellTranscript',
        getQuickShellTranscript_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetQuickShellTranscriptRequest.fromBuffer(value),
        ($0.GetQuickShellTranscriptResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CreateUserTerminalResponse> createUserTerminal_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateUserTerminalRequest> $request) async {
    return createUserTerminal($call, await $request);
  }

  $async.Future<$0.CreateUserTerminalResponse> createUserTerminal(
      $grpc.ServiceCall call, $0.CreateUserTerminalRequest request);

  $async.Future<$0.ListBackgroundTasksResponse> listBackgroundTasks_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListBackgroundTasksRequest> $request) async {
    return listBackgroundTasks($call, await $request);
  }

  $async.Future<$0.ListBackgroundTasksResponse> listBackgroundTasks(
      $grpc.ServiceCall call, $0.ListBackgroundTasksRequest request);

  $async.Stream<$0.BackgroundServerFrame> watchBackground_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WatchBackgroundRequest> $request) async* {
    yield* watchBackground($call, await $request);
  }

  $async.Stream<$0.BackgroundServerFrame> watchBackground(
      $grpc.ServiceCall call, $0.WatchBackgroundRequest request);

  $async.Future<$0.ControlBackgroundResponse> controlBackground_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ControlBackgroundRequest> $request) async {
    return controlBackground($call, await $request);
  }

  $async.Future<$0.ControlBackgroundResponse> controlBackground(
      $grpc.ServiceCall call, $0.ControlBackgroundRequest request);

  $async.Future<$0.GetBackgroundTaskHistoryResponse>
      getBackgroundTaskHistory_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetBackgroundTaskHistoryRequest> $request) async {
    return getBackgroundTaskHistory($call, await $request);
  }

  $async.Future<$0.GetBackgroundTaskHistoryResponse> getBackgroundTaskHistory(
      $grpc.ServiceCall call, $0.GetBackgroundTaskHistoryRequest request);

  $async.Future<$0.DeleteBackgroundTaskHistoryResponse>
      deleteBackgroundTaskHistory_Pre($grpc.ServiceCall $call,
          $async.Future<$0.DeleteBackgroundTaskHistoryRequest> $request) async {
    return deleteBackgroundTaskHistory($call, await $request);
  }

  $async.Future<$0.DeleteBackgroundTaskHistoryResponse>
      deleteBackgroundTaskHistory($grpc.ServiceCall call,
          $0.DeleteBackgroundTaskHistoryRequest request);

  $async.Future<$0.RunQuickShellResponse> runQuickShell_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RunQuickShellRequest> $request) async {
    return runQuickShell($call, await $request);
  }

  $async.Future<$0.RunQuickShellResponse> runQuickShell(
      $grpc.ServiceCall call, $0.RunQuickShellRequest request);

  $async.Future<$0.GetQuickShellTranscriptResponse> getQuickShellTranscript_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetQuickShellTranscriptRequest> $request) async {
    return getQuickShellTranscript($call, await $request);
  }

  $async.Future<$0.GetQuickShellTranscriptResponse> getQuickShellTranscript(
      $grpc.ServiceCall call, $0.GetQuickShellTranscriptRequest request);
}
