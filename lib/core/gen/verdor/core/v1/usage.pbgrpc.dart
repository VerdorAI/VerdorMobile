// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/usage.proto.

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

import 'usage.pb.dart' as $0;

export 'usage.pb.dart';

/// UsageService exposes live subscription quotas for signed-in harnesses and local SQLite usage analytics.
@$pb.GrpcServiceName('verdor.core.v1.UsageService')
class UsageServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  UsageServiceClient(super.channel, {super.options, super.interceptors});

  /// GetUsageOverview returns signed-in provider quotas plus local usage summary and daily trend for a time range.
  $grpc.ResponseFuture<$0.GetUsageOverviewResponse> getUsageOverview(
    $0.GetUsageOverviewRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getUsageOverview, request, options: options);
  }

  /// RefreshProviderQuota triggers a guarded on-demand quota refresh for one or all signed-in providers.
  $grpc.ResponseFuture<$0.RefreshProviderQuotaResponse> refreshProviderQuota(
    $0.RefreshProviderQuotaRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$refreshProviderQuota, request, options: options);
  }

  /// GetProviderUsageDetail returns full quota windows, model breakdown, and top recent sessions for one provider.
  $grpc.ResponseFuture<$0.GetProviderUsageDetailResponse>
      getProviderUsageDetail(
    $0.GetProviderUsageDetailRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getProviderUsageDetail, request,
        options: options);
  }

  // method descriptors

  static final _$getUsageOverview = $grpc.ClientMethod<
          $0.GetUsageOverviewRequest, $0.GetUsageOverviewResponse>(
      '/verdor.core.v1.UsageService/GetUsageOverview',
      ($0.GetUsageOverviewRequest value) => value.writeToBuffer(),
      $0.GetUsageOverviewResponse.fromBuffer);
  static final _$refreshProviderQuota = $grpc.ClientMethod<
          $0.RefreshProviderQuotaRequest, $0.RefreshProviderQuotaResponse>(
      '/verdor.core.v1.UsageService/RefreshProviderQuota',
      ($0.RefreshProviderQuotaRequest value) => value.writeToBuffer(),
      $0.RefreshProviderQuotaResponse.fromBuffer);
  static final _$getProviderUsageDetail = $grpc.ClientMethod<
          $0.GetProviderUsageDetailRequest, $0.GetProviderUsageDetailResponse>(
      '/verdor.core.v1.UsageService/GetProviderUsageDetail',
      ($0.GetProviderUsageDetailRequest value) => value.writeToBuffer(),
      $0.GetProviderUsageDetailResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.UsageService')
abstract class UsageServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.UsageService';

  UsageServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.GetUsageOverviewRequest,
            $0.GetUsageOverviewResponse>(
        'GetUsageOverview',
        getUsageOverview_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetUsageOverviewRequest.fromBuffer(value),
        ($0.GetUsageOverviewResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RefreshProviderQuotaRequest,
            $0.RefreshProviderQuotaResponse>(
        'RefreshProviderQuota',
        refreshProviderQuota_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RefreshProviderQuotaRequest.fromBuffer(value),
        ($0.RefreshProviderQuotaResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetProviderUsageDetailRequest,
            $0.GetProviderUsageDetailResponse>(
        'GetProviderUsageDetail',
        getProviderUsageDetail_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetProviderUsageDetailRequest.fromBuffer(value),
        ($0.GetProviderUsageDetailResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetUsageOverviewResponse> getUsageOverview_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetUsageOverviewRequest> $request) async {
    return getUsageOverview($call, await $request);
  }

  $async.Future<$0.GetUsageOverviewResponse> getUsageOverview(
      $grpc.ServiceCall call, $0.GetUsageOverviewRequest request);

  $async.Future<$0.RefreshProviderQuotaResponse> refreshProviderQuota_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RefreshProviderQuotaRequest> $request) async {
    return refreshProviderQuota($call, await $request);
  }

  $async.Future<$0.RefreshProviderQuotaResponse> refreshProviderQuota(
      $grpc.ServiceCall call, $0.RefreshProviderQuotaRequest request);

  $async.Future<$0.GetProviderUsageDetailResponse> getProviderUsageDetail_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetProviderUsageDetailRequest> $request) async {
    return getProviderUsageDetail($call, await $request);
  }

  $async.Future<$0.GetProviderUsageDetailResponse> getProviderUsageDetail(
      $grpc.ServiceCall call, $0.GetProviderUsageDetailRequest request);
}
