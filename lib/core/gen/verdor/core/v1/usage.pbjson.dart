// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/usage.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use usageTimeRangeDescriptor instead')
const UsageTimeRange$json = {
  '1': 'UsageTimeRange',
  '2': [
    {'1': 'USAGE_TIME_RANGE_UNSPECIFIED', '2': 0},
    {'1': 'USAGE_TIME_RANGE_7D', '2': 1},
    {'1': 'USAGE_TIME_RANGE_30D', '2': 2},
    {'1': 'USAGE_TIME_RANGE_TODAY', '2': 4},
    {'1': 'USAGE_TIME_RANGE_YESTERDAY', '2': 5},
    {'1': 'USAGE_TIME_RANGE_24H', '2': 6},
  ],
  '4': [
    {'1': 3, '2': 3},
  ],
  '5': ['USAGE_TIME_RANGE_ALL'],
};

/// Descriptor for `UsageTimeRange`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List usageTimeRangeDescriptor = $convert.base64Decode(
    'Cg5Vc2FnZVRpbWVSYW5nZRIgChxVU0FHRV9USU1FX1JBTkdFX1VOU1BFQ0lGSUVEEAASFwoTVV'
    'NBR0VfVElNRV9SQU5HRV83RBABEhgKFFVTQUdFX1RJTUVfUkFOR0VfMzBEEAISGgoWVVNBR0Vf'
    'VElNRV9SQU5HRV9UT0RBWRAEEh4KGlVTQUdFX1RJTUVfUkFOR0VfWUVTVEVSREFZEAUSGAoUVV'
    'NBR0VfVElNRV9SQU5HRV8yNEgQBiIECAMQAyoUVVNBR0VfVElNRV9SQU5HRV9BTEw=');

@$core.Deprecated('Use quotaSupportKindDescriptor instead')
const QuotaSupportKind$json = {
  '1': 'QuotaSupportKind',
  '2': [
    {'1': 'QUOTA_SUPPORT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'QUOTA_SUPPORT_KIND_LIVE_PLAN', '2': 1},
    {'1': 'QUOTA_SUPPORT_KIND_PAY_AS_YOU_GO', '2': 2},
    {'1': 'QUOTA_SUPPORT_KIND_LOCAL_ONLY', '2': 3},
  ],
};

/// Descriptor for `QuotaSupportKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List quotaSupportKindDescriptor = $convert.base64Decode(
    'ChBRdW90YVN1cHBvcnRLaW5kEiIKHlFVT1RBX1NVUFBPUlRfS0lORF9VTlNQRUNJRklFRBAAEi'
    'AKHFFVT1RBX1NVUFBPUlRfS0lORF9MSVZFX1BMQU4QARIkCiBRVU9UQV9TVVBQT1JUX0tJTkRf'
    'UEFZX0FTX1lPVV9HTxACEiEKHVFVT1RBX1NVUFBPUlRfS0lORF9MT0NBTF9PTkxZEAM=');

@$core.Deprecated('Use quotaFetchStatusDescriptor instead')
const QuotaFetchStatus$json = {
  '1': 'QuotaFetchStatus',
  '2': [
    {'1': 'QUOTA_FETCH_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'QUOTA_FETCH_STATUS_OK', '2': 1},
    {'1': 'QUOTA_FETCH_STATUS_STALE', '2': 2},
    {'1': 'QUOTA_FETCH_STATUS_RATE_LIMITED', '2': 3},
    {'1': 'QUOTA_FETCH_STATUS_AUTH_EXPIRED', '2': 4},
    {'1': 'QUOTA_FETCH_STATUS_UNAVAILABLE', '2': 5},
    {'1': 'QUOTA_FETCH_STATUS_UNSUPPORTED', '2': 6},
  ],
};

/// Descriptor for `QuotaFetchStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List quotaFetchStatusDescriptor = $convert.base64Decode(
    'ChBRdW90YUZldGNoU3RhdHVzEiIKHlFVT1RBX0ZFVENIX1NUQVRVU19VTlNQRUNJRklFRBAAEh'
    'kKFVFVT1RBX0ZFVENIX1NUQVRVU19PSxABEhwKGFFVT1RBX0ZFVENIX1NUQVRVU19TVEFMRRAC'
    'EiMKH1FVT1RBX0ZFVENIX1NUQVRVU19SQVRFX0xJTUlURUQQAxIjCh9RVU9UQV9GRVRDSF9TVE'
    'FUVVNfQVVUSF9FWFBJUkVEEAQSIgoeUVVPVEFfRkVUQ0hfU1RBVFVTX1VOQVZBSUxBQkxFEAUS'
    'IgoeUVVPVEFfRkVUQ0hfU1RBVFVTX1VOU1VQUE9SVEVEEAY=');

