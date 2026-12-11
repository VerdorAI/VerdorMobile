// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/notice.proto.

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

import 'notice.pb.dart' as $0;

export 'notice.pb.dart';

/// NoticeService streams daemon-wide lightweight notifications and keepalive heartbeats.
@$pb.GrpcServiceName('verdor.core.v1.NoticeService')
class NoticeServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  NoticeServiceClient(super.channel, {super.options, super.interceptors});

  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.NoticeFrame> watchNotices(
    $0.WatchNoticesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchNotices, $async.Stream.fromIterable([request]),
        options: options);
  }

  // method descriptors

  static final _$watchNotices =
      $grpc.ClientMethod<$0.WatchNoticesRequest, $0.NoticeFrame>(
          '/verdor.core.v1.NoticeService/WatchNotices',
          ($0.WatchNoticesRequest value) => value.writeToBuffer(),
          $0.NoticeFrame.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.NoticeService')
abstract class NoticeServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.NoticeService';

  NoticeServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.WatchNoticesRequest, $0.NoticeFrame>(
        'WatchNotices',
        watchNotices_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.WatchNoticesRequest.fromBuffer(value),
        ($0.NoticeFrame value) => value.writeToBuffer()));
  }

  $async.Stream<$0.NoticeFrame> watchNotices_Pre($grpc.ServiceCall $call,
      $async.Future<$0.WatchNoticesRequest> $request) async* {
    yield* watchNotices($call, await $request);
  }

  $async.Stream<$0.NoticeFrame> watchNotices(
      $grpc.ServiceCall call, $0.WatchNoticesRequest request);
}
