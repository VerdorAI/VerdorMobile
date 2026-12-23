// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/callback.proto.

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

import 'callback.pb.dart' as $0;

export 'callback.pb.dart';

/// CallbackService streams ephemeral, low-latency daemon-to-client webhook-style callback events
/// that supplement client UI behaviors (such as live long-file edit progress and incremental
/// workspace diff synchronization) without persisting high-frequency transient frames to SQLite
/// or consuming WatchSession seqs.
@$pb.GrpcServiceName('verdor.core.v1.CallbackService')
class CallbackServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  CallbackServiceClient(super.channel, {super.options, super.interceptors});

  /// SubscribeCallbacks opens a long-lived server-streaming channel for client callback supplements.
  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.CallbackFrame> subscribeCallbacks(
    $0.SubscribeCallbacksRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subscribeCallbacks, $async.Stream.fromIterable([request]),
        options: options);
  }

  // method descriptors

  static final _$subscribeCallbacks =
      $grpc.ClientMethod<$0.SubscribeCallbacksRequest, $0.CallbackFrame>(
          '/verdor.core.v1.CallbackService/SubscribeCallbacks',
          ($0.SubscribeCallbacksRequest value) => value.writeToBuffer(),
          $0.CallbackFrame.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.CallbackService')
abstract class CallbackServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.CallbackService';

  CallbackServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.SubscribeCallbacksRequest, $0.CallbackFrame>(
            'SubscribeCallbacks',
            subscribeCallbacks_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.SubscribeCallbacksRequest.fromBuffer(value),
            ($0.CallbackFrame value) => value.writeToBuffer()));
  }

  $async.Stream<$0.CallbackFrame> subscribeCallbacks_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SubscribeCallbacksRequest> $request) async* {
    yield* subscribeCallbacks($call, await $request);
  }

  $async.Stream<$0.CallbackFrame> subscribeCallbacks(
      $grpc.ServiceCall call, $0.SubscribeCallbacksRequest request);
}