@$core.Deprecated('Use quotaPacingStateDescriptor instead')
const QuotaPacingState$json = {
  '1': 'QuotaPacingState',
  '2': [
    {'1': 'QUOTA_PACING_STATE_UNSPECIFIED', '2': 0},
    {'1': 'QUOTA_PACING_STATE_STEADY', '2': 1},
    {'1': 'QUOTA_PACING_STATE_FAST', '2': 2},
    {'1': 'QUOTA_PACING_STATE_CRITICAL', '2': 3},
  ],
};

/// Descriptor for `QuotaPacingState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List quotaPacingStateDescriptor = $convert.base64Decode(
    'ChBRdW90YVBhY2luZ1N0YXRlEiIKHlFVT1RBX1BBQ0lOR19TVEFURV9VTlNQRUNJRklFRBAAEh'
    '0KGVFVT1RBX1BBQ0lOR19TVEFURV9TVEVBRFkQARIbChdRVU9UQV9QQUNJTkdfU1RBVEVfRkFT'
    'VBACEh8KG1FVT1RBX1BBQ0lOR19TVEFURV9DUklUSUNBTBAD');

@$core.Deprecated('Use quotaWindowDescriptor instead')
const QuotaWindow$json = {
  '1': 'QuotaWindow',
  '2': [
    {'1': 'window_id', '3': 1, '4': 1, '5': 9, '10': 'windowId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'scope_model', '3': 3, '4': 1, '5': 9, '10': 'scopeModel'},
    {'1': 'used_percent', '3': 4, '4': 1, '5': 1, '10': 'usedPercent'},
    {
      '1': 'window_duration_mins',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'windowDurationMins'
    },
    {'1': 'resets_at_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'resetsAtUnixMs'},
    {
      '1': 'pacing',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuotaPacingState',
      '10': 'pacing'
    },
    {'1': 'is_primary', '3': 8, '4': 1, '5': 8, '10': 'isPrimary'},
    {'1': 'used_value', '3': 9, '4': 1, '5': 1, '10': 'usedValue'},
    {'1': 'limit_value', '3': 10, '4': 1, '5': 1, '10': 'limitValue'},
    {'1': 'unit', '3': 11, '4': 1, '5': 9, '10': 'unit'},
    {'1': 'group_id', '3': 12, '4': 1, '5': 9, '10': 'groupId'},
    {
      '1': 'applicable_model_ids',
      '3': 13,
      '4': 3,
      '5': 9,
      '10': 'applicableModelIds'
    },
    {
      '1': 'observed_at_unix_ms',
      '3': 14,
      '4': 1,
      '5': 3,
      '10': 'observedAtUnixMs'
    },
  ],
};

/// Descriptor for `QuotaWindow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quotaWindowDescriptor = $convert.base64Decode(
    'CgtRdW90YVdpbmRvdxIbCgl3aW5kb3dfaWQYASABKAlSCHdpbmRvd0lkEhQKBWxhYmVsGAIgAS'
    'gJUgVsYWJlbBIfCgtzY29wZV9tb2RlbBgDIAEoCVIKc2NvcGVNb2RlbBIhCgx1c2VkX3BlcmNl'
    'bnQYBCABKAFSC3VzZWRQZXJjZW50EjAKFHdpbmRvd19kdXJhdGlvbl9taW5zGAUgASgNUhJ3aW'
    '5kb3dEdXJhdGlvbk1pbnMSKQoRcmVzZXRzX2F0X3VuaXhfbXMYBiABKANSDnJlc2V0c0F0VW5p'
    'eE1zEjgKBnBhY2luZxgHIAEoDjIgLnZlcmRvci5jb3JlLnYxLlF1b3RhUGFjaW5nU3RhdGVSBn'
    'BhY2luZxIdCgppc19wcmltYXJ5GAggASgIUglpc1ByaW1hcnkSHQoKdXNlZF92YWx1ZRgJIAEo'
    'AVIJdXNlZFZhbHVlEh8KC2xpbWl0X3ZhbHVlGAogASgBUgpsaW1pdFZhbHVlEhIKBHVuaXQYCy'
    'ABKAlSBHVuaXQSGQoIZ3JvdXBfaWQYDCABKAlSB2dyb3VwSWQSMAoUYXBwbGljYWJsZV9tb2Rl'
    'bF9pZHMYDSADKAlSEmFwcGxpY2FibGVNb2RlbElkcxItChNvYnNlcnZlZF9hdF91bml4X21zGA'
    '4gASgDUhBvYnNlcnZlZEF0VW5peE1z');

@$core.Deprecated('Use extraUsageInfoDescriptor instead')
const ExtraUsageInfo$json = {
  '1': 'ExtraUsageInfo',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'used_amount', '3': 2, '4': 1, '5': 1, '10': 'usedAmount'},
    {'1': 'limit_amount', '3': 3, '4': 1, '5': 1, '10': 'limitAmount'},
    {'1': 'currency', '3': 4, '4': 1, '5': 9, '10': 'currency'},
    {
      '1': 'remaining_credits',
      '3': 5,
      '4': 1,
      '5': 1,
      '10': 'remainingCredits'
    },
  ],
};

