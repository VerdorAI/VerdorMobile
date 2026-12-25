// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/usage.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// UsageTimeRange selects the bounded local SQLite ledger aggregation window (unbounded full-table ALL is retired).
class UsageTimeRange extends $pb.ProtobufEnum {
  static const UsageTimeRange USAGE_TIME_RANGE_UNSPECIFIED =
      UsageTimeRange._(0, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_UNSPECIFIED');
  static const UsageTimeRange USAGE_TIME_RANGE_7D =
      UsageTimeRange._(1, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_7D');
  static const UsageTimeRange USAGE_TIME_RANGE_30D =
      UsageTimeRange._(2, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_30D');
  static const UsageTimeRange USAGE_TIME_RANGE_TODAY =
      UsageTimeRange._(4, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_TODAY');
  static const UsageTimeRange USAGE_TIME_RANGE_YESTERDAY =
      UsageTimeRange._(5, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_YESTERDAY');
  static const UsageTimeRange USAGE_TIME_RANGE_24H =
      UsageTimeRange._(6, _omitEnumNames ? '' : 'USAGE_TIME_RANGE_24H');

  static const $core.List<UsageTimeRange> values = <UsageTimeRange>[
    USAGE_TIME_RANGE_UNSPECIFIED,
    USAGE_TIME_RANGE_7D,
    USAGE_TIME_RANGE_30D,
    USAGE_TIME_RANGE_TODAY,
    USAGE_TIME_RANGE_YESTERDAY,
    USAGE_TIME_RANGE_24H,
  ];

  static final $core.List<UsageTimeRange?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static UsageTimeRange? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const UsageTimeRange._(super.value, super.name);
}

/// QuotaSupportKind categorizes how a signed-in provider reports subscription limits.
class QuotaSupportKind extends $pb.ProtobufEnum {
  static const QuotaSupportKind QUOTA_SUPPORT_KIND_UNSPECIFIED =
      QuotaSupportKind._(
          0, _omitEnumNames ? '' : 'QUOTA_SUPPORT_KIND_UNSPECIFIED');
  static const QuotaSupportKind QUOTA_SUPPORT_KIND_LIVE_PLAN =
      QuotaSupportKind._(
          1, _omitEnumNames ? '' : 'QUOTA_SUPPORT_KIND_LIVE_PLAN');
  static const QuotaSupportKind QUOTA_SUPPORT_KIND_PAY_AS_YOU_GO =
      QuotaSupportKind._(
          2, _omitEnumNames ? '' : 'QUOTA_SUPPORT_KIND_PAY_AS_YOU_GO');
  static const QuotaSupportKind QUOTA_SUPPORT_KIND_LOCAL_ONLY =
      QuotaSupportKind._(
          3, _omitEnumNames ? '' : 'QUOTA_SUPPORT_KIND_LOCAL_ONLY');

  static const $core.List<QuotaSupportKind> values = <QuotaSupportKind>[
    QUOTA_SUPPORT_KIND_UNSPECIFIED,
    QUOTA_SUPPORT_KIND_LIVE_PLAN,
    QUOTA_SUPPORT_KIND_PAY_AS_YOU_GO,
    QUOTA_SUPPORT_KIND_LOCAL_ONLY,
  ];

  static final $core.List<QuotaSupportKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static QuotaSupportKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QuotaSupportKind._(super.value, super.name);
}

/// QuotaFetchStatus captures the freshness and upstream probe status of a provider snapshot.
class QuotaFetchStatus extends $pb.ProtobufEnum {
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_UNSPECIFIED =
      QuotaFetchStatus._(
          0, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_UNSPECIFIED');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_OK =
      QuotaFetchStatus._(1, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_OK');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_STALE =
      QuotaFetchStatus._(2, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_STALE');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_RATE_LIMITED =
      QuotaFetchStatus._(
          3, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_RATE_LIMITED');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_AUTH_EXPIRED =
      QuotaFetchStatus._(
          4, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_AUTH_EXPIRED');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_UNAVAILABLE =
      QuotaFetchStatus._(
          5, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_UNAVAILABLE');
  static const QuotaFetchStatus QUOTA_FETCH_STATUS_UNSUPPORTED =
      QuotaFetchStatus._(
          6, _omitEnumNames ? '' : 'QUOTA_FETCH_STATUS_UNSUPPORTED');

  static const $core.List<QuotaFetchStatus> values = <QuotaFetchStatus>[
    QUOTA_FETCH_STATUS_UNSPECIFIED,
    QUOTA_FETCH_STATUS_OK,
    QUOTA_FETCH_STATUS_STALE,
    QUOTA_FETCH_STATUS_RATE_LIMITED,
    QUOTA_FETCH_STATUS_AUTH_EXPIRED,
    QUOTA_FETCH_STATUS_UNAVAILABLE,
    QUOTA_FETCH_STATUS_UNSUPPORTED,
  ];

  static final $core.List<QuotaFetchStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static QuotaFetchStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QuotaFetchStatus._(super.value, super.name);
}

/// QuotaPacingState compares window consumption percent against elapsed window time.
class QuotaPacingState extends $pb.ProtobufEnum {
  static const QuotaPacingState QUOTA_PACING_STATE_UNSPECIFIED =
      QuotaPacingState._(
          0, _omitEnumNames ? '' : 'QUOTA_PACING_STATE_UNSPECIFIED');
  static const QuotaPacingState QUOTA_PACING_STATE_STEADY =
      QuotaPacingState._(1, _omitEnumNames ? '' : 'QUOTA_PACING_STATE_STEADY');
  static const QuotaPacingState QUOTA_PACING_STATE_FAST =
      QuotaPacingState._(2, _omitEnumNames ? '' : 'QUOTA_PACING_STATE_FAST');
  static const QuotaPacingState QUOTA_PACING_STATE_CRITICAL =
      QuotaPacingState._(
          3, _omitEnumNames ? '' : 'QUOTA_PACING_STATE_CRITICAL');

  static const $core.List<QuotaPacingState> values = <QuotaPacingState>[
    QUOTA_PACING_STATE_UNSPECIFIED,
    QUOTA_PACING_STATE_STEADY,
    QUOTA_PACING_STATE_FAST,
    QUOTA_PACING_STATE_CRITICAL,
  ];

  static final $core.List<QuotaPacingState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static QuotaPacingState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QuotaPacingState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
