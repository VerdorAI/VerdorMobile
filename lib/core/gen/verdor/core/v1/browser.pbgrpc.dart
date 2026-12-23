// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/browser.proto.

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

import 'browser.pb.dart' as $0;

export 'browser.pb.dart';

/// BrowserService coordinates Client-Attached Desktop built-in browsers with Daemon MCP tools.
@$pb.GrpcServiceName('verdor.core.v1.BrowserService')
class BrowserServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  BrowserServiceClient(super.channel, {super.options, super.interceptors});

  /// Desktop Electron main process attaches as a controllable browser backend over a bidi stream.
  /// buf:lint:ignore RPC_REQUEST_STANDARD_NAME
  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.BrowserDaemonFrame> attachBrowserClient(
    $async.Stream<$0.BrowserClientFrame> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$attachBrowserClient, request,
        options: options);
  }

  /// Query currently attached browser capabilities and session-bound tab states.
  $grpc.ResponseFuture<$0.GetBrowserControlStatusResponse>
      getBrowserControlStatus(
    $0.GetBrowserControlStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getBrowserControlStatus, request,
        options: options);
  }

  /// User-initiated control state transitions (handoff, pause, resume, reclaim).
  $grpc.ResponseFuture<$0.UpdateBrowserTabControlResponse>
      updateBrowserTabControl(
    $0.UpdateBrowserTabControlRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateBrowserTabControl, request,
        options: options);
  }

  // method descriptors

  static final _$attachBrowserClient =
      $grpc.ClientMethod<$0.BrowserClientFrame, $0.BrowserDaemonFrame>(
          '/verdor.core.v1.BrowserService/AttachBrowserClient',
          ($0.BrowserClientFrame value) => value.writeToBuffer(),
          $0.BrowserDaemonFrame.fromBuffer);
  static final _$getBrowserControlStatus = $grpc.ClientMethod<
          $0.GetBrowserControlStatusRequest,
          $0.GetBrowserControlStatusResponse>(
      '/verdor.core.v1.BrowserService/GetBrowserControlStatus',
      ($0.GetBrowserControlStatusRequest value) => value.writeToBuffer(),
      $0.GetBrowserControlStatusResponse.fromBuffer);
  static final _$updateBrowserTabControl = $grpc.ClientMethod<
          $0.UpdateBrowserTabControlRequest,
          $0.UpdateBrowserTabControlResponse>(
      '/verdor.core.v1.BrowserService/UpdateBrowserTabControl',
      ($0.UpdateBrowserTabControlRequest value) => value.writeToBuffer(),
      $0.UpdateBrowserTabControlResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.BrowserService')
abstract class BrowserServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.BrowserService';

  BrowserServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.BrowserClientFrame, $0.BrowserDaemonFrame>(
            'AttachBrowserClient',
            attachBrowserClient,
            true,
            true,
            ($core.List<$core.int> value) =>
                $0.BrowserClientFrame.fromBuffer(value),
            ($0.BrowserDaemonFrame value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetBrowserControlStatusRequest,
            $0.GetBrowserControlStatusResponse>(
        'GetBrowserControlStatus',
        getBrowserControlStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetBrowserControlStatusRequest.fromBuffer(value),
        ($0.GetBrowserControlStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateBrowserTabControlRequest,
            $0.UpdateBrowserTabControlResponse>(
        'UpdateBrowserTabControl',
        updateBrowserTabControl_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateBrowserTabControlRequest.fromBuffer(value),
        ($0.UpdateBrowserTabControlResponse value) => value.writeToBuffer()));
  }

  $async.Stream<$0.BrowserDaemonFrame> attachBrowserClient(
      $grpc.ServiceCall call, $async.Stream<$0.BrowserClientFrame> request);

  $async.Future<$0.GetBrowserControlStatusResponse> getBrowserControlStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetBrowserControlStatusRequest> $request) async {
    return getBrowserControlStatus($call, await $request);
  }

  $async.Future<$0.GetBrowserControlStatusResponse> getBrowserControlStatus(
      $grpc.ServiceCall call, $0.GetBrowserControlStatusRequest request);

  $async.Future<$0.UpdateBrowserTabControlResponse> updateBrowserTabControl_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateBrowserTabControlRequest> $request) async {
    return updateBrowserTabControl($call, await $request);
  }

  $async.Future<$0.UpdateBrowserTabControlResponse> updateBrowserTabControl(
      $grpc.ServiceCall call, $0.UpdateBrowserTabControlRequest request);
}