/// Descriptor for `ExtraUsageInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List extraUsageInfoDescriptor = $convert.base64Decode(
    'Cg5FeHRyYVVzYWdlSW5mbxIYCgdlbmFibGVkGAEgASgIUgdlbmFibGVkEh8KC3VzZWRfYW1vdW'
    '50GAIgASgBUgp1c2VkQW1vdW50EiEKDGxpbWl0X2Ftb3VudBgDIAEoAVILbGltaXRBbW91bnQS'
    'GgoIY3VycmVuY3kYBCABKAlSCGN1cnJlbmN5EisKEXJlbWFpbmluZ19jcmVkaXRzGAUgASgBUh'
    'ByZW1haW5pbmdDcmVkaXRz');

@$core.Deprecated('Use providerQuotaSnapshotDescriptor instead')
const ProviderQuotaSnapshot$json = {
  '1': 'ProviderQuotaSnapshot',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'harness_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'display_name', '3': 3, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'icon_key', '3': 4, '4': 1, '5': 9, '10': 'iconKey'},
    {
      '1': 'auth_state',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAuthState',
      '10': 'authState'
    },
    {
      '1': 'support_kind',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuotaSupportKind',
      '10': 'supportKind'
    },
    {
      '1': 'fetch_status',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuotaFetchStatus',
      '10': 'fetchStatus'
    },
    {'1': 'plan_label', '3': 8, '4': 1, '5': 9, '10': 'planLabel'},
    {'1': 'masked_account', '3': 9, '4': 1, '5': 9, '10': 'maskedAccount'},
    {
      '1': 'windows',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.QuotaWindow',
      '10': 'windows'
    },
    {
      '1': 'extra_usage',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ExtraUsageInfo',
      '10': 'extraUsage'
    },
    {'1': 'data_source', '3': 12, '4': 1, '5': 9, '10': 'dataSource'},
    {
      '1': 'fetched_at_unix_ms',
      '3': 13,
      '4': 1,
      '5': 3,
      '10': 'fetchedAtUnixMs'
    },
    {
      '1': 'cooldown_until_unix_ms',
      '3': 14,
      '4': 1,
      '5': 3,
      '10': 'cooldownUntilUnixMs'
    },
    {'1': 'status_message', '3': 15, '4': 1, '5': 9, '10': 'statusMessage'},
    {'1': 'diagnostic_code', '3': 16, '4': 1, '5': 9, '10': 'diagnosticCode'},
    {
      '1': 'range_local_usage',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'rangeLocalUsage'
    },
    {'1': 'range_turn_count', '3': 18, '4': 1, '5': 13, '10': 'rangeTurnCount'},
    {
      '1': 'range_session_count',
      '3': 19,
      '4': 1,
      '5': 13,
      '10': 'rangeSessionCount'
    },
    {
      '1': 'windows_complete',
      '3': 20,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'windowsComplete',
      '17': true
    },
    {'1': 'account_id', '3': 21, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 22, '4': 1, '5': 9, '10': 'accountLabel'},
    {
      '1': 'is_default_account',
      '3': 23,
      '4': 1,
      '5': 8,
      '10': 'isDefaultAccount'
    },
    {
      '1': 'account_identity_hash',
      '3': 24,
      '4': 1,
      '5': 9,
      '10': 'accountIdentityHash'
    },
  ],
  '8': [
    {'1': '_windows_complete'},
  ],
};

