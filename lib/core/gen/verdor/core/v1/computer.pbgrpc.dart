// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/computer.proto.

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

import 'computer.pb.dart' as $0;

export 'computer.pb.dart';

/// ComputerService coordinates local-only single-window Computer Use sessions
/// between the verified Desktop main process and VerdorDaemon.
@$pb.GrpcServiceName('verdor.core.v1.ComputerService')
class ComputerServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ComputerServiceClient(super.channel, {super.options, super.interceptors});

  /// Desktop Electron main process attaches over local UDS / Named Pipe only.
  /// buf:lint:ignore RPC_REQUEST_STANDARD_NAME
  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.ComputerDaemonFrame> attachComputerClient(
    $async.Stream<$0.ComputerClientFrame> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$attachComputerClient, request,
        options: options);
  }

  /// Query local-only Computer Use capability and active lease status.
  $grpc.ResponseFuture<$0.GetComputerControlStatusResponse>
      getComputerControlStatus(
    $0.GetComputerControlStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getComputerControlStatus, request,
        options: options);
  }

  // method descriptors

  static final _$attachComputerClient =
      $grpc.ClientMethod<$0.ComputerClientFrame, $0.ComputerDaemonFrame>(
          '/verdor.core.v1.ComputerService/AttachComputerClient',
          ($0.ComputerClientFrame value) => value.writeToBuffer(),
          $0.ComputerDaemonFrame.fromBuffer);
  static final _$getComputerControlStatus = $grpc.ClientMethod<
          $0.GetComputerControlStatusRequest,
          $0.GetComputerControlStatusResponse>(
      '/verdor.core.v1.ComputerService/GetComputerControlStatus',
      ($0.GetComputerControlStatusRequest value) => value.writeToBuffer(),
      $0.GetComputerControlStatusResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.ComputerService')
abstract class ComputerServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.ComputerService';

  ComputerServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.ComputerClientFrame, $0.ComputerDaemonFrame>(
            'AttachComputerClient',
            attachComputerClient,
            true,
            true,
            ($core.List<$core.int> value) =>
                $0.ComputerClientFrame.fromBuffer(value),
            ($0.ComputerDaemonFrame value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetComputerControlStatusRequest,
            $0.GetComputerControlStatusResponse>(
        'GetComputerControlStatus',
        getComputerControlStatus_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetComputerControlStatusRequest.fromBuffer(value),
        ($0.GetComputerControlStatusResponse value) => value.writeToBuffer()));
  }

  $async.Stream<$0.ComputerDaemonFrame> attachComputerClient(
      $grpc.ServiceCall call, $async.Stream<$0.ComputerClientFrame> request);

  $async.Future<$0.GetComputerControlStatusResponse>
      getComputerControlStatus_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetComputerControlStatusRequest> $request) async {
    return getComputerControlStatus($call, await $request);
  }

  $async.Future<$0.GetComputerControlStatusResponse> getComputerControlStatus(
      $grpc.ServiceCall call, $0.GetComputerControlStatusRequest request);
}