/// Descriptor for `ProviderQuotaSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List providerQuotaSnapshotDescriptor = $convert.base64Decode(
    'ChVQcm92aWRlclF1b3RhU25hcHNob3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySW'
    'QSPgoMaGFybmVzc19raW5kGAIgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVzc0tpbmRSC2hh'
    'cm5lc3NLaW5kEiEKDGRpc3BsYXlfbmFtZRgDIAEoCVILZGlzcGxheU5hbWUSGQoIaWNvbl9rZX'
    'kYBCABKAlSB2ljb25LZXkSPwoKYXV0aF9zdGF0ZRgFIAEoDjIgLnZlcmRvci5jb3JlLnYxLkhh'
    'cm5lc3NBdXRoU3RhdGVSCWF1dGhTdGF0ZRJDCgxzdXBwb3J0X2tpbmQYBiABKA4yIC52ZXJkb3'
    'IuY29yZS52MS5RdW90YVN1cHBvcnRLaW5kUgtzdXBwb3J0S2luZBJDCgxmZXRjaF9zdGF0dXMY'
    'ByABKA4yIC52ZXJkb3IuY29yZS52MS5RdW90YUZldGNoU3RhdHVzUgtmZXRjaFN0YXR1cxIdCg'
    'pwbGFuX2xhYmVsGAggASgJUglwbGFuTGFiZWwSJQoObWFza2VkX2FjY291bnQYCSABKAlSDW1h'
    'c2tlZEFjY291bnQSNQoHd2luZG93cxgKIAMoCzIbLnZlcmRvci5jb3JlLnYxLlF1b3RhV2luZG'
    '93Ugd3aW5kb3dzEj8KC2V4dHJhX3VzYWdlGAsgASgLMh4udmVyZG9yLmNvcmUudjEuRXh0cmFV'
    'c2FnZUluZm9SCmV4dHJhVXNhZ2USHwoLZGF0YV9zb3VyY2UYDCABKAlSCmRhdGFTb3VyY2USKw'
    'oSZmV0Y2hlZF9hdF91bml4X21zGA0gASgDUg9mZXRjaGVkQXRVbml4TXMSMwoWY29vbGRvd25f'
    'dW50aWxfdW5peF9tcxgOIAEoA1ITY29vbGRvd25VbnRpbFVuaXhNcxIlCg5zdGF0dXNfbWVzc2'
    'FnZRgPIAEoCVINc3RhdHVzTWVzc2FnZRInCg9kaWFnbm9zdGljX2NvZGUYECABKAlSDmRpYWdu'
    'b3N0aWNDb2RlEkgKEXJhbmdlX2xvY2FsX3VzYWdlGBEgASgLMhwudmVyZG9yLmNvcmUudjEuVX'
    'NhZ2VNZXRyaWNzUg9yYW5nZUxvY2FsVXNhZ2USKAoQcmFuZ2VfdHVybl9jb3VudBgSIAEoDVIO'
    'cmFuZ2VUdXJuQ291bnQSLgoTcmFuZ2Vfc2Vzc2lvbl9jb3VudBgTIAEoDVIRcmFuZ2VTZXNzaW'
    '9uQ291bnQSLgoQd2luZG93c19jb21wbGV0ZRgUIAEoCEgAUg93aW5kb3dzQ29tcGxldGWIAQES'
    'HQoKYWNjb3VudF9pZBgVIAEoCVIJYWNjb3VudElkEiMKDWFjY291bnRfbGFiZWwYFiABKAlSDG'
    'FjY291bnRMYWJlbBIsChJpc19kZWZhdWx0X2FjY291bnQYFyABKAhSEGlzRGVmYXVsdEFjY291'
    'bnQSMgoVYWNjb3VudF9pZGVudGl0eV9oYXNoGBggASgJUhNhY2NvdW50SWRlbnRpdHlIYXNoQh'
    'MKEV93aW5kb3dzX2NvbXBsZXRl');

@$core.Deprecated('Use usageDailyBucketDescriptor instead')
const UsageDailyBucket$json = {
  '1': 'UsageDailyBucket',
  '2': [
    {'1': 'day_key', '3': 1, '4': 1, '5': 9, '10': 'dayKey'},
    {
      '1': 'total',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'total'
    },
    {'1': 'turn_count', '3': 3, '4': 1, '5': 13, '10': 'turnCount'},
    {
      '1': 'by_provider',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UsageDailyBucket.ByProviderEntry',
      '10': 'byProvider'
    },
  ],
  '3': [UsageDailyBucket_ByProviderEntry$json],
};

@$core.Deprecated('Use usageDailyBucketDescriptor instead')
const UsageDailyBucket_ByProviderEntry$json = {
  '1': 'ByProviderEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `UsageDailyBucket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usageDailyBucketDescriptor = $convert.base64Decode(
    'ChBVc2FnZURhaWx5QnVja2V0EhcKB2RheV9rZXkYASABKAlSBmRheUtleRIyCgV0b3RhbBgCIA'
    'EoCzIcLnZlcmRvci5jb3JlLnYxLlVzYWdlTWV0cmljc1IFdG90YWwSHQoKdHVybl9jb3VudBgD'
    'IAEoDVIJdHVybkNvdW50ElEKC2J5X3Byb3ZpZGVyGAQgAygLMjAudmVyZG9yLmNvcmUudjEuVX'
    'NhZ2VEYWlseUJ1Y2tldC5CeVByb3ZpZGVyRW50cnlSCmJ5UHJvdmlkZXIaWwoPQnlQcm92aWRl'
    'ckVudHJ5EhAKA2tleRgBIAEoCVIDa2V5EjIKBXZhbHVlGAIgASgLMhwudmVyZG9yLmNvcmUudj'
    'EuVXNhZ2VNZXRyaWNzUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use modelUsageRowDescriptor instead')
const ModelUsageRow$json = {
  '1': 'ModelUsageRow',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'provider_display_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'providerDisplayName'
    },
    {'1': 'icon_key', '3': 3, '4': 1, '5': 9, '10': 'iconKey'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'usage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'usage'
    },
    {'1': 'turn_count', '3': 6, '4': 1, '5': 13, '10': 'turnCount'},
    {'1': 'cost_estimated', '3': 7, '4': 1, '5': 8, '10': 'costEstimated'},
    {'1': 'account_id', '3': 8, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 9, '4': 1, '5': 9, '10': 'accountLabel'},
  ],
};

/// Descriptor for `ModelUsageRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelUsageRowDescriptor = $convert.base64Decode(
    'Cg1Nb2RlbFVzYWdlUm93Eh8KC3Byb3ZpZGVyX2lkGAEgASgJUgpwcm92aWRlcklkEjIKFXByb3'
    'ZpZGVyX2Rpc3BsYXlfbmFtZRgCIAEoCVITcHJvdmlkZXJEaXNwbGF5TmFtZRIZCghpY29uX2tl'
    'eRgDIAEoCVIHaWNvbktleRIZCghtb2RlbF9pZBgEIAEoCVIHbW9kZWxJZBIyCgV1c2FnZRgFIA'
    'EoCzIcLnZlcmRvci5jb3JlLnYxLlVzYWdlTWV0cmljc1IFdXNhZ2USHQoKdHVybl9jb3VudBgG'
    'IAEoDVIJdHVybkNvdW50EiUKDmNvc3RfZXN0aW1hdGVkGAcgASgIUg1jb3N0RXN0aW1hdGVkEh'
    '0KCmFjY291bnRfaWQYCCABKAlSCWFjY291bnRJZBIjCg1hY2NvdW50X2xhYmVsGAkgASgJUgxh'
    'Y2NvdW50TGFiZWw=');

@$core.Deprecated('Use projectUsageRowDescriptor instead')
const ProjectUsageRow$json = {
  '1': 'ProjectUsageRow',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {
      '1': 'usage',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'usage'
    },
    {'1': 'session_count', '3': 4, '4': 1, '5': 13, '10': 'sessionCount'},
    {'1': 'turn_count', '3': 5, '4': 1, '5': 13, '10': 'turnCount'},
  ],
};

/// Descriptor for `ProjectUsageRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectUsageRowDescriptor = $convert.base64Decode(
    'Cg9Qcm9qZWN0VXNhZ2VSb3cSHQoKcHJvamVjdF9pZBgBIAEoCVIJcHJvamVjdElkEiEKDGRpc3'
    'BsYXlfbmFtZRgCIAEoCVILZGlzcGxheU5hbWUSMgoFdXNhZ2UYAyABKAsyHC52ZXJkb3IuY29y'
    'ZS52MS5Vc2FnZU1ldHJpY3NSBXVzYWdlEiMKDXNlc3Npb25fY291bnQYBCABKA1SDHNlc3Npb2'
    '5Db3VudBIdCgp0dXJuX2NvdW50GAUgASgNUgl0dXJuQ291bnQ=');

@$core.Deprecated('Use topUsageSessionRowDescriptor instead')
const TopUsageSessionRow$json = {
  '1': 'TopUsageSessionRow',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'project_name', '3': 3, '4': 1, '5': 9, '10': 'projectName'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'usage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'usage'
    },
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `TopUsageSessionRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List topUsageSessionRowDescriptor = $convert.base64Decode(
    'ChJUb3BVc2FnZVNlc3Npb25Sb3cSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEhQKBX'
    'RpdGxlGAIgASgJUgV0aXRsZRIhCgxwcm9qZWN0X25hbWUYAyABKAlSC3Byb2plY3ROYW1lEhkK'
    'CG1vZGVsX2lkGAQgASgJUgdtb2RlbElkEjIKBXVzYWdlGAUgASgLMhwudmVyZG9yLmNvcmUudj'
    'EuVXNhZ2VNZXRyaWNzUgV1c2FnZRImCg91cGRhdGVkX3VuaXhfbXMYBiABKANSDXVwZGF0ZWRV'
    'bml4TXM=');

@$core.Deprecated('Use usageLocalSummaryDescriptor instead')
const UsageLocalSummary$json = {
  '1': 'UsageLocalSummary',
  '2': [
    {
      '1': 'total',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'total'
    },
    {'1': 'cache_hit_rate', '3': 2, '4': 1, '5': 1, '10': 'cacheHitRate'},
    {'1': 'total_turns', '3': 3, '4': 1, '5': 13, '10': 'totalTurns'},
    {'1': 'active_sessions', '3': 4, '4': 1, '5': 13, '10': 'activeSessions'},
    {'1': 'active_providers', '3': 5, '4': 1, '5': 13, '10': 'activeProviders'},
    {
      '1': 'has_estimated_cost',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'hasEstimatedCost'
    },
  ],
};

/// Descriptor for `UsageLocalSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usageLocalSummaryDescriptor = $convert.base64Decode(
    'ChFVc2FnZUxvY2FsU3VtbWFyeRIyCgV0b3RhbBgBIAEoCzIcLnZlcmRvci5jb3JlLnYxLlVzYW'
    'dlTWV0cmljc1IFdG90YWwSJAoOY2FjaGVfaGl0X3JhdGUYAiABKAFSDGNhY2hlSGl0UmF0ZRIf'
    'Cgt0b3RhbF90dXJucxgDIAEoDVIKdG90YWxUdXJucxInCg9hY3RpdmVfc2Vzc2lvbnMYBCABKA'
    '1SDmFjdGl2ZVNlc3Npb25zEikKEGFjdGl2ZV9wcm92aWRlcnMYBSABKA1SD2FjdGl2ZVByb3Zp'
    'ZGVycxIsChJoYXNfZXN0aW1hdGVkX2Nvc3QYBiABKAhSEGhhc0VzdGltYXRlZENvc3Q=');

@$core.Deprecated('Use getUsageOverviewRequestDescriptor instead')
const GetUsageOverviewRequest$json = {
  '1': 'GetUsageOverviewRequest',
  '2': [
    {
      '1': 'range',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.UsageTimeRange',
      '10': 'range'
    },
    {'1': 'tz_offset_minutes', '3': 2, '4': 1, '5': 5, '10': 'tzOffsetMinutes'},
    {
      '1': 'include_unsigned_providers',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'includeUnsignedProviders'
    },
  ],
};

/// Descriptor for `GetUsageOverviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getUsageOverviewRequestDescriptor = $convert.base64Decode(
    'ChdHZXRVc2FnZU92ZXJ2aWV3UmVxdWVzdBI0CgVyYW5nZRgBIAEoDjIeLnZlcmRvci5jb3JlLn'
    'YxLlVzYWdlVGltZVJhbmdlUgVyYW5nZRIqChF0el9vZmZzZXRfbWludXRlcxgCIAEoBVIPdHpP'
    'ZmZzZXRNaW51dGVzEjwKGmluY2x1ZGVfdW5zaWduZWRfcHJvdmlkZXJzGAMgASgIUhhpbmNsdW'
    'RlVW5zaWduZWRQcm92aWRlcnM=');

@$core.Deprecated('Use getUsageOverviewResponseDescriptor instead')
const GetUsageOverviewResponse$json = {
  '1': 'GetUsageOverviewResponse',
  '2': [
    {
      '1': 'providers',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProviderQuotaSnapshot',
      '10': 'providers'
    },
    {
      '1': 'unsigned_provider_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'unsignedProviderCount'
    },
    {
      '1': 'local_summary',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageLocalSummary',
      '10': 'localSummary'
    },
    {
      '1': 'daily_buckets',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UsageDailyBucket',
      '10': 'dailyBuckets'
    },
    {
      '1': 'top_models',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelUsageRow',
      '10': 'topModels'
    },
    {
      '1': 'top_projects',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProjectUsageRow',
      '10': 'topProjects'
    },
    {
      '1': 'generated_at_unix_ms',
      '3': 7,
      '4': 1,
      '5': 3,
      '10': 'generatedAtUnixMs'
    },
  ],
};

/// Descriptor for `GetUsageOverviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getUsageOverviewResponseDescriptor = $convert.base64Decode(
    'ChhHZXRVc2FnZU92ZXJ2aWV3UmVzcG9uc2USQwoJcHJvdmlkZXJzGAEgAygLMiUudmVyZG9yLm'
    'NvcmUudjEuUHJvdmlkZXJRdW90YVNuYXBzaG90Uglwcm92aWRlcnMSNgoXdW5zaWduZWRfcHJv'
    'dmlkZXJfY291bnQYAiABKA1SFXVuc2lnbmVkUHJvdmlkZXJDb3VudBJGCg1sb2NhbF9zdW1tYX'
    'J5GAMgASgLMiEudmVyZG9yLmNvcmUudjEuVXNhZ2VMb2NhbFN1bW1hcnlSDGxvY2FsU3VtbWFy'
    'eRJFCg1kYWlseV9idWNrZXRzGAQgAygLMiAudmVyZG9yLmNvcmUudjEuVXNhZ2VEYWlseUJ1Y2'
    'tldFIMZGFpbHlCdWNrZXRzEjwKCnRvcF9tb2RlbHMYBSADKAsyHS52ZXJkb3IuY29yZS52MS5N'
    'b2RlbFVzYWdlUm93Ugl0b3BNb2RlbHMSQgoMdG9wX3Byb2plY3RzGAYgAygLMh8udmVyZG9yLm'
    'NvcmUudjEuUHJvamVjdFVzYWdlUm93Ugt0b3BQcm9qZWN0cxIvChRnZW5lcmF0ZWRfYXRfdW5p'
    'eF9tcxgHIAEoA1IRZ2VuZXJhdGVkQXRVbml4TXM=');

@$core.Deprecated('Use refreshProviderQuotaRequestDescriptor instead')
const RefreshProviderQuotaRequest$json = {
  '1': 'RefreshProviderQuotaRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'force', '3': 2, '4': 1, '5': 8, '10': 'force'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `RefreshProviderQuotaRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshProviderQuotaRequestDescriptor =
    $convert.base64Decode(
        'ChtSZWZyZXNoUHJvdmlkZXJRdW90YVJlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
        'ZpZGVySWQSFAoFZm9yY2UYAiABKAhSBWZvcmNlEh0KCmFjY291bnRfaWQYAyABKAlSCWFjY291'
        'bnRJZA==');

@$core.Deprecated('Use refreshProviderQuotaResponseDescriptor instead')
const RefreshProviderQuotaResponse$json = {
  '1': 'RefreshProviderQuotaResponse',
  '2': [
    {
      '1': 'providers',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProviderQuotaSnapshot',
      '10': 'providers'
    },
    {'1': 'refreshed_count', '3': 2, '4': 1, '5': 13, '10': 'refreshedCount'},
    {
      '1': 'skipped_cooldown_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'skippedCooldownCount'
    },
  ],
};

/// Descriptor for `RefreshProviderQuotaResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshProviderQuotaResponseDescriptor = $convert.base64Decode(
    'ChxSZWZyZXNoUHJvdmlkZXJRdW90YVJlc3BvbnNlEkMKCXByb3ZpZGVycxgBIAMoCzIlLnZlcm'
    'Rvci5jb3JlLnYxLlByb3ZpZGVyUXVvdGFTbmFwc2hvdFIJcHJvdmlkZXJzEicKD3JlZnJlc2hl'
    'ZF9jb3VudBgCIAEoDVIOcmVmcmVzaGVkQ291bnQSNAoWc2tpcHBlZF9jb29sZG93bl9jb3VudB'
    'gDIAEoDVIUc2tpcHBlZENvb2xkb3duQ291bnQ=');

@$core.Deprecated('Use getProviderUsageDetailRequestDescriptor instead')
const GetProviderUsageDetailRequest$json = {
  '1': 'GetProviderUsageDetailRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'range',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.UsageTimeRange',
      '10': 'range'
    },
    {'1': 'tz_offset_minutes', '3': 3, '4': 1, '5': 5, '10': 'tzOffsetMinutes'},
    {'1': 'account_id', '3': 4, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `GetProviderUsageDetailRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProviderUsageDetailRequestDescriptor = $convert.base64Decode(
    'Ch1HZXRQcm92aWRlclVzYWdlRGV0YWlsUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcH'
    'JvdmlkZXJJZBI0CgVyYW5nZRgCIAEoDjIeLnZlcmRvci5jb3JlLnYxLlVzYWdlVGltZVJhbmdl'
    'UgVyYW5nZRIqChF0el9vZmZzZXRfbWludXRlcxgDIAEoBVIPdHpPZmZzZXRNaW51dGVzEh0KCm'
    'FjY291bnRfaWQYBCABKAlSCWFjY291bnRJZA==');

@$core.Deprecated('Use getProviderUsageDetailResponseDescriptor instead')
const GetProviderUsageDetailResponse$json = {
  '1': 'GetProviderUsageDetailResponse',
  '2': [
    {
      '1': 'snapshot',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProviderQuotaSnapshot',
      '10': 'snapshot'
    },
    {
      '1': 'models',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelUsageRow',
      '10': 'models'
    },
    {
      '1': 'top_sessions',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TopUsageSessionRow',
      '10': 'topSessions'
    },
    {
      '1': 'daily_buckets',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UsageDailyBucket',
      '10': 'dailyBuckets'
    },
  ],
};

/// Descriptor for `GetProviderUsageDetailResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProviderUsageDetailResponseDescriptor = $convert.base64Decode(
    'Ch5HZXRQcm92aWRlclVzYWdlRGV0YWlsUmVzcG9uc2USQQoIc25hcHNob3QYASABKAsyJS52ZX'
    'Jkb3IuY29yZS52MS5Qcm92aWRlclF1b3RhU25hcHNob3RSCHNuYXBzaG90EjUKBm1vZGVscxgC'
    'IAMoCzIdLnZlcmRvci5jb3JlLnYxLk1vZGVsVXNhZ2VSb3dSBm1vZGVscxJFCgx0b3Bfc2Vzc2'
    'lvbnMYAyADKAsyIi52ZXJkb3IuY29yZS52MS5Ub3BVc2FnZVNlc3Npb25Sb3dSC3RvcFNlc3Np'
    'b25zEkUKDWRhaWx5X2J1Y2tldHMYBCADKAsyIC52ZXJkb3IuY29yZS52MS5Vc2FnZURhaWx5Qn'
    'Vja2V0UgxkYWlseUJ1Y2tldHM=');
