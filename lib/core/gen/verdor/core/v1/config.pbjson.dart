// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/config.proto.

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

@$core.Deprecated('Use modelCostConfigDescriptor instead')
const ModelCostConfig$json = {
  '1': 'ModelCostConfig',
  '2': [
    {'1': 'input', '3': 1, '4': 1, '5': 1, '10': 'input'},
    {'1': 'output', '3': 2, '4': 1, '5': 1, '10': 'output'},
    {'1': 'cache_read', '3': 3, '4': 1, '5': 1, '10': 'cacheRead'},
    {'1': 'cache_write', '3': 4, '4': 1, '5': 1, '10': 'cacheWrite'},
  ],
};

/// Descriptor for `ModelCostConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelCostConfigDescriptor = $convert.base64Decode(
    'Cg9Nb2RlbENvc3RDb25maWcSFAoFaW5wdXQYASABKAFSBWlucHV0EhYKBm91dHB1dBgCIAEoAV'
    'IGb3V0cHV0Eh0KCmNhY2hlX3JlYWQYAyABKAFSCWNhY2hlUmVhZBIfCgtjYWNoZV93cml0ZRgE'
    'IAEoAVIKY2FjaGVXcml0ZQ==');

@$core.Deprecated('Use modelDefinitionDescriptor instead')
const ModelDefinition$json = {
  '1': 'ModelDefinition',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'reasoning', '3': 3, '4': 1, '5': 8, '10': 'reasoning'},
    {'1': 'input', '3': 4, '4': 3, '5': 9, '10': 'input'},
    {'1': 'context_window', '3': 5, '4': 1, '5': 4, '10': 'contextWindow'},
    {'1': 'max_tokens', '3': 6, '4': 1, '5': 4, '10': 'maxTokens'},
    {
      '1': 'cost',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelCostConfig',
      '10': 'cost'
    },
    {'1': 'api', '3': 8, '4': 1, '5': 9, '10': 'api'},
    {'1': 'base_url', '3': 9, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'output', '3': 10, '4': 3, '5': 9, '10': 'output'},
    {'1': 'attachment', '3': 11, '4': 1, '5': 8, '10': 'attachment'},
    {'1': 'tool_call', '3': 12, '4': 1, '5': 8, '10': 'toolCall'},
    {
      '1': 'structured_output',
      '3': 13,
      '4': 1,
      '5': 8,
      '10': 'structuredOutput'
    },
    {
      '1': 'reasoning_efforts',
      '3': 14,
      '4': 3,
      '5': 9,
      '10': 'reasoningEfforts'
    },
    {'1': 'input_limit', '3': 15, '4': 1, '5': 4, '10': 'inputLimit'},
    {'1': 'status', '3': 16, '4': 1, '5': 9, '10': 'status'},
    {'1': 'canonical_id', '3': 17, '4': 1, '5': 9, '10': 'canonicalId'},
    {'1': 'catalog_ref', '3': 18, '4': 1, '5': 9, '10': 'catalogRef'},
    {'1': 'match_source', '3': 19, '4': 1, '5': 9, '10': 'matchSource'},
    {
      '1': 'cached_context_window',
      '3': 20,
      '4': 1,
      '5': 4,
      '10': 'cachedContextWindow'
    },
  ],
};

/// Descriptor for `ModelDefinition`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelDefinitionDescriptor = $convert.base64Decode(
    'Cg9Nb2RlbERlZmluaXRpb24SDgoCaWQYASABKAlSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSHA'
    'oJcmVhc29uaW5nGAMgASgIUglyZWFzb25pbmcSFAoFaW5wdXQYBCADKAlSBWlucHV0EiUKDmNv'
    'bnRleHRfd2luZG93GAUgASgEUg1jb250ZXh0V2luZG93Eh0KCm1heF90b2tlbnMYBiABKARSCW'
    '1heFRva2VucxIzCgRjb3N0GAcgASgLMh8udmVyZG9yLmNvcmUudjEuTW9kZWxDb3N0Q29uZmln'
    'UgRjb3N0EhAKA2FwaRgIIAEoCVIDYXBpEhkKCGJhc2VfdXJsGAkgASgJUgdiYXNlVXJsEhYKBm'
    '91dHB1dBgKIAMoCVIGb3V0cHV0Eh4KCmF0dGFjaG1lbnQYCyABKAhSCmF0dGFjaG1lbnQSGwoJ'
    'dG9vbF9jYWxsGAwgASgIUgh0b29sQ2FsbBIrChFzdHJ1Y3R1cmVkX291dHB1dBgNIAEoCFIQc3'
    'RydWN0dXJlZE91dHB1dBIrChFyZWFzb25pbmdfZWZmb3J0cxgOIAMoCVIQcmVhc29uaW5nRWZm'
    'b3J0cxIfCgtpbnB1dF9saW1pdBgPIAEoBFIKaW5wdXRMaW1pdBIWCgZzdGF0dXMYECABKAlSBn'
    'N0YXR1cxIhCgxjYW5vbmljYWxfaWQYESABKAlSC2Nhbm9uaWNhbElkEh8KC2NhdGFsb2dfcmVm'
    'GBIgASgJUgpjYXRhbG9nUmVmEiEKDG1hdGNoX3NvdXJjZRgTIAEoCVILbWF0Y2hTb3VyY2USMg'
    'oVY2FjaGVkX2NvbnRleHRfd2luZG93GBQgASgEUhNjYWNoZWRDb250ZXh0V2luZG93');

@$core.Deprecated('Use modelMetadataQueryDescriptor instead')
const ModelMetadataQuery$json = {
  '1': 'ModelMetadataQuery',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `ModelMetadataQuery`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelMetadataQueryDescriptor = $convert.base64Decode(
    'ChJNb2RlbE1ldGFkYXRhUXVlcnkSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySWQSGQ'
    'oIbW9kZWxfaWQYAiABKAlSB21vZGVsSWQSHQoKYWNjb3VudF9pZBgDIAEoCVIJYWNjb3VudElk');

@$core.Deprecated('Use resolvedModelMetadataDescriptor instead')
const ResolvedModelMetadata$json = {
  '1': 'ResolvedModelMetadata',
  '2': [
    {'1': 'query_provider_id', '3': 1, '4': 1, '5': 9, '10': 'queryProviderId'},
    {'1': 'query_model_id', '3': 2, '4': 1, '5': 9, '10': 'queryModelId'},
    {'1': 'matched', '3': 3, '4': 1, '5': 8, '10': 'matched'},
    {'1': 'matched_provider', '3': 4, '4': 1, '5': 9, '10': 'matchedProvider'},
    {
      '1': 'model',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelDefinition',
      '10': 'model'
    },
    {'1': 'match_source', '3': 6, '4': 1, '5': 9, '10': 'matchSource'},
    {'1': 'catalog_ref', '3': 7, '4': 1, '5': 9, '10': 'catalogRef'},
    {
      '1': 'candidates',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogCandidate',
      '10': 'candidates'
    },
  ],
};

/// Descriptor for `ResolvedModelMetadata`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvedModelMetadataDescriptor = $convert.base64Decode(
    'ChVSZXNvbHZlZE1vZGVsTWV0YWRhdGESKgoRcXVlcnlfcHJvdmlkZXJfaWQYASABKAlSD3F1ZX'
    'J5UHJvdmlkZXJJZBIkCg5xdWVyeV9tb2RlbF9pZBgCIAEoCVIMcXVlcnlNb2RlbElkEhgKB21h'
    'dGNoZWQYAyABKAhSB21hdGNoZWQSKQoQbWF0Y2hlZF9wcm92aWRlchgEIAEoCVIPbWF0Y2hlZF'
    'Byb3ZpZGVyEjUKBW1vZGVsGAUgASgLMh8udmVyZG9yLmNvcmUudjEuTW9kZWxEZWZpbml0aW9u'
    'UgVtb2RlbBIhCgxtYXRjaF9zb3VyY2UYBiABKAlSC21hdGNoU291cmNlEh8KC2NhdGFsb2dfcm'
    'VmGAcgASgJUgpjYXRhbG9nUmVmEkUKCmNhbmRpZGF0ZXMYCCADKAsyJS52ZXJkb3IuY29yZS52'
    'MS5Nb2RlbENhdGFsb2dDYW5kaWRhdGVSCmNhbmRpZGF0ZXM=');

@$core.Deprecated('Use resolveModelMetadataRequestDescriptor instead')
const ResolveModelMetadataRequest$json = {
  '1': 'ResolveModelMetadataRequest',
  '2': [
    {
      '1': 'queries',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelMetadataQuery',
      '10': 'queries'
    },
    {'1': 'refresh_catalog', '3': 2, '4': 1, '5': 8, '10': 'refreshCatalog'},
  ],
};

/// Descriptor for `ResolveModelMetadataRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveModelMetadataRequestDescriptor =
    $convert.base64Decode(
        'ChtSZXNvbHZlTW9kZWxNZXRhZGF0YVJlcXVlc3QSPAoHcXVlcmllcxgBIAMoCzIiLnZlcmRvci'
        '5jb3JlLnYxLk1vZGVsTWV0YWRhdGFRdWVyeVIHcXVlcmllcxInCg9yZWZyZXNoX2NhdGFsb2cY'
        'AiABKAhSDnJlZnJlc2hDYXRhbG9n');

@$core.Deprecated('Use resolveModelMetadataResponseDescriptor instead')
const ResolveModelMetadataResponse$json = {
  '1': 'ResolveModelMetadataResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ResolvedModelMetadata',
      '10': 'results'
    },
    {
      '1': 'catalog_updated_unix_ms',
      '3': 2,
      '4': 1,
      '5': 3,
      '10': 'catalogUpdatedUnixMs'
    },
    {
      '1': 'catalog_model_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'catalogModelCount'
    },
    {'1': 'catalog_source', '3': 4, '4': 1, '5': 9, '10': 'catalogSource'},
  ],
};

/// Descriptor for `ResolveModelMetadataResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveModelMetadataResponseDescriptor = $convert.base64Decode(
    'ChxSZXNvbHZlTW9kZWxNZXRhZGF0YVJlc3BvbnNlEj8KB3Jlc3VsdHMYASADKAsyJS52ZXJkb3'
    'IuY29yZS52MS5SZXNvbHZlZE1vZGVsTWV0YWRhdGFSB3Jlc3VsdHMSNQoXY2F0YWxvZ191cGRh'
    'dGVkX3VuaXhfbXMYAiABKANSFGNhdGFsb2dVcGRhdGVkVW5peE1zEi4KE2NhdGFsb2dfbW9kZW'
    'xfY291bnQYAyABKA1SEWNhdGFsb2dNb2RlbENvdW50EiUKDmNhdGFsb2dfc291cmNlGAQgASgJ'
    'Ug1jYXRhbG9nU291cmNl');

@$core.Deprecated('Use modelProviderSummaryDescriptor instead')
const ModelProviderSummary$json = {
  '1': 'ModelProviderSummary',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'base_url', '3': 2, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'api', '3': 3, '4': 1, '5': 9, '10': 'api'},
    {'1': 'auth_configured', '3': 4, '4': 1, '5': 8, '10': 'authConfigured'},
    {'1': 'auth_type', '3': 5, '4': 1, '5': 9, '10': 'authType'},
    {
      '1': 'auth_expires_unix_ms',
      '3': 6,
      '4': 1,
      '5': 3,
      '10': 'authExpiresUnixMs'
    },
    {
      '1': 'models',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelDefinition',
      '10': 'models'
    },
    {'1': 'display_name', '3': 8, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'preset_id', '3': 9, '4': 1, '5': 9, '10': 'presetId'},
    {'1': 'auth_optional', '3': 10, '4': 1, '5': 8, '10': 'authOptional'},
    {'1': 'auth_hint', '3': 11, '4': 1, '5': 9, '10': 'authHint'},
    {
      '1': 'custom_header_keys',
      '3': 12,
      '4': 3,
      '5': 9,
      '10': 'customHeaderKeys'
    },
  ],
};

/// Descriptor for `ModelProviderSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelProviderSummaryDescriptor = $convert.base64Decode(
    'ChRNb2RlbFByb3ZpZGVyU3VtbWFyeRIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZXJJZB'
    'IZCghiYXNlX3VybBgCIAEoCVIHYmFzZVVybBIQCgNhcGkYAyABKAlSA2FwaRInCg9hdXRoX2Nv'
    'bmZpZ3VyZWQYBCABKAhSDmF1dGhDb25maWd1cmVkEhsKCWF1dGhfdHlwZRgFIAEoCVIIYXV0aF'
    'R5cGUSLwoUYXV0aF9leHBpcmVzX3VuaXhfbXMYBiABKANSEWF1dGhFeHBpcmVzVW5peE1zEjcK'
    'Bm1vZGVscxgHIAMoCzIfLnZlcmRvci5jb3JlLnYxLk1vZGVsRGVmaW5pdGlvblIGbW9kZWxzEi'
    'EKDGRpc3BsYXlfbmFtZRgIIAEoCVILZGlzcGxheU5hbWUSGwoJcHJlc2V0X2lkGAkgASgJUghw'
    'cmVzZXRJZBIjCg1hdXRoX29wdGlvbmFsGAogASgIUgxhdXRoT3B0aW9uYWwSGwoJYXV0aF9oaW'
    '50GAsgASgJUghhdXRoSGludBIsChJjdXN0b21faGVhZGVyX2tleXMYDCADKAlSEGN1c3RvbUhl'
    'YWRlcktleXM=');

@$core.Deprecated('Use bambooCapabilitiesConfigDescriptor instead')
const BambooCapabilitiesConfig$json = {
  '1': 'BambooCapabilitiesConfig',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'provider_id', '3': 2, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 3, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'thinking_level', '3': 4, '4': 1, '5': 9, '10': 'thinkingLevel'},
    {
      '1': 'features',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BambooCapabilitiesConfig.FeaturesEntry',
      '10': 'features'
    },
    {'1': 'output_locale', '3': 6, '4': 1, '5': 9, '10': 'outputLocale'},
  ],
  '3': [BambooCapabilitiesConfig_FeaturesEntry$json],
};

@$core.Deprecated('Use bambooCapabilitiesConfigDescriptor instead')
const BambooCapabilitiesConfig_FeaturesEntry$json = {
  '1': 'FeaturesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 8, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `BambooCapabilitiesConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bambooCapabilitiesConfigDescriptor = $convert.base64Decode(
    'ChhCYW1ib29DYXBhYmlsaXRpZXNDb25maWcSGAoHZW5hYmxlZBgBIAEoCFIHZW5hYmxlZBIfCg'
    'twcm92aWRlcl9pZBgCIAEoCVIKcHJvdmlkZXJJZBIZCghtb2RlbF9pZBgDIAEoCVIHbW9kZWxJ'
    'ZBIlCg50aGlua2luZ19sZXZlbBgEIAEoCVINdGhpbmtpbmdMZXZlbBJSCghmZWF0dXJlcxgFIA'
    'MoCzI2LnZlcmRvci5jb3JlLnYxLkJhbWJvb0NhcGFiaWxpdGllc0NvbmZpZy5GZWF0dXJlc0Vu'
    'dHJ5UghmZWF0dXJlcxIjCg1vdXRwdXRfbG9jYWxlGAYgASgJUgxvdXRwdXRMb2NhbGUaOwoNRm'
    'VhdHVyZXNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCFIFdmFsdWU6AjgB');

@$core.Deprecated('Use harnessConfigSummaryDescriptor instead')
const HarnessConfigSummary$json = {
  '1': 'HarnessConfigSummary',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'kind'
    },
    {'1': 'enabled', '3': 2, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'binary_path', '3': 3, '4': 1, '5': 9, '10': 'binaryPath'},
    {
      '1': 'default_permission_mode',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'defaultPermissionMode'
    },
    {'1': 'inject_verdor_api', '3': 5, '4': 1, '5': 8, '10': 'injectVerdorApi'},
    {
      '1': 'options',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessConfigSummary.OptionsEntry',
      '10': 'options'
    },
    {
      '1': 'isolation_mode',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessIsolationMode',
      '10': 'isolationMode'
    },
    {'1': 'provider_id', '3': 8, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'default_account_id',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'defaultAccountId'
    },
    {'1': 'account_count', '3': 10, '4': 1, '5': 13, '10': 'accountCount'},
  ],
  '3': [HarnessConfigSummary_OptionsEntry$json],
};

@$core.Deprecated('Use harnessConfigSummaryDescriptor instead')
const HarnessConfigSummary_OptionsEntry$json = {
  '1': 'OptionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `HarnessConfigSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessConfigSummaryDescriptor = $convert.base64Decode(
    'ChRIYXJuZXNzQ29uZmlnU3VtbWFyeRIvCgRraW5kGAEgASgOMhsudmVyZG9yLmNvcmUudjEuSG'
    'FybmVzc0tpbmRSBGtpbmQSGAoHZW5hYmxlZBgCIAEoCFIHZW5hYmxlZBIfCgtiaW5hcnlfcGF0'
    'aBgDIAEoCVIKYmluYXJ5UGF0aBI2ChdkZWZhdWx0X3Blcm1pc3Npb25fbW9kZRgEIAEoCVIVZG'
    'VmYXVsdFBlcm1pc3Npb25Nb2RlEioKEWluamVjdF92ZXJkb3JfYXBpGAUgASgIUg9pbmplY3RW'
    'ZXJkb3JBcGkSSwoHb3B0aW9ucxgGIAMoCzIxLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NDb25maW'
    'dTdW1tYXJ5Lk9wdGlvbnNFbnRyeVIHb3B0aW9ucxJLCg5pc29sYXRpb25fbW9kZRgHIAEoDjIk'
    'LnZlcmRvci5jb3JlLnYxLkhhcm5lc3NJc29sYXRpb25Nb2RlUg1pc29sYXRpb25Nb2RlEh8KC3'
    'Byb3ZpZGVyX2lkGAggASgJUgpwcm92aWRlcklkEiwKEmRlZmF1bHRfYWNjb3VudF9pZBgJIAEo'
    'CVIQZGVmYXVsdEFjY291bnRJZBIjCg1hY2NvdW50X2NvdW50GAogASgNUgxhY2NvdW50Q291bn'
    'QaOgoMT3B0aW9uc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1'
    'ZToCOAE=');

@$core.Deprecated('Use customAcpProviderSummaryDescriptor instead')
const CustomAcpProviderSummary$json = {
  '1': 'CustomAcpProviderSummary',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'slug', '3': 2, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'display_name', '3': 3, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'command', '3': 4, '4': 1, '5': 9, '10': 'command'},
    {'1': 'args', '3': 5, '4': 3, '5': 9, '10': 'args'},
    {'1': 'env_keys', '3': 6, '4': 3, '5': 9, '10': 'envKeys'},
    {
      '1': 'allow_multiplexing',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'allowMultiplexing'
    },
    {'1': 'enabled', '3': 8, '4': 1, '5': 8, '10': 'enabled'},
  ],
};

/// Descriptor for `CustomAcpProviderSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customAcpProviderSummaryDescriptor = $convert.base64Decode(
    'ChhDdXN0b21BY3BQcm92aWRlclN1bW1hcnkSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZG'
    'VySWQSEgoEc2x1ZxgCIAEoCVIEc2x1ZxIhCgxkaXNwbGF5X25hbWUYAyABKAlSC2Rpc3BsYXlO'
    'YW1lEhgKB2NvbW1hbmQYBCABKAlSB2NvbW1hbmQSEgoEYXJncxgFIAMoCVIEYXJncxIZCghlbn'
    'Zfa2V5cxgGIAMoCVIHZW52S2V5cxItChJhbGxvd19tdWx0aXBsZXhpbmcYByABKAhSEWFsbG93'
    'TXVsdGlwbGV4aW5nEhgKB2VuYWJsZWQYCCABKAhSB2VuYWJsZWQ=');

@$core.Deprecated('Use browserAllowedDomainsDescriptor instead')
const BrowserAllowedDomains$json = {
  '1': 'BrowserAllowedDomains',
  '2': [
    {'1': 'hosts', '3': 1, '4': 3, '5': 9, '10': 'hosts'},
  ],
};

/// Descriptor for `BrowserAllowedDomains`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserAllowedDomainsDescriptor =
    $convert.base64Decode(
        'ChVCcm93c2VyQWxsb3dlZERvbWFpbnMSFAoFaG9zdHMYASADKAlSBWhvc3Rz');

@$core.Deprecated('Use computerAllowedAppsDescriptor instead')
const ComputerAllowedApps$json = {
  '1': 'ComputerAllowedApps',
  '2': [
    {'1': 'app_ids', '3': 1, '4': 3, '5': 9, '10': 'appIds'},
  ],
};

/// Descriptor for `ComputerAllowedApps`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerAllowedAppsDescriptor =
    $convert.base64Decode(
        'ChNDb21wdXRlckFsbG93ZWRBcHBzEhcKB2FwcF9pZHMYASADKAlSBmFwcElkcw==');

@$core.Deprecated('Use directAdvertiseAddrsDescriptor instead')
const DirectAdvertiseAddrs$json = {
  '1': 'DirectAdvertiseAddrs',
  '2': [
    {'1': 'addrs', '3': 1, '4': 3, '5': 9, '10': 'addrs'},
  ],
};

/// Descriptor for `DirectAdvertiseAddrs`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directAdvertiseAddrsDescriptor =
    $convert.base64Decode(
        'ChREaXJlY3RBZHZlcnRpc2VBZGRycxIUCgVhZGRycxgBIAMoCVIFYWRkcnM=');

@$core.Deprecated('Use customDiscoveryDirsDescriptor instead')
const CustomDiscoveryDirs$json = {
  '1': 'CustomDiscoveryDirs',
  '2': [
    {'1': 'dirs', '3': 1, '4': 3, '5': 9, '10': 'dirs'},
  ],
};

/// Descriptor for `CustomDiscoveryDirs`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customDiscoveryDirsDescriptor = $convert
    .base64Decode('ChNDdXN0b21EaXNjb3ZlcnlEaXJzEhIKBGRpcnMYASADKAlSBGRpcnM=');

@$core.Deprecated('Use localMarketProvidersSummaryDescriptor instead')
const LocalMarketProvidersSummary$json = {
  '1': 'LocalMarketProvidersSummary',
  '2': [
    {'1': 'claude_code', '3': 1, '4': 1, '5': 8, '10': 'claudeCode'},
    {'1': 'codex', '3': 2, '4': 1, '5': 8, '10': 'codex'},
  ],
};

/// Descriptor for `LocalMarketProvidersSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List localMarketProvidersSummaryDescriptor =
    $convert.base64Decode(
        'ChtMb2NhbE1hcmtldFByb3ZpZGVyc1N1bW1hcnkSHwoLY2xhdWRlX2NvZGUYASABKAhSCmNsYX'
        'VkZUNvZGUSFAoFY29kZXgYAiABKAhSBWNvZGV4');

@$core.Deprecated('Use localMarketProvidersPatchDescriptor instead')
const LocalMarketProvidersPatch$json = {
  '1': 'LocalMarketProvidersPatch',
  '2': [
    {
      '1': 'claude_code',
      '3': 1,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'claudeCode',
      '17': true
    },
    {'1': 'codex', '3': 2, '4': 1, '5': 8, '9': 1, '10': 'codex', '17': true},
  ],
  '8': [
    {'1': '_claude_code'},
    {'1': '_codex'},
  ],
};

/// Descriptor for `LocalMarketProvidersPatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List localMarketProvidersPatchDescriptor = $convert.base64Decode(
    'ChlMb2NhbE1hcmtldFByb3ZpZGVyc1BhdGNoEiQKC2NsYXVkZV9jb2RlGAEgASgISABSCmNsYX'
    'VkZUNvZGWIAQESGQoFY29kZXgYAiABKAhIAVIFY29kZXiIAQFCDgoMX2NsYXVkZV9jb2RlQggK'
    'Bl9jb2RleA==');

@$core.Deprecated('Use ecosystemDiscoveryFlagsDescriptor instead')
const EcosystemDiscoveryFlags$json = {
  '1': 'EcosystemDiscoveryFlags',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'skills', '3': 2, '4': 1, '5': 8, '10': 'skills'},
    {'1': 'plugins', '3': 3, '4': 1, '5': 8, '10': 'plugins'},
    {'1': 'mcp', '3': 4, '4': 1, '5': 8, '10': 'mcp'},
  ],
};

/// Descriptor for `EcosystemDiscoveryFlags`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ecosystemDiscoveryFlagsDescriptor = $convert.base64Decode(
    'ChdFY29zeXN0ZW1EaXNjb3ZlcnlGbGFncxIYCgdlbmFibGVkGAEgASgIUgdlbmFibGVkEhYKBn'
    'NraWxscxgCIAEoCFIGc2tpbGxzEhgKB3BsdWdpbnMYAyABKAhSB3BsdWdpbnMSEAoDbWNwGAQg'
    'ASgIUgNtY3A=');

@$core.Deprecated('Use ecosystemDiscoveryFlagsPatchDescriptor instead')
const EcosystemDiscoveryFlagsPatch$json = {
  '1': 'EcosystemDiscoveryFlagsPatch',
  '2': [
    {
      '1': 'enabled',
      '3': 1,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'enabled',
      '17': true
    },
    {'1': 'skills', '3': 2, '4': 1, '5': 8, '9': 1, '10': 'skills', '17': true},
    {
      '1': 'plugins',
      '3': 3,
      '4': 1,
      '5': 8,
      '9': 2,
      '10': 'plugins',
      '17': true
    },
    {'1': 'mcp', '3': 4, '4': 1, '5': 8, '9': 3, '10': 'mcp', '17': true},
  ],
  '8': [
    {'1': '_enabled'},
    {'1': '_skills'},
    {'1': '_plugins'},
    {'1': '_mcp'},
  ],
};

/// Descriptor for `EcosystemDiscoveryFlagsPatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ecosystemDiscoveryFlagsPatchDescriptor = $convert.base64Decode(
    'ChxFY29zeXN0ZW1EaXNjb3ZlcnlGbGFnc1BhdGNoEh0KB2VuYWJsZWQYASABKAhIAFIHZW5hYm'
    'xlZIgBARIbCgZza2lsbHMYAiABKAhIAVIGc2tpbGxziAEBEh0KB3BsdWdpbnMYAyABKAhIAlIH'
    'cGx1Z2luc4gBARIVCgNtY3AYBCABKAhIA1IDbWNwiAEBQgoKCF9lbmFibGVkQgkKB19za2lsbH'
    'NCCgoIX3BsdWdpbnNCBgoEX21jcA==');

@$core.Deprecated('Use marketplaceSettingsSummaryDescriptor instead')
const MarketplaceSettingsSummary$json = {
  '1': 'MarketplaceSettingsSummary',
  '2': [
    {'1': 'plugins_enabled', '3': 1, '4': 1, '5': 8, '10': 'pluginsEnabled'},
    {'1': 'auto_use_global', '3': 2, '4': 1, '5': 8, '10': 'autoUseGlobal'},
    {
      '1': 'discovery_trust_mode',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'discoveryTrustMode'
    },
    {
      '1': 'auto_discover_workspace',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'autoDiscoverWorkspace'
    },
    {
      '1': 'builtin_market_enabled',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'builtinMarketEnabled'
    },
    {
      '1': 'auto_local_markets',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'autoLocalMarkets'
    },
    {
      '1': 'local_market_providers',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LocalMarketProvidersSummary',
      '10': 'localMarketProviders'
    },
    {
      '1': 'auto_check_updates',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'autoCheckUpdates'
    },
    {
      '1': 'agents_ecosystem',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlags',
      '10': 'agentsEcosystem'
    },
    {
      '1': 'claude_ecosystem',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlags',
      '10': 'claudeEcosystem'
    },
    {
      '1': 'codex_ecosystem',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlags',
      '10': 'codexEcosystem'
    },
    {
      '1': 'custom_discovery_dirs',
      '3': 12,
      '4': 3,
      '5': 9,
      '10': 'customDiscoveryDirs'
    },
    {
      '1': 'live_metrics',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketplaceLiveMetrics',
      '10': 'liveMetrics'
    },
  ],
};

/// Descriptor for `MarketplaceSettingsSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketplaceSettingsSummaryDescriptor = $convert.base64Decode(
    'ChpNYXJrZXRwbGFjZVNldHRpbmdzU3VtbWFyeRInCg9wbHVnaW5zX2VuYWJsZWQYASABKAhSDn'
    'BsdWdpbnNFbmFibGVkEiYKD2F1dG9fdXNlX2dsb2JhbBgCIAEoCFINYXV0b1VzZUdsb2JhbBIw'
    'ChRkaXNjb3ZlcnlfdHJ1c3RfbW9kZRgDIAEoCVISZGlzY292ZXJ5VHJ1c3RNb2RlEjYKF2F1dG'
    '9fZGlzY292ZXJfd29ya3NwYWNlGAQgASgIUhVhdXRvRGlzY292ZXJXb3Jrc3BhY2USNAoWYnVp'
    'bHRpbl9tYXJrZXRfZW5hYmxlZBgFIAEoCFIUYnVpbHRpbk1hcmtldEVuYWJsZWQSLAoSYXV0b1'
    '9sb2NhbF9tYXJrZXRzGAYgASgIUhBhdXRvTG9jYWxNYXJrZXRzEmEKFmxvY2FsX21hcmtldF9w'
    'cm92aWRlcnMYByABKAsyKy52ZXJkb3IuY29yZS52MS5Mb2NhbE1hcmtldFByb3ZpZGVyc1N1bW'
    '1hcnlSFGxvY2FsTWFya2V0UHJvdmlkZXJzEiwKEmF1dG9fY2hlY2tfdXBkYXRlcxgIIAEoCFIQ'
    'YXV0b0NoZWNrVXBkYXRlcxJSChBhZ2VudHNfZWNvc3lzdGVtGAkgASgLMicudmVyZG9yLmNvcm'
    'UudjEuRWNvc3lzdGVtRGlzY292ZXJ5RmxhZ3NSD2FnZW50c0Vjb3N5c3RlbRJSChBjbGF1ZGVf'
    'ZWNvc3lzdGVtGAogASgLMicudmVyZG9yLmNvcmUudjEuRWNvc3lzdGVtRGlzY292ZXJ5RmxhZ3'
    'NSD2NsYXVkZUVjb3N5c3RlbRJQCg9jb2RleF9lY29zeXN0ZW0YCyABKAsyJy52ZXJkb3IuY29y'
    'ZS52MS5FY29zeXN0ZW1EaXNjb3ZlcnlGbGFnc1IOY29kZXhFY29zeXN0ZW0SMgoVY3VzdG9tX2'
    'Rpc2NvdmVyeV9kaXJzGAwgAygJUhNjdXN0b21EaXNjb3ZlcnlEaXJzEkkKDGxpdmVfbWV0cmlj'
    'cxgNIAEoCzImLnZlcmRvci5jb3JlLnYxLk1hcmtldHBsYWNlTGl2ZU1ldHJpY3NSC2xpdmVNZX'
    'RyaWNz');

@$core.Deprecated('Use marketplaceSettingsPatchDescriptor instead')
const MarketplaceSettingsPatch$json = {
  '1': 'MarketplaceSettingsPatch',
  '2': [
    {
      '1': 'plugins_enabled',
      '3': 1,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'pluginsEnabled',
      '17': true
    },
    {
      '1': 'auto_use_global',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'autoUseGlobal',
      '17': true
    },
    {
      '1': 'discovery_trust_mode',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'discoveryTrustMode',
      '17': true
    },
    {
      '1': 'auto_discover_workspace',
      '3': 4,
      '4': 1,
      '5': 8,
      '9': 3,
      '10': 'autoDiscoverWorkspace',
      '17': true
    },
    {
      '1': 'builtin_market_enabled',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 4,
      '10': 'builtinMarketEnabled',
      '17': true
    },
    {
      '1': 'auto_local_markets',
      '3': 6,
      '4': 1,
      '5': 8,
      '9': 5,
      '10': 'autoLocalMarkets',
      '17': true
    },
    {
      '1': 'local_market_providers',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LocalMarketProvidersPatch',
      '10': 'localMarketProviders'
    },
    {
      '1': 'auto_check_updates',
      '3': 8,
      '4': 1,
      '5': 8,
      '9': 6,
      '10': 'autoCheckUpdates',
      '17': true
    },
    {
      '1': 'agents_ecosystem',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlagsPatch',
      '10': 'agentsEcosystem'
    },
    {
      '1': 'claude_ecosystem',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlagsPatch',
      '10': 'claudeEcosystem'
    },
    {
      '1': 'codex_ecosystem',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.EcosystemDiscoveryFlagsPatch',
      '10': 'codexEcosystem'
    },
    {
      '1': 'custom_discovery_dirs',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CustomDiscoveryDirs',
      '10': 'customDiscoveryDirs'
    },
  ],
  '8': [
    {'1': '_plugins_enabled'},
    {'1': '_auto_use_global'},
    {'1': '_discovery_trust_mode'},
    {'1': '_auto_discover_workspace'},
    {'1': '_builtin_market_enabled'},
    {'1': '_auto_local_markets'},
    {'1': '_auto_check_updates'},
  ],
};

/// Descriptor for `MarketplaceSettingsPatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketplaceSettingsPatchDescriptor = $convert.base64Decode(
    'ChhNYXJrZXRwbGFjZVNldHRpbmdzUGF0Y2gSLAoPcGx1Z2luc19lbmFibGVkGAEgASgISABSDn'
    'BsdWdpbnNFbmFibGVkiAEBEisKD2F1dG9fdXNlX2dsb2JhbBgCIAEoCEgBUg1hdXRvVXNlR2xv'
    'YmFsiAEBEjUKFGRpc2NvdmVyeV90cnVzdF9tb2RlGAMgASgJSAJSEmRpc2NvdmVyeVRydXN0TW'
    '9kZYgBARI7ChdhdXRvX2Rpc2NvdmVyX3dvcmtzcGFjZRgEIAEoCEgDUhVhdXRvRGlzY292ZXJX'
    'b3Jrc3BhY2WIAQESOQoWYnVpbHRpbl9tYXJrZXRfZW5hYmxlZBgFIAEoCEgEUhRidWlsdGluTW'
    'Fya2V0RW5hYmxlZIgBARIxChJhdXRvX2xvY2FsX21hcmtldHMYBiABKAhIBVIQYXV0b0xvY2Fs'
    'TWFya2V0c4gBARJfChZsb2NhbF9tYXJrZXRfcHJvdmlkZXJzGAcgASgLMikudmVyZG9yLmNvcm'
    'UudjEuTG9jYWxNYXJrZXRQcm92aWRlcnNQYXRjaFIUbG9jYWxNYXJrZXRQcm92aWRlcnMSMQoS'
    'YXV0b19jaGVja191cGRhdGVzGAggASgISAZSEGF1dG9DaGVja1VwZGF0ZXOIAQESVwoQYWdlbn'
    'RzX2Vjb3N5c3RlbRgJIAEoCzIsLnZlcmRvci5jb3JlLnYxLkVjb3N5c3RlbURpc2NvdmVyeUZs'
    'YWdzUGF0Y2hSD2FnZW50c0Vjb3N5c3RlbRJXChBjbGF1ZGVfZWNvc3lzdGVtGAogASgLMiwudm'
    'VyZG9yLmNvcmUudjEuRWNvc3lzdGVtRGlzY292ZXJ5RmxhZ3NQYXRjaFIPY2xhdWRlRWNvc3lz'
    'dGVtElUKD2NvZGV4X2Vjb3N5c3RlbRgLIAEoCzIsLnZlcmRvci5jb3JlLnYxLkVjb3N5c3RlbU'
    'Rpc2NvdmVyeUZsYWdzUGF0Y2hSDmNvZGV4RWNvc3lzdGVtElcKFWN1c3RvbV9kaXNjb3Zlcnlf'
    'ZGlycxgMIAEoCzIjLnZlcmRvci5jb3JlLnYxLkN1c3RvbURpc2NvdmVyeURpcnNSE2N1c3RvbU'
    'Rpc2NvdmVyeURpcnNCEgoQX3BsdWdpbnNfZW5hYmxlZEISChBfYXV0b191c2VfZ2xvYmFsQhcK'
    'FV9kaXNjb3ZlcnlfdHJ1c3RfbW9kZUIaChhfYXV0b19kaXNjb3Zlcl93b3Jrc3BhY2VCGQoXX2'
    'J1aWx0aW5fbWFya2V0X2VuYWJsZWRCFQoTX2F1dG9fbG9jYWxfbWFya2V0c0IVChNfYXV0b19j'
    'aGVja191cGRhdGVz');

@$core.Deprecated('Use getConfigSummaryRequestDescriptor instead')
const GetConfigSummaryRequest$json = {
  '1': 'GetConfigSummaryRequest',
};

/// Descriptor for `GetConfigSummaryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getConfigSummaryRequestDescriptor =
    $convert.base64Decode('ChdHZXRDb25maWdTdW1tYXJ5UmVxdWVzdA==');

@$core.Deprecated('Use getConfigSummaryResponseDescriptor instead')
const GetConfigSummaryResponse$json = {
  '1': 'GetConfigSummaryResponse',
  '2': [
    {'1': 'default_provider', '3': 1, '4': 1, '5': 9, '10': 'defaultProvider'},
    {'1': 'default_model', '3': 2, '4': 1, '5': 9, '10': 'defaultModel'},
    {
      '1': 'default_thinking_level',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'defaultThinkingLevel'
    },
    {
      '1': 'direct_listen_addr',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'directListenAddr'
    },
    {'1': 'direct_enabled', '3': 5, '4': 1, '5': 8, '10': 'directEnabled'},
    {
      '1': 'direct_cert_sha256',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'directCertSha256'
    },
    {
      '1': 'direct_auth_configured',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'directAuthConfigured'
    },
    {'1': 'hub_endpoint', '3': 8, '4': 1, '5': 9, '10': 'hubEndpoint'},
    {
      '1': 'hub_auth_configured',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'hubAuthConfigured'
    },
    {'1': 'socket_path', '3': 10, '4': 1, '5': 9, '10': 'socketPath'},
    {
      '1': 'providers',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelProviderSummary',
      '10': 'providers'
    },
    {
      '1': 'harnesses',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessConfigSummary',
      '10': 'harnesses'
    },
    {
      '1': 'global_instruction',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.InstructionSnapshotMeta',
      '10': 'globalInstruction'
    },
    {
      '1': 'bamboo_capabilities',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BambooCapabilitiesConfig',
      '10': 'bambooCapabilities'
    },
    {'1': 'update_channel', '3': 15, '4': 1, '5': 9, '10': 'updateChannel'},
    {
      '1': 'allow_remote_update',
      '3': 16,
      '4': 1,
      '5': 8,
      '10': 'allowRemoteUpdate'
    },
    {
      '1': 'max_rollback_checkpoints',
      '3': 17,
      '4': 1,
      '5': 13,
      '10': 'maxRollbackCheckpoints'
    },
    {
      '1': 'allow_browser_internal_cookies',
      '3': 18,
      '4': 1,
      '5': 8,
      '10': 'allowBrowserInternalCookies'
    },
    {
      '1': 'custom_acp_providers',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CustomAcpProviderSummary',
      '10': 'customAcpProviders'
    },
    {
      '1': 'bamboo_assistance_supported',
      '3': 20,
      '4': 1,
      '5': 8,
      '10': 'bambooAssistanceSupported'
    },
    {
      '1': 'auto_archive_idle_days',
      '3': 21,
      '4': 1,
      '5': 13,
      '10': 'autoArchiveIdleDays'
    },
    {
      '1': 'archived_worktree_max_count',
      '3': 22,
      '4': 1,
      '5': 13,
      '10': 'archivedWorktreeMaxCount'
    },
    {
      '1': 'archived_worktree_ttl_days',
      '3': 23,
      '4': 1,
      '5': 13,
      '10': 'archivedWorktreeTtlDays'
    },
    {
      '1': 'archive_supported',
      '3': 24,
      '4': 1,
      '5': 8,
      '10': 'archiveSupported'
    },
    {'1': 'merge_steering', '3': 25, '4': 1, '5': 8, '10': 'mergeSteering'},
    {'1': 'merge_follow_up', '3': 26, '4': 1, '5': 8, '10': 'mergeFollowUp'},
    {
      '1': 'browser_use_enabled',
      '3': 27,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'browserUseEnabled',
      '17': true
    },
    {
      '1': 'enable_full_cdp_access',
      '3': 28,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'enableFullCdpAccess',
      '17': true
    },
    {
      '1': 'browser_use_allowed_domains',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserAllowedDomains',
      '10': 'browserUseAllowedDomains'
    },
    {
      '1': 'computer_use_enabled',
      '3': 30,
      '4': 1,
      '5': 8,
      '9': 2,
      '10': 'computerUseEnabled',
      '17': true
    },
    {
      '1': 'computer_use_images_enabled',
      '3': 31,
      '4': 1,
      '5': 8,
      '9': 3,
      '10': 'computerUseImagesEnabled',
      '17': true
    },
    {
      '1': 'computer_use_allowed_apps',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerAllowedApps',
      '10': 'computerUseAllowedApps'
    },
    {
      '1': 'supported_platform_capabilities',
      '3': 33,
      '4': 3,
      '5': 9,
      '10': 'supportedPlatformCapabilities'
    },
    {
      '1': 'automation_enabled',
      '3': 34,
      '4': 1,
      '5': 8,
      '9': 4,
      '10': 'automationEnabled',
      '17': true
    },
    {
      '1': 'automation_webhook_enabled',
      '3': 35,
      '4': 1,
      '5': 8,
      '9': 5,
      '10': 'automationWebhookEnabled',
      '17': true
    },
    {
      '1': 'automation_webhook_listen_addr',
      '3': 36,
      '4': 1,
      '5': 9,
      '9': 6,
      '10': 'automationWebhookListenAddr',
      '17': true
    },
    {
      '1': 'automation_max_concurrent_runs',
      '3': 37,
      '4': 1,
      '5': 13,
      '9': 7,
      '10': 'automationMaxConcurrentRuns',
      '17': true
    },
    {'1': 'locale', '3': 38, '4': 1, '5': 9, '10': 'locale'},
    {
      '1': 'archive_snapshot_retention_days',
      '3': 39,
      '4': 1,
      '5': 13,
      '10': 'archiveSnapshotRetentionDays'
    },
    {
      '1': 'archive_preview_supported',
      '3': 40,
      '4': 1,
      '5': 8,
      '10': 'archivePreviewSupported'
    },
    {
      '1': 'direct_auto_enabled',
      '3': 41,
      '4': 1,
      '5': 8,
      '10': 'directAutoEnabled'
    },
    {
      '1': 'direct_allow_public_wan',
      '3': 42,
      '4': 1,
      '5': 8,
      '10': 'directAllowPublicWan'
    },
    {
      '1': 'direct_advertise_endpoints_to_hub',
      '3': 43,
      '4': 1,
      '5': 8,
      '10': 'directAdvertiseEndpointsToHub'
    },
    {
      '1': 'direct_lan_beacon_enabled',
      '3': 44,
      '4': 1,
      '5': 8,
      '10': 'directLanBeaconEnabled'
    },
    {
      '1': 'direct_advertise_addrs',
      '3': 45,
      '4': 3,
      '5': 9,
      '10': 'directAdvertiseAddrs'
    },
    {
      '1': 'direct_effective_listen_addr',
      '3': 46,
      '4': 1,
      '5': 9,
      '10': 'directEffectiveListenAddr'
    },
    {
      '1': 'marketplace',
      '3': 47,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketplaceSettingsSummary',
      '10': 'marketplace'
    },
    {
      '1': 'network_proxy',
      '3': 48,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NetworkProxySettingsSummary',
      '10': 'networkProxy'
    },
  ],
  '8': [
    {'1': '_browser_use_enabled'},
    {'1': '_enable_full_cdp_access'},
    {'1': '_computer_use_enabled'},
    {'1': '_computer_use_images_enabled'},
    {'1': '_automation_enabled'},
    {'1': '_automation_webhook_enabled'},
    {'1': '_automation_webhook_listen_addr'},
    {'1': '_automation_max_concurrent_runs'},
  ],
};

/// Descriptor for `GetConfigSummaryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getConfigSummaryResponseDescriptor = $convert.base64Decode(
    'ChhHZXRDb25maWdTdW1tYXJ5UmVzcG9uc2USKQoQZGVmYXVsdF9wcm92aWRlchgBIAEoCVIPZG'
    'VmYXVsdFByb3ZpZGVyEiMKDWRlZmF1bHRfbW9kZWwYAiABKAlSDGRlZmF1bHRNb2RlbBI0ChZk'
    'ZWZhdWx0X3RoaW5raW5nX2xldmVsGAMgASgJUhRkZWZhdWx0VGhpbmtpbmdMZXZlbBIsChJkaX'
    'JlY3RfbGlzdGVuX2FkZHIYBCABKAlSEGRpcmVjdExpc3RlbkFkZHISJQoOZGlyZWN0X2VuYWJs'
    'ZWQYBSABKAhSDWRpcmVjdEVuYWJsZWQSLAoSZGlyZWN0X2NlcnRfc2hhMjU2GAYgASgJUhBkaX'
    'JlY3RDZXJ0U2hhMjU2EjQKFmRpcmVjdF9hdXRoX2NvbmZpZ3VyZWQYByABKAhSFGRpcmVjdEF1'
    'dGhDb25maWd1cmVkEiEKDGh1Yl9lbmRwb2ludBgIIAEoCVILaHViRW5kcG9pbnQSLgoTaHViX2'
    'F1dGhfY29uZmlndXJlZBgJIAEoCFIRaHViQXV0aENvbmZpZ3VyZWQSHwoLc29ja2V0X3BhdGgY'
    'CiABKAlSCnNvY2tldFBhdGgSQgoJcHJvdmlkZXJzGAsgAygLMiQudmVyZG9yLmNvcmUudjEuTW'
    '9kZWxQcm92aWRlclN1bW1hcnlSCXByb3ZpZGVycxJCCgloYXJuZXNzZXMYDCADKAsyJC52ZXJk'
    'b3IuY29yZS52MS5IYXJuZXNzQ29uZmlnU3VtbWFyeVIJaGFybmVzc2VzElYKEmdsb2JhbF9pbn'
    'N0cnVjdGlvbhgNIAEoCzInLnZlcmRvci5jb3JlLnYxLkluc3RydWN0aW9uU25hcHNob3RNZXRh'
    'UhFnbG9iYWxJbnN0cnVjdGlvbhJZChNiYW1ib29fY2FwYWJpbGl0aWVzGA4gASgLMigudmVyZG'
    '9yLmNvcmUudjEuQmFtYm9vQ2FwYWJpbGl0aWVzQ29uZmlnUhJiYW1ib29DYXBhYmlsaXRpZXMS'
    'JQoOdXBkYXRlX2NoYW5uZWwYDyABKAlSDXVwZGF0ZUNoYW5uZWwSLgoTYWxsb3dfcmVtb3RlX3'
    'VwZGF0ZRgQIAEoCFIRYWxsb3dSZW1vdGVVcGRhdGUSOAoYbWF4X3JvbGxiYWNrX2NoZWNrcG9p'
    'bnRzGBEgASgNUhZtYXhSb2xsYmFja0NoZWNrcG9pbnRzEkMKHmFsbG93X2Jyb3dzZXJfaW50ZX'
    'JuYWxfY29va2llcxgSIAEoCFIbYWxsb3dCcm93c2VySW50ZXJuYWxDb29raWVzEloKFGN1c3Rv'
    'bV9hY3BfcHJvdmlkZXJzGBMgAygLMigudmVyZG9yLmNvcmUudjEuQ3VzdG9tQWNwUHJvdmlkZX'
    'JTdW1tYXJ5UhJjdXN0b21BY3BQcm92aWRlcnMSPgobYmFtYm9vX2Fzc2lzdGFuY2Vfc3VwcG9y'
    'dGVkGBQgASgIUhliYW1ib29Bc3Npc3RhbmNlU3VwcG9ydGVkEjMKFmF1dG9fYXJjaGl2ZV9pZG'
    'xlX2RheXMYFSABKA1SE2F1dG9BcmNoaXZlSWRsZURheXMSPQobYXJjaGl2ZWRfd29ya3RyZWVf'
    'bWF4X2NvdW50GBYgASgNUhhhcmNoaXZlZFdvcmt0cmVlTWF4Q291bnQSOwoaYXJjaGl2ZWRfd2'
    '9ya3RyZWVfdHRsX2RheXMYFyABKA1SF2FyY2hpdmVkV29ya3RyZWVUdGxEYXlzEisKEWFyY2hp'
    'dmVfc3VwcG9ydGVkGBggASgIUhBhcmNoaXZlU3VwcG9ydGVkEiUKDm1lcmdlX3N0ZWVyaW5nGB'
    'kgASgIUg1tZXJnZVN0ZWVyaW5nEiYKD21lcmdlX2ZvbGxvd191cBgaIAEoCFINbWVyZ2VGb2xs'
    'b3dVcBIzChNicm93c2VyX3VzZV9lbmFibGVkGBsgASgISABSEWJyb3dzZXJVc2VFbmFibGVkiA'
    'EBEjgKFmVuYWJsZV9mdWxsX2NkcF9hY2Nlc3MYHCABKAhIAVITZW5hYmxlRnVsbENkcEFjY2Vz'
    'c4gBARJkChticm93c2VyX3VzZV9hbGxvd2VkX2RvbWFpbnMYHSABKAsyJS52ZXJkb3IuY29yZS'
    '52MS5Ccm93c2VyQWxsb3dlZERvbWFpbnNSGGJyb3dzZXJVc2VBbGxvd2VkRG9tYWlucxI1ChRj'
    'b21wdXRlcl91c2VfZW5hYmxlZBgeIAEoCEgCUhJjb21wdXRlclVzZUVuYWJsZWSIAQESQgobY2'
    '9tcHV0ZXJfdXNlX2ltYWdlc19lbmFibGVkGB8gASgISANSGGNvbXB1dGVyVXNlSW1hZ2VzRW5h'
    'YmxlZIgBARJeChljb21wdXRlcl91c2VfYWxsb3dlZF9hcHBzGCAgASgLMiMudmVyZG9yLmNvcm'
    'UudjEuQ29tcHV0ZXJBbGxvd2VkQXBwc1IWY29tcHV0ZXJVc2VBbGxvd2VkQXBwcxJGCh9zdXBw'
    'b3J0ZWRfcGxhdGZvcm1fY2FwYWJpbGl0aWVzGCEgAygJUh1zdXBwb3J0ZWRQbGF0Zm9ybUNhcG'
    'FiaWxpdGllcxIyChJhdXRvbWF0aW9uX2VuYWJsZWQYIiABKAhIBFIRYXV0b21hdGlvbkVuYWJs'
    'ZWSIAQESQQoaYXV0b21hdGlvbl93ZWJob29rX2VuYWJsZWQYIyABKAhIBVIYYXV0b21hdGlvbl'
    'dlYmhvb2tFbmFibGVkiAEBEkgKHmF1dG9tYXRpb25fd2ViaG9va19saXN0ZW5fYWRkchgkIAEo'
    'CUgGUhthdXRvbWF0aW9uV2ViaG9va0xpc3RlbkFkZHKIAQESSAoeYXV0b21hdGlvbl9tYXhfY2'
    '9uY3VycmVudF9ydW5zGCUgASgNSAdSG2F1dG9tYXRpb25NYXhDb25jdXJyZW50UnVuc4gBARIW'
    'CgZsb2NhbGUYJiABKAlSBmxvY2FsZRJFCh9hcmNoaXZlX3NuYXBzaG90X3JldGVudGlvbl9kYX'
    'lzGCcgASgNUhxhcmNoaXZlU25hcHNob3RSZXRlbnRpb25EYXlzEjoKGWFyY2hpdmVfcHJldmll'
    'd19zdXBwb3J0ZWQYKCABKAhSF2FyY2hpdmVQcmV2aWV3U3VwcG9ydGVkEi4KE2RpcmVjdF9hdX'
    'RvX2VuYWJsZWQYKSABKAhSEWRpcmVjdEF1dG9FbmFibGVkEjUKF2RpcmVjdF9hbGxvd19wdWJs'
    'aWNfd2FuGCogASgIUhRkaXJlY3RBbGxvd1B1YmxpY1dhbhJICiFkaXJlY3RfYWR2ZXJ0aXNlX2'
    'VuZHBvaW50c190b19odWIYKyABKAhSHWRpcmVjdEFkdmVydGlzZUVuZHBvaW50c1RvSHViEjkK'
    'GWRpcmVjdF9sYW5fYmVhY29uX2VuYWJsZWQYLCABKAhSFmRpcmVjdExhbkJlYWNvbkVuYWJsZW'
    'QSNAoWZGlyZWN0X2FkdmVydGlzZV9hZGRycxgtIAMoCVIUZGlyZWN0QWR2ZXJ0aXNlQWRkcnMS'
    'PwocZGlyZWN0X2VmZmVjdGl2ZV9saXN0ZW5fYWRkchguIAEoCVIZZGlyZWN0RWZmZWN0aXZlTG'
    'lzdGVuQWRkchJMCgttYXJrZXRwbGFjZRgvIAEoCzIqLnZlcmRvci5jb3JlLnYxLk1hcmtldHBs'
    'YWNlU2V0dGluZ3NTdW1tYXJ5UgttYXJrZXRwbGFjZRJQCg1uZXR3b3JrX3Byb3h5GDAgASgLMi'
    'sudmVyZG9yLmNvcmUudjEuTmV0d29ya1Byb3h5U2V0dGluZ3NTdW1tYXJ5UgxuZXR3b3JrUHJv'
    'eHlCFgoUX2Jyb3dzZXJfdXNlX2VuYWJsZWRCGQoXX2VuYWJsZV9mdWxsX2NkcF9hY2Nlc3NCFw'
    'oVX2NvbXB1dGVyX3VzZV9lbmFibGVkQh4KHF9jb21wdXRlcl91c2VfaW1hZ2VzX2VuYWJsZWRC'
    'FQoTX2F1dG9tYXRpb25fZW5hYmxlZEIdChtfYXV0b21hdGlvbl93ZWJob29rX2VuYWJsZWRCIQ'
    'ofX2F1dG9tYXRpb25fd2ViaG9va19saXN0ZW5fYWRkckIhCh9fYXV0b21hdGlvbl9tYXhfY29u'
    'Y3VycmVudF9ydW5z');

@$core.Deprecated('Use updateSettingsRequestDescriptor instead')
const UpdateSettingsRequest$json = {
  '1': 'UpdateSettingsRequest',
  '2': [
    {
      '1': 'default_provider',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'defaultProvider',
      '17': true
    },
    {
      '1': 'default_model',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'defaultModel',
      '17': true
    },
    {
      '1': 'default_thinking_level',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'defaultThinkingLevel',
      '17': true
    },
    {
      '1': 'direct_listen_addr',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'directListenAddr',
      '17': true
    },
    {
      '1': 'direct_enabled',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 4,
      '10': 'directEnabled',
      '17': true
    },
    {
      '1': 'hub_endpoint',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 5,
      '10': 'hubEndpoint',
      '17': true
    },
    {
      '1': 'socket_path',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 6,
      '10': 'socketPath',
      '17': true
    },
    {
      '1': 'bamboo_capabilities',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BambooCapabilitiesConfig',
      '10': 'bambooCapabilities'
    },
    {
      '1': 'update_channel',
      '3': 9,
      '4': 1,
      '5': 9,
      '9': 7,
      '10': 'updateChannel',
      '17': true
    },
    {
      '1': 'max_rollback_checkpoints',
      '3': 10,
      '4': 1,
      '5': 13,
      '9': 8,
      '10': 'maxRollbackCheckpoints',
      '17': true
    },
    {
      '1': 'allow_browser_internal_cookies',
      '3': 11,
      '4': 1,
      '5': 8,
      '9': 9,
      '10': 'allowBrowserInternalCookies',
      '17': true
    },
    {
      '1': 'auto_archive_idle_days',
      '3': 12,
      '4': 1,
      '5': 13,
      '9': 10,
      '10': 'autoArchiveIdleDays',
      '17': true
    },
    {
      '1': 'archived_worktree_max_count',
      '3': 13,
      '4': 1,
      '5': 13,
      '9': 11,
      '10': 'archivedWorktreeMaxCount',
      '17': true
    },
    {
      '1': 'archived_worktree_ttl_days',
      '3': 14,
      '4': 1,
      '5': 13,
      '9': 12,
      '10': 'archivedWorktreeTtlDays',
      '17': true
    },
    {
      '1': 'merge_steering',
      '3': 15,
      '4': 1,
      '5': 8,
      '9': 13,
      '10': 'mergeSteering',
      '17': true
    },
    {
      '1': 'merge_follow_up',
      '3': 16,
      '4': 1,
      '5': 8,
      '9': 14,
      '10': 'mergeFollowUp',
      '17': true
    },
    {
      '1': 'browser_use_enabled',
      '3': 17,
      '4': 1,
      '5': 8,
      '9': 15,
      '10': 'browserUseEnabled',
      '17': true
    },
    {
      '1': 'enable_full_cdp_access',
      '3': 18,
      '4': 1,
      '5': 8,
      '9': 16,
      '10': 'enableFullCdpAccess',
      '17': true
    },
    {
      '1': 'browser_use_allowed_domains',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserAllowedDomains',
      '10': 'browserUseAllowedDomains'
    },
    {
      '1': 'computer_use_enabled',
      '3': 20,
      '4': 1,
      '5': 8,
      '9': 17,
      '10': 'computerUseEnabled',
      '17': true
    },
    {
      '1': 'computer_use_images_enabled',
      '3': 21,
      '4': 1,
      '5': 8,
      '9': 18,
      '10': 'computerUseImagesEnabled',
      '17': true
    },
    {
      '1': 'computer_use_allowed_apps',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerAllowedApps',
      '10': 'computerUseAllowedApps'
    },
    {
      '1': 'automation_enabled',
      '3': 23,
      '4': 1,
      '5': 8,
      '9': 19,
      '10': 'automationEnabled',
      '17': true
    },
    {
      '1': 'automation_webhook_enabled',
      '3': 24,
      '4': 1,
      '5': 8,
      '9': 20,
      '10': 'automationWebhookEnabled',
      '17': true
    },
    {
      '1': 'automation_webhook_listen_addr',
      '3': 25,
      '4': 1,
      '5': 9,
      '9': 21,
      '10': 'automationWebhookListenAddr',
      '17': true
    },
    {
      '1': 'automation_max_concurrent_runs',
      '3': 26,
      '4': 1,
      '5': 13,
      '9': 22,
      '10': 'automationMaxConcurrentRuns',
      '17': true
    },
    {
      '1': 'locale',
      '3': 27,
      '4': 1,
      '5': 9,
      '9': 23,
      '10': 'locale',
      '17': true
    },
    {
      '1': 'archive_snapshot_retention_days',
      '3': 28,
      '4': 1,
      '5': 13,
      '9': 24,
      '10': 'archiveSnapshotRetentionDays',
      '17': true
    },
    {
      '1': 'direct_auto_enabled',
      '3': 29,
      '4': 1,
      '5': 8,
      '9': 25,
      '10': 'directAutoEnabled',
      '17': true
    },
    {
      '1': 'direct_allow_public_wan',
      '3': 30,
      '4': 1,
      '5': 8,
      '9': 26,
      '10': 'directAllowPublicWan',
      '17': true
    },
    {
      '1': 'direct_advertise_endpoints_to_hub',
      '3': 31,
      '4': 1,
      '5': 8,
      '9': 27,
      '10': 'directAdvertiseEndpointsToHub',
      '17': true
    },
    {
      '1': 'direct_lan_beacon_enabled',
      '3': 32,
      '4': 1,
      '5': 8,
      '9': 28,
      '10': 'directLanBeaconEnabled',
      '17': true
    },
    {
      '1': 'direct_advertise_addrs',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DirectAdvertiseAddrs',
      '10': 'directAdvertiseAddrs'
    },
    {
      '1': 'marketplace',
      '3': 34,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketplaceSettingsPatch',
      '10': 'marketplace'
    },
    {
      '1': 'network_proxy',
      '3': 35,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NetworkProxySettingsPatch',
      '10': 'networkProxy'
    },
  ],
  '8': [
    {'1': '_default_provider'},
    {'1': '_default_model'},
    {'1': '_default_thinking_level'},
    {'1': '_direct_listen_addr'},
    {'1': '_direct_enabled'},
    {'1': '_hub_endpoint'},
    {'1': '_socket_path'},
    {'1': '_update_channel'},
    {'1': '_max_rollback_checkpoints'},
    {'1': '_allow_browser_internal_cookies'},
    {'1': '_auto_archive_idle_days'},
    {'1': '_archived_worktree_max_count'},
    {'1': '_archived_worktree_ttl_days'},
    {'1': '_merge_steering'},
    {'1': '_merge_follow_up'},
    {'1': '_browser_use_enabled'},
    {'1': '_enable_full_cdp_access'},
    {'1': '_computer_use_enabled'},
    {'1': '_computer_use_images_enabled'},
    {'1': '_automation_enabled'},
    {'1': '_automation_webhook_enabled'},
    {'1': '_automation_webhook_listen_addr'},
    {'1': '_automation_max_concurrent_runs'},
    {'1': '_locale'},
    {'1': '_archive_snapshot_retention_days'},
    {'1': '_direct_auto_enabled'},
    {'1': '_direct_allow_public_wan'},
    {'1': '_direct_advertise_endpoints_to_hub'},
    {'1': '_direct_lan_beacon_enabled'},
  ],
};

/// Descriptor for `UpdateSettingsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSettingsRequestDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVTZXR0aW5nc1JlcXVlc3QSLgoQZGVmYXVsdF9wcm92aWRlchgBIAEoCUgAUg9kZW'
    'ZhdWx0UHJvdmlkZXKIAQESKAoNZGVmYXVsdF9tb2RlbBgCIAEoCUgBUgxkZWZhdWx0TW9kZWyI'
    'AQESOQoWZGVmYXVsdF90aGlua2luZ19sZXZlbBgDIAEoCUgCUhRkZWZhdWx0VGhpbmtpbmdMZX'
    'ZlbIgBARIxChJkaXJlY3RfbGlzdGVuX2FkZHIYBCABKAlIA1IQZGlyZWN0TGlzdGVuQWRkcogB'
    'ARIqCg5kaXJlY3RfZW5hYmxlZBgFIAEoCEgEUg1kaXJlY3RFbmFibGVkiAEBEiYKDGh1Yl9lbm'
    'Rwb2ludBgGIAEoCUgFUgtodWJFbmRwb2ludIgBARIkCgtzb2NrZXRfcGF0aBgHIAEoCUgGUgpz'
    'b2NrZXRQYXRoiAEBElkKE2JhbWJvb19jYXBhYmlsaXRpZXMYCCABKAsyKC52ZXJkb3IuY29yZS'
    '52MS5CYW1ib29DYXBhYmlsaXRpZXNDb25maWdSEmJhbWJvb0NhcGFiaWxpdGllcxIqCg51cGRh'
    'dGVfY2hhbm5lbBgJIAEoCUgHUg11cGRhdGVDaGFubmVsiAEBEj0KGG1heF9yb2xsYmFja19jaG'
    'Vja3BvaW50cxgKIAEoDUgIUhZtYXhSb2xsYmFja0NoZWNrcG9pbnRziAEBEkgKHmFsbG93X2Jy'
    'b3dzZXJfaW50ZXJuYWxfY29va2llcxgLIAEoCEgJUhthbGxvd0Jyb3dzZXJJbnRlcm5hbENvb2'
    'tpZXOIAQESOAoWYXV0b19hcmNoaXZlX2lkbGVfZGF5cxgMIAEoDUgKUhNhdXRvQXJjaGl2ZUlk'
    'bGVEYXlziAEBEkIKG2FyY2hpdmVkX3dvcmt0cmVlX21heF9jb3VudBgNIAEoDUgLUhhhcmNoaX'
    'ZlZFdvcmt0cmVlTWF4Q291bnSIAQESQAoaYXJjaGl2ZWRfd29ya3RyZWVfdHRsX2RheXMYDiAB'
    'KA1IDFIXYXJjaGl2ZWRXb3JrdHJlZVR0bERheXOIAQESKgoObWVyZ2Vfc3RlZXJpbmcYDyABKA'
    'hIDVINbWVyZ2VTdGVlcmluZ4gBARIrCg9tZXJnZV9mb2xsb3dfdXAYECABKAhIDlINbWVyZ2VG'
    'b2xsb3dVcIgBARIzChNicm93c2VyX3VzZV9lbmFibGVkGBEgASgISA9SEWJyb3dzZXJVc2VFbm'
    'FibGVkiAEBEjgKFmVuYWJsZV9mdWxsX2NkcF9hY2Nlc3MYEiABKAhIEFITZW5hYmxlRnVsbENk'
    'cEFjY2Vzc4gBARJkChticm93c2VyX3VzZV9hbGxvd2VkX2RvbWFpbnMYEyABKAsyJS52ZXJkb3'
    'IuY29yZS52MS5Ccm93c2VyQWxsb3dlZERvbWFpbnNSGGJyb3dzZXJVc2VBbGxvd2VkRG9tYWlu'
    'cxI1ChRjb21wdXRlcl91c2VfZW5hYmxlZBgUIAEoCEgRUhJjb21wdXRlclVzZUVuYWJsZWSIAQ'
    'ESQgobY29tcHV0ZXJfdXNlX2ltYWdlc19lbmFibGVkGBUgASgISBJSGGNvbXB1dGVyVXNlSW1h'
    'Z2VzRW5hYmxlZIgBARJeChljb21wdXRlcl91c2VfYWxsb3dlZF9hcHBzGBYgASgLMiMudmVyZG'
    '9yLmNvcmUudjEuQ29tcHV0ZXJBbGxvd2VkQXBwc1IWY29tcHV0ZXJVc2VBbGxvd2VkQXBwcxIy'
    'ChJhdXRvbWF0aW9uX2VuYWJsZWQYFyABKAhIE1IRYXV0b21hdGlvbkVuYWJsZWSIAQESQQoaYX'
    'V0b21hdGlvbl93ZWJob29rX2VuYWJsZWQYGCABKAhIFFIYYXV0b21hdGlvbldlYmhvb2tFbmFi'
    'bGVkiAEBEkgKHmF1dG9tYXRpb25fd2ViaG9va19saXN0ZW5fYWRkchgZIAEoCUgVUhthdXRvbW'
    'F0aW9uV2ViaG9va0xpc3RlbkFkZHKIAQESSAoeYXV0b21hdGlvbl9tYXhfY29uY3VycmVudF9y'
    'dW5zGBogASgNSBZSG2F1dG9tYXRpb25NYXhDb25jdXJyZW50UnVuc4gBARIbCgZsb2NhbGUYGy'
    'ABKAlIF1IGbG9jYWxliAEBEkoKH2FyY2hpdmVfc25hcHNob3RfcmV0ZW50aW9uX2RheXMYHCAB'
    'KA1IGFIcYXJjaGl2ZVNuYXBzaG90UmV0ZW50aW9uRGF5c4gBARIzChNkaXJlY3RfYXV0b19lbm'
    'FibGVkGB0gASgISBlSEWRpcmVjdEF1dG9FbmFibGVkiAEBEjoKF2RpcmVjdF9hbGxvd19wdWJs'
    'aWNfd2FuGB4gASgISBpSFGRpcmVjdEFsbG93UHVibGljV2FuiAEBEk0KIWRpcmVjdF9hZHZlcn'
    'Rpc2VfZW5kcG9pbnRzX3RvX2h1YhgfIAEoCEgbUh1kaXJlY3RBZHZlcnRpc2VFbmRwb2ludHNU'
    'b0h1YogBARI+ChlkaXJlY3RfbGFuX2JlYWNvbl9lbmFibGVkGCAgASgISBxSFmRpcmVjdExhbk'
    'JlYWNvbkVuYWJsZWSIAQESWgoWZGlyZWN0X2FkdmVydGlzZV9hZGRycxghIAEoCzIkLnZlcmRv'
    'ci5jb3JlLnYxLkRpcmVjdEFkdmVydGlzZUFkZHJzUhRkaXJlY3RBZHZlcnRpc2VBZGRycxJKCg'
    'ttYXJrZXRwbGFjZRgiIAEoCzIoLnZlcmRvci5jb3JlLnYxLk1hcmtldHBsYWNlU2V0dGluZ3NQ'
    'YXRjaFILbWFya2V0cGxhY2USTgoNbmV0d29ya19wcm94eRgjIAEoCzIpLnZlcmRvci5jb3JlLn'
    'YxLk5ldHdvcmtQcm94eVNldHRpbmdzUGF0Y2hSDG5ldHdvcmtQcm94eUITChFfZGVmYXVsdF9w'
    'cm92aWRlckIQCg5fZGVmYXVsdF9tb2RlbEIZChdfZGVmYXVsdF90aGlua2luZ19sZXZlbEIVCh'
    'NfZGlyZWN0X2xpc3Rlbl9hZGRyQhEKD19kaXJlY3RfZW5hYmxlZEIPCg1faHViX2VuZHBvaW50'
    'Qg4KDF9zb2NrZXRfcGF0aEIRCg9fdXBkYXRlX2NoYW5uZWxCGwoZX21heF9yb2xsYmFja19jaG'
    'Vja3BvaW50c0IhCh9fYWxsb3dfYnJvd3Nlcl9pbnRlcm5hbF9jb29raWVzQhkKF19hdXRvX2Fy'
    'Y2hpdmVfaWRsZV9kYXlzQh4KHF9hcmNoaXZlZF93b3JrdHJlZV9tYXhfY291bnRCHQobX2FyY2'
    'hpdmVkX3dvcmt0cmVlX3R0bF9kYXlzQhEKD19tZXJnZV9zdGVlcmluZ0ISChBfbWVyZ2VfZm9s'
    'bG93X3VwQhYKFF9icm93c2VyX3VzZV9lbmFibGVkQhkKF19lbmFibGVfZnVsbF9jZHBfYWNjZX'
    'NzQhcKFV9jb21wdXRlcl91c2VfZW5hYmxlZEIeChxfY29tcHV0ZXJfdXNlX2ltYWdlc19lbmFi'
    'bGVkQhUKE19hdXRvbWF0aW9uX2VuYWJsZWRCHQobX2F1dG9tYXRpb25fd2ViaG9va19lbmFibG'
    'VkQiEKH19hdXRvbWF0aW9uX3dlYmhvb2tfbGlzdGVuX2FkZHJCIQofX2F1dG9tYXRpb25fbWF4'
    'X2NvbmN1cnJlbnRfcnVuc0IJCgdfbG9jYWxlQiIKIF9hcmNoaXZlX3NuYXBzaG90X3JldGVudG'
    'lvbl9kYXlzQhYKFF9kaXJlY3RfYXV0b19lbmFibGVkQhoKGF9kaXJlY3RfYWxsb3dfcHVibGlj'
    'X3dhbkIkCiJfZGlyZWN0X2FkdmVydGlzZV9lbmRwb2ludHNfdG9faHViQhwKGl9kaXJlY3RfbG'
    'FuX2JlYWNvbl9lbmFibGVk');

@$core.Deprecated('Use updateSettingsResponseDescriptor instead')
const UpdateSettingsResponse$json = {
  '1': 'UpdateSettingsResponse',
  '2': [
    {
      '1': 'summary',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetConfigSummaryResponse',
      '10': 'summary'
    },
    {'1': 'applied', '3': 2, '4': 1, '5': 8, '10': 'applied'},
    {'1': 'revision', '3': 3, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'summary_warning', '3': 4, '4': 1, '5': 9, '10': 'summaryWarning'},
  ],
};

/// Descriptor for `UpdateSettingsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSettingsResponseDescriptor = $convert.base64Decode(
    'ChZVcGRhdGVTZXR0aW5nc1Jlc3BvbnNlEkIKB3N1bW1hcnkYASABKAsyKC52ZXJkb3IuY29yZS'
    '52MS5HZXRDb25maWdTdW1tYXJ5UmVzcG9uc2VSB3N1bW1hcnkSGAoHYXBwbGllZBgCIAEoCFIH'
    'YXBwbGllZBIaCghyZXZpc2lvbhgDIAEoBFIIcmV2aXNpb24SJwoPc3VtbWFyeV93YXJuaW5nGA'
    'QgASgJUg5zdW1tYXJ5V2FybmluZw==');

@$core.Deprecated('Use upsertModelProviderRequestDescriptor instead')
const UpsertModelProviderRequest$json = {
  '1': 'UpsertModelProviderRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'base_url', '3': 2, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'api', '3': 3, '4': 1, '5': 9, '10': 'api'},
    {
      '1': 'headers',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpsertModelProviderRequest.HeadersEntry',
      '10': 'headers'
    },
    {
      '1': 'models',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelDefinition',
      '10': 'models'
    },
    {'1': 'display_name', '3': 6, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'preset_id', '3': 7, '4': 1, '5': 9, '10': 'presetId'},
    {'1': 'auth_optional', '3': 8, '4': 1, '5': 8, '10': 'authOptional'},
    {
      '1': 'inline_api_key',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApiKeyAuthInput',
      '10': 'inlineApiKey'
    },
  ],
  '3': [UpsertModelProviderRequest_HeadersEntry$json],
};

@$core.Deprecated('Use upsertModelProviderRequestDescriptor instead')
const UpsertModelProviderRequest_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpsertModelProviderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertModelProviderRequestDescriptor = $convert.base64Decode(
    'ChpVcHNlcnRNb2RlbFByb3ZpZGVyUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
    'lkZXJJZBIZCghiYXNlX3VybBgCIAEoCVIHYmFzZVVybBIQCgNhcGkYAyABKAlSA2FwaRJRCgdo'
    'ZWFkZXJzGAQgAygLMjcudmVyZG9yLmNvcmUudjEuVXBzZXJ0TW9kZWxQcm92aWRlclJlcXVlc3'
    'QuSGVhZGVyc0VudHJ5UgdoZWFkZXJzEjcKBm1vZGVscxgFIAMoCzIfLnZlcmRvci5jb3JlLnYx'
    'Lk1vZGVsRGVmaW5pdGlvblIGbW9kZWxzEiEKDGRpc3BsYXlfbmFtZRgGIAEoCVILZGlzcGxheU'
    '5hbWUSGwoJcHJlc2V0X2lkGAcgASgJUghwcmVzZXRJZBIjCg1hdXRoX29wdGlvbmFsGAggASgI'
    'UgxhdXRoT3B0aW9uYWwSRQoOaW5saW5lX2FwaV9rZXkYCSABKAsyHy52ZXJkb3IuY29yZS52MS'
    '5BcGlLZXlBdXRoSW5wdXRSDGlubGluZUFwaUtleRo6CgxIZWFkZXJzRW50cnkSEAoDa2V5GAEg'
    'ASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use upsertModelProviderResponseDescriptor instead')
const UpsertModelProviderResponse$json = {
  '1': 'UpsertModelProviderResponse',
  '2': [
    {
      '1': 'provider',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelProviderSummary',
      '10': 'provider'
    },
  ],
};

/// Descriptor for `UpsertModelProviderResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertModelProviderResponseDescriptor =
    $convert.base64Decode(
        'ChtVcHNlcnRNb2RlbFByb3ZpZGVyUmVzcG9uc2USQAoIcHJvdmlkZXIYASABKAsyJC52ZXJkb3'
        'IuY29yZS52MS5Nb2RlbFByb3ZpZGVyU3VtbWFyeVIIcHJvdmlkZXI=');

@$core.Deprecated('Use apiKeyAuthInputDescriptor instead')
const ApiKeyAuthInput$json = {
  '1': 'ApiKeyAuthInput',
  '2': [
    {'1': 'api_key', '3': 1, '4': 1, '5': 9, '10': 'apiKey'},
  ],
};

/// Descriptor for `ApiKeyAuthInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List apiKeyAuthInputDescriptor = $convert
    .base64Decode('Cg9BcGlLZXlBdXRoSW5wdXQSFwoHYXBpX2tleRgBIAEoCVIGYXBpS2V5');

@$core.Deprecated('Use oAuthAuthInputDescriptor instead')
const OAuthAuthInput$json = {
  '1': 'OAuthAuthInput',
  '2': [
    {'1': 'access_token', '3': 1, '4': 1, '5': 9, '10': 'accessToken'},
    {'1': 'refresh_token', '3': 2, '4': 1, '5': 9, '10': 'refreshToken'},
    {'1': 'expires_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'expiresUnixMs'},
    {
      '1': 'extra',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.OAuthAuthInput.ExtraEntry',
      '10': 'extra'
    },
  ],
  '3': [OAuthAuthInput_ExtraEntry$json],
};

@$core.Deprecated('Use oAuthAuthInputDescriptor instead')
const OAuthAuthInput_ExtraEntry$json = {
  '1': 'ExtraEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `OAuthAuthInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oAuthAuthInputDescriptor = $convert.base64Decode(
    'Cg5PQXV0aEF1dGhJbnB1dBIhCgxhY2Nlc3NfdG9rZW4YASABKAlSC2FjY2Vzc1Rva2VuEiMKDX'
    'JlZnJlc2hfdG9rZW4YAiABKAlSDHJlZnJlc2hUb2tlbhImCg9leHBpcmVzX3VuaXhfbXMYAyAB'
    'KANSDWV4cGlyZXNVbml4TXMSPwoFZXh0cmEYBCADKAsyKS52ZXJkb3IuY29yZS52MS5PQXV0aE'
    'F1dGhJbnB1dC5FeHRyYUVudHJ5UgVleHRyYRo4CgpFeHRyYUVudHJ5EhAKA2tleRgBIAEoCVID'
    'a2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use setProviderAuthRequestDescriptor instead')
const SetProviderAuthRequest$json = {
  '1': 'SetProviderAuthRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'api_key',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApiKeyAuthInput',
      '9': 0,
      '10': 'apiKey'
    },
    {
      '1': 'oauth',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.OAuthAuthInput',
      '9': 0,
      '10': 'oauth'
    },
  ],
  '8': [
    {'1': 'auth'},
  ],
};

/// Descriptor for `SetProviderAuthRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setProviderAuthRequestDescriptor = $convert.base64Decode(
    'ChZTZXRQcm92aWRlckF1dGhSZXF1ZXN0Eh8KC3Byb3ZpZGVyX2lkGAEgASgJUgpwcm92aWRlck'
    'lkEjoKB2FwaV9rZXkYCiABKAsyHy52ZXJkb3IuY29yZS52MS5BcGlLZXlBdXRoSW5wdXRIAFIG'
    'YXBpS2V5EjYKBW9hdXRoGAsgASgLMh4udmVyZG9yLmNvcmUudjEuT0F1dGhBdXRoSW5wdXRIAF'
    'IFb2F1dGhCBgoEYXV0aA==');

@$core.Deprecated('Use setProviderAuthResponseDescriptor instead')
const SetProviderAuthResponse$json = {
  '1': 'SetProviderAuthResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'auth_configured', '3': 2, '4': 1, '5': 8, '10': 'authConfigured'},
    {'1': 'auth_type', '3': 3, '4': 1, '5': 9, '10': 'authType'},
    {
      '1': 'auth_expires_unix_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'authExpiresUnixMs'
    },
    {'1': 'auth_hint', '3': 5, '4': 1, '5': 9, '10': 'authHint'},
  ],
};

/// Descriptor for `SetProviderAuthResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setProviderAuthResponseDescriptor = $convert.base64Decode(
    'ChdTZXRQcm92aWRlckF1dGhSZXNwb25zZRIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZX'
    'JJZBInCg9hdXRoX2NvbmZpZ3VyZWQYAiABKAhSDmF1dGhDb25maWd1cmVkEhsKCWF1dGhfdHlw'
    'ZRgDIAEoCVIIYXV0aFR5cGUSLwoUYXV0aF9leHBpcmVzX3VuaXhfbXMYBCABKANSEWF1dGhFeH'
    'BpcmVzVW5peE1zEhsKCWF1dGhfaGludBgFIAEoCVIIYXV0aEhpbnQ=');

@$core.Deprecated('Use deleteProviderAuthRequestDescriptor instead')
const DeleteProviderAuthRequest$json = {
  '1': 'DeleteProviderAuthRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
  ],
};

/// Descriptor for `DeleteProviderAuthRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProviderAuthRequestDescriptor =
    $convert.base64Decode(
        'ChlEZWxldGVQcm92aWRlckF1dGhSZXF1ZXN0Eh8KC3Byb3ZpZGVyX2lkGAEgASgJUgpwcm92aW'
        'Rlcklk');

@$core.Deprecated('Use deleteProviderAuthResponseDescriptor instead')
const DeleteProviderAuthResponse$json = {
  '1': 'DeleteProviderAuthResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteProviderAuthResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProviderAuthResponseDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVQcm92aWRlckF1dGhSZXNwb25zZRIYCgdkZWxldGVkGAEgASgIUgdkZWxldGVk');

@$core.Deprecated('Use deleteModelProviderRequestDescriptor instead')
const DeleteModelProviderRequest$json = {
  '1': 'DeleteModelProviderRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'delete_auth', '3': 2, '4': 1, '5': 8, '10': 'deleteAuth'},
  ],
};

/// Descriptor for `DeleteModelProviderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteModelProviderRequestDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVNb2RlbFByb3ZpZGVyUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
        'lkZXJJZBIfCgtkZWxldGVfYXV0aBgCIAEoCFIKZGVsZXRlQXV0aA==');

@$core.Deprecated('Use deleteModelProviderResponseDescriptor instead')
const DeleteModelProviderResponse$json = {
  '1': 'DeleteModelProviderResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'auth_deleted', '3': 2, '4': 1, '5': 8, '10': 'authDeleted'},
    {
      '1': 'cleared_default_chat_model',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'clearedDefaultChatModel'
    },
    {
      '1': 'cleared_capability_model',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'clearedCapabilityModel'
    },
  ],
};

/// Descriptor for `DeleteModelProviderResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteModelProviderResponseDescriptor = $convert.base64Decode(
    'ChtEZWxldGVNb2RlbFByb3ZpZGVyUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZB'
    'IhCgxhdXRoX2RlbGV0ZWQYAiABKAhSC2F1dGhEZWxldGVkEjsKGmNsZWFyZWRfZGVmYXVsdF9j'
    'aGF0X21vZGVsGAMgASgIUhdjbGVhcmVkRGVmYXVsdENoYXRNb2RlbBI4ChhjbGVhcmVkX2NhcG'
    'FiaWxpdHlfbW9kZWwYBCABKAhSFmNsZWFyZWRDYXBhYmlsaXR5TW9kZWw=');

@$core.Deprecated('Use testProviderConnectionRequestDescriptor instead')
const TestProviderConnectionRequest$json = {
  '1': 'TestProviderConnectionRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'base_url', '3': 3, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'api', '3': 4, '4': 1, '5': 9, '10': 'api'},
    {
      '1': 'headers',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TestProviderConnectionRequest.HeadersEntry',
      '10': 'headers'
    },
    {'1': 'ephemeral_api_key', '3': 6, '4': 1, '5': 9, '10': 'ephemeralApiKey'},
    {'1': 'auth_optional', '3': 7, '4': 1, '5': 8, '10': 'authOptional'},
  ],
  '3': [TestProviderConnectionRequest_HeadersEntry$json],
};

@$core.Deprecated('Use testProviderConnectionRequestDescriptor instead')
const TestProviderConnectionRequest_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `TestProviderConnectionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testProviderConnectionRequestDescriptor = $convert.base64Decode(
    'Ch1UZXN0UHJvdmlkZXJDb25uZWN0aW9uUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcH'
    'JvdmlkZXJJZBIZCghtb2RlbF9pZBgCIAEoCVIHbW9kZWxJZBIZCghiYXNlX3VybBgDIAEoCVIH'
    'YmFzZVVybBIQCgNhcGkYBCABKAlSA2FwaRJUCgdoZWFkZXJzGAUgAygLMjoudmVyZG9yLmNvcm'
    'UudjEuVGVzdFByb3ZpZGVyQ29ubmVjdGlvblJlcXVlc3QuSGVhZGVyc0VudHJ5UgdoZWFkZXJz'
    'EioKEWVwaGVtZXJhbF9hcGlfa2V5GAYgASgJUg9lcGhlbWVyYWxBcGlLZXkSIwoNYXV0aF9vcH'
    'Rpb25hbBgHIAEoCFIMYXV0aE9wdGlvbmFsGjoKDEhlYWRlcnNFbnRyeRIQCgNrZXkYASABKAlS'
    'A2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use testProviderConnectionResponseDescriptor instead')
const TestProviderConnectionResponse$json = {
  '1': 'TestProviderConnectionResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'latency_ms', '3': 2, '4': 1, '5': 3, '10': 'latencyMs'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `TestProviderConnectionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testProviderConnectionResponseDescriptor =
    $convert.base64Decode(
        'Ch5UZXN0UHJvdmlkZXJDb25uZWN0aW9uUmVzcG9uc2USDgoCb2sYASABKAhSAm9rEh0KCmxhdG'
        'VuY3lfbXMYAiABKANSCWxhdGVuY3lNcxIYCgdtZXNzYWdlGAMgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use fetchProviderModelsRequestDescriptor instead')
const FetchProviderModelsRequest$json = {
  '1': 'FetchProviderModelsRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'base_url', '3': 2, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'api', '3': 3, '4': 1, '5': 9, '10': 'api'},
    {
      '1': 'headers',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.FetchProviderModelsRequest.HeadersEntry',
      '10': 'headers'
    },
    {'1': 'ephemeral_api_key', '3': 5, '4': 1, '5': 9, '10': 'ephemeralApiKey'},
    {'1': 'auth_optional', '3': 6, '4': 1, '5': 8, '10': 'authOptional'},
  ],
  '3': [FetchProviderModelsRequest_HeadersEntry$json],
};

@$core.Deprecated('Use fetchProviderModelsRequestDescriptor instead')
const FetchProviderModelsRequest_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `FetchProviderModelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fetchProviderModelsRequestDescriptor = $convert.base64Decode(
    'ChpGZXRjaFByb3ZpZGVyTW9kZWxzUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
    'lkZXJJZBIZCghiYXNlX3VybBgCIAEoCVIHYmFzZVVybBIQCgNhcGkYAyABKAlSA2FwaRJRCgdo'
    'ZWFkZXJzGAQgAygLMjcudmVyZG9yLmNvcmUudjEuRmV0Y2hQcm92aWRlck1vZGVsc1JlcXVlc3'
    'QuSGVhZGVyc0VudHJ5UgdoZWFkZXJzEioKEWVwaGVtZXJhbF9hcGlfa2V5GAUgASgJUg9lcGhl'
    'bWVyYWxBcGlLZXkSIwoNYXV0aF9vcHRpb25hbBgGIAEoCFIMYXV0aE9wdGlvbmFsGjoKDEhlYW'
    'RlcnNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use fetchProviderModelsResponseDescriptor instead')
const FetchProviderModelsResponse$json = {
  '1': 'FetchProviderModelsResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {
      '1': 'supports_model_listing',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'supportsModelListing'
    },
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'models',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelDefinition',
      '10': 'models'
    },
  ],
};

/// Descriptor for `FetchProviderModelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fetchProviderModelsResponseDescriptor = $convert.base64Decode(
    'ChtGZXRjaFByb3ZpZGVyTW9kZWxzUmVzcG9uc2USDgoCb2sYASABKAhSAm9rEjQKFnN1cHBvcn'
    'RzX21vZGVsX2xpc3RpbmcYAiABKAhSFHN1cHBvcnRzTW9kZWxMaXN0aW5nEhgKB21lc3NhZ2UY'
    'AyABKAlSB21lc3NhZ2USNwoGbW9kZWxzGAQgAygLMh8udmVyZG9yLmNvcmUudjEuTW9kZWxEZW'
    'Zpbml0aW9uUgZtb2RlbHM=');

@$core.Deprecated('Use providerPresetDescriptor instead')
const ProviderPreset$json = {
  '1': 'ProviderPreset',
  '2': [
    {'1': 'preset_id', '3': 1, '4': 1, '5': 9, '10': 'presetId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'default_api', '3': 3, '4': 1, '5': 9, '10': 'defaultApi'},
    {'1': 'supported_apis', '3': 4, '4': 3, '5': 9, '10': 'supportedApis'},
    {'1': 'default_base_url', '3': 5, '4': 1, '5': 9, '10': 'defaultBaseUrl'},
    {'1': 'suggested_env_var', '3': 6, '4': 1, '5': 9, '10': 'suggestedEnvVar'},
    {'1': 'auth_optional', '3': 7, '4': 1, '5': 8, '10': 'authOptional'},
    {
      '1': 'supports_model_listing',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'supportsModelListing'
    },
  ],
};

/// Descriptor for `ProviderPreset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List providerPresetDescriptor = $convert.base64Decode(
    'Cg5Qcm92aWRlclByZXNldBIbCglwcmVzZXRfaWQYASABKAlSCHByZXNldElkEiEKDGRpc3BsYX'
    'lfbmFtZRgCIAEoCVILZGlzcGxheU5hbWUSHwoLZGVmYXVsdF9hcGkYAyABKAlSCmRlZmF1bHRB'
    'cGkSJQoOc3VwcG9ydGVkX2FwaXMYBCADKAlSDXN1cHBvcnRlZEFwaXMSKAoQZGVmYXVsdF9iYX'
    'NlX3VybBgFIAEoCVIOZGVmYXVsdEJhc2VVcmwSKgoRc3VnZ2VzdGVkX2Vudl92YXIYBiABKAlS'
    'D3N1Z2dlc3RlZEVudlZhchIjCg1hdXRoX29wdGlvbmFsGAcgASgIUgxhdXRoT3B0aW9uYWwSNA'
    'oWc3VwcG9ydHNfbW9kZWxfbGlzdGluZxgIIAEoCFIUc3VwcG9ydHNNb2RlbExpc3Rpbmc=');

@$core.Deprecated('Use listProviderPresetsRequestDescriptor instead')
const ListProviderPresetsRequest$json = {
  '1': 'ListProviderPresetsRequest',
};

/// Descriptor for `ListProviderPresetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listProviderPresetsRequestDescriptor =
    $convert.base64Decode('ChpMaXN0UHJvdmlkZXJQcmVzZXRzUmVxdWVzdA==');

@$core.Deprecated('Use listProviderPresetsResponseDescriptor instead')
const ListProviderPresetsResponse$json = {
  '1': 'ListProviderPresetsResponse',
  '2': [
    {
      '1': 'presets',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProviderPreset',
      '10': 'presets'
    },
  ],
};

/// Descriptor for `ListProviderPresetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listProviderPresetsResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0UHJvdmlkZXJQcmVzZXRzUmVzcG9uc2USOAoHcHJlc2V0cxgBIAMoCzIeLnZlcmRvci'
        '5jb3JlLnYxLlByb3ZpZGVyUHJlc2V0UgdwcmVzZXRz');

@$core.Deprecated('Use mcpToolSummaryDescriptor instead')
const McpToolSummary$json = {
  '1': 'McpToolSummary',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `McpToolSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mcpToolSummaryDescriptor = $convert.base64Decode(
    'Cg5NY3BUb29sU3VtbWFyeRISCgRuYW1lGAEgASgJUgRuYW1lEiAKC2Rlc2NyaXB0aW9uGAIgAS'
    'gJUgtkZXNjcmlwdGlvbg==');

@$core.Deprecated('Use mcpServerSummaryDescriptor instead')
const McpServerSummary$json = {
  '1': 'McpServerSummary',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'transport', '3': 2, '4': 1, '5': 9, '10': 'transport'},
    {'1': 'target', '3': 3, '4': 1, '5': 9, '10': 'target'},
    {'1': 'connected', '3': 4, '4': 1, '5': 8, '10': 'connected'},
    {'1': 'tool_count', '3': 5, '4': 1, '5': 13, '10': 'toolCount'},
    {'1': 'last_error', '3': 6, '4': 1, '5': 9, '10': 'lastError'},
    {'1': 'enabled', '3': 7, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
    {'1': 'origin_kind', '3': 9, '4': 1, '5': 9, '10': 'originKind'},
    {'1': 'source_plugin_id', '3': 10, '4': 1, '5': 9, '10': 'sourcePluginId'},
    {
      '1': 'tools',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.McpToolSummary',
      '10': 'tools'
    },
    {'1': 'origin_ecosystem', '3': 12, '4': 1, '5': 9, '10': 'originEcosystem'},
    {'1': 'origin_scope', '3': 13, '4': 1, '5': 9, '10': 'originScope'},
    {
      '1': 'readonly_external',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'readonlyExternal'
    },
    {'1': 'approval_state', '3': 15, '4': 1, '5': 9, '10': 'approvalState'},
    {'1': 'origin_key', '3': 16, '4': 1, '5': 9, '10': 'originKey'},
    {'1': 'source_sha256', '3': 17, '4': 1, '5': 9, '10': 'sourceSha256'},
    {
      '1': 'shadowed_ecosystems',
      '3': 18,
      '4': 3,
      '5': 9,
      '10': 'shadowedEcosystems'
    },
  ],
};

/// Descriptor for `McpServerSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mcpServerSummaryDescriptor = $convert.base64Decode(
    'ChBNY3BTZXJ2ZXJTdW1tYXJ5EhIKBG5hbWUYASABKAlSBG5hbWUSHAoJdHJhbnNwb3J0GAIgAS'
    'gJUgl0cmFuc3BvcnQSFgoGdGFyZ2V0GAMgASgJUgZ0YXJnZXQSHAoJY29ubmVjdGVkGAQgASgI'
    'Ugljb25uZWN0ZWQSHQoKdG9vbF9jb3VudBgFIAEoDVIJdG9vbENvdW50Eh0KCmxhc3RfZXJyb3'
    'IYBiABKAlSCWxhc3RFcnJvchIYCgdlbmFibGVkGAcgASgIUgdlbmFibGVkEhYKBnN0YXR1cxgI'
    'IAEoCVIGc3RhdHVzEh8KC29yaWdpbl9raW5kGAkgASgJUgpvcmlnaW5LaW5kEigKEHNvdXJjZV'
    '9wbHVnaW5faWQYCiABKAlSDnNvdXJjZVBsdWdpbklkEjQKBXRvb2xzGAsgAygLMh4udmVyZG9y'
    'LmNvcmUudjEuTWNwVG9vbFN1bW1hcnlSBXRvb2xzEikKEG9yaWdpbl9lY29zeXN0ZW0YDCABKA'
    'lSD29yaWdpbkVjb3N5c3RlbRIhCgxvcmlnaW5fc2NvcGUYDSABKAlSC29yaWdpblNjb3BlEisK'
    'EXJlYWRvbmx5X2V4dGVybmFsGA4gASgIUhByZWFkb25seUV4dGVybmFsEiUKDmFwcHJvdmFsX3'
    'N0YXRlGA8gASgJUg1hcHByb3ZhbFN0YXRlEh0KCm9yaWdpbl9rZXkYECABKAlSCW9yaWdpbktl'
    'eRIjCg1zb3VyY2Vfc2hhMjU2GBEgASgJUgxzb3VyY2VTaGEyNTYSLwoTc2hhZG93ZWRfZWNvc3'
    'lzdGVtcxgSIAMoCVISc2hhZG93ZWRFY29zeXN0ZW1z');

@$core.Deprecated('Use listMcpServersRequestDescriptor instead')
const ListMcpServersRequest$json = {
  '1': 'ListMcpServersRequest',
};

/// Descriptor for `ListMcpServersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMcpServersRequestDescriptor =
    $convert.base64Decode('ChVMaXN0TWNwU2VydmVyc1JlcXVlc3Q=');

@$core.Deprecated('Use listMcpServersResponseDescriptor instead')
const ListMcpServersResponse$json = {
  '1': 'ListMcpServersResponse',
  '2': [
    {
      '1': 'servers',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.McpServerSummary',
      '10': 'servers'
    },
  ],
};

/// Descriptor for `ListMcpServersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMcpServersResponseDescriptor =
    $convert.base64Decode(
        'ChZMaXN0TWNwU2VydmVyc1Jlc3BvbnNlEjoKB3NlcnZlcnMYASADKAsyIC52ZXJkb3IuY29yZS'
        '52MS5NY3BTZXJ2ZXJTdW1tYXJ5UgdzZXJ2ZXJz');

@$core.Deprecated('Use upsertMcpServerRequestDescriptor instead')
const UpsertMcpServerRequest$json = {
  '1': 'UpsertMcpServerRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'transport', '3': 2, '4': 1, '5': 9, '10': 'transport'},
    {'1': 'command', '3': 3, '4': 1, '5': 9, '10': 'command'},
    {'1': 'args', '3': 4, '4': 3, '5': 9, '10': 'args'},
    {'1': 'cwd', '3': 5, '4': 1, '5': 9, '10': 'cwd'},
    {'1': 'url', '3': 6, '4': 1, '5': 9, '10': 'url'},
    {
      '1': 'headers',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpsertMcpServerRequest.HeadersEntry',
      '10': 'headers'
    },
    {
      '1': 'env',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpsertMcpServerRequest.EnvEntry',
      '10': 'env'
    },
    {'1': 'unset_env_keys', '3': 9, '4': 3, '5': 9, '10': 'unsetEnvKeys'},
    {
      '1': 'unset_header_keys',
      '3': 10,
      '4': 3,
      '5': 9,
      '10': 'unsetHeaderKeys'
    },
    {
      '1': 'startup_timeout_sec',
      '3': 11,
      '4': 1,
      '5': 13,
      '10': 'startupTimeoutSec'
    },
    {'1': 'tool_timeout_sec', '3': 12, '4': 1, '5': 13, '10': 'toolTimeoutSec'},
    {'1': 'enabled', '3': 13, '4': 1, '5': 8, '10': 'enabled'},
  ],
  '3': [
    UpsertMcpServerRequest_HeadersEntry$json,
    UpsertMcpServerRequest_EnvEntry$json
  ],
};

@$core.Deprecated('Use upsertMcpServerRequestDescriptor instead')
const UpsertMcpServerRequest_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use upsertMcpServerRequestDescriptor instead')
const UpsertMcpServerRequest_EnvEntry$json = {
  '1': 'EnvEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpsertMcpServerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertMcpServerRequestDescriptor = $convert.base64Decode(
    'ChZVcHNlcnRNY3BTZXJ2ZXJSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSHAoJdHJhbnNwb3'
    'J0GAIgASgJUgl0cmFuc3BvcnQSGAoHY29tbWFuZBgDIAEoCVIHY29tbWFuZBISCgRhcmdzGAQg'
    'AygJUgRhcmdzEhAKA2N3ZBgFIAEoCVIDY3dkEhAKA3VybBgGIAEoCVIDdXJsEk0KB2hlYWRlcn'
    'MYByADKAsyMy52ZXJkb3IuY29yZS52MS5VcHNlcnRNY3BTZXJ2ZXJSZXF1ZXN0LkhlYWRlcnNF'
    'bnRyeVIHaGVhZGVycxJBCgNlbnYYCCADKAsyLy52ZXJkb3IuY29yZS52MS5VcHNlcnRNY3BTZX'
    'J2ZXJSZXF1ZXN0LkVudkVudHJ5UgNlbnYSJAoOdW5zZXRfZW52X2tleXMYCSADKAlSDHVuc2V0'
    'RW52S2V5cxIqChF1bnNldF9oZWFkZXJfa2V5cxgKIAMoCVIPdW5zZXRIZWFkZXJLZXlzEi4KE3'
    'N0YXJ0dXBfdGltZW91dF9zZWMYCyABKA1SEXN0YXJ0dXBUaW1lb3V0U2VjEigKEHRvb2xfdGlt'
    'ZW91dF9zZWMYDCABKA1SDnRvb2xUaW1lb3V0U2VjEhgKB2VuYWJsZWQYDSABKAhSB2VuYWJsZW'
    'QaOgoMSGVhZGVyc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1'
    'ZToCOAEaNgoIRW52RW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbH'
    'VlOgI4AQ==');

@$core.Deprecated('Use upsertMcpServerResponseDescriptor instead')
const UpsertMcpServerResponse$json = {
  '1': 'UpsertMcpServerResponse',
  '2': [
    {
      '1': 'server',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.McpServerSummary',
      '10': 'server'
    },
  ],
};

/// Descriptor for `UpsertMcpServerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertMcpServerResponseDescriptor =
    $convert.base64Decode(
        'ChdVcHNlcnRNY3BTZXJ2ZXJSZXNwb25zZRI4CgZzZXJ2ZXIYASABKAsyIC52ZXJkb3IuY29yZS'
        '52MS5NY3BTZXJ2ZXJTdW1tYXJ5UgZzZXJ2ZXI=');

@$core.Deprecated('Use deleteMcpServerRequestDescriptor instead')
const DeleteMcpServerRequest$json = {
  '1': 'DeleteMcpServerRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `DeleteMcpServerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteMcpServerRequestDescriptor =
    $convert.base64Decode(
        'ChZEZWxldGVNY3BTZXJ2ZXJSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWU=');

@$core.Deprecated('Use deleteMcpServerResponseDescriptor instead')
const DeleteMcpServerResponse$json = {
  '1': 'DeleteMcpServerResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `DeleteMcpServerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteMcpServerResponseDescriptor =
    $convert.base64Decode(
        'ChdEZWxldGVNY3BTZXJ2ZXJSZXNwb25zZRIYCgdkZWxldGVkGAEgASgIUgdkZWxldGVkEhIKBG'
        '5hbWUYAiABKAlSBG5hbWU=');

@$core.Deprecated('Use setMcpServerEnabledRequestDescriptor instead')
const SetMcpServerEnabledRequest$json = {
  '1': 'SetMcpServerEnabledRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'enabled', '3': 2, '4': 1, '5': 8, '10': 'enabled'},
  ],
};

/// Descriptor for `SetMcpServerEnabledRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMcpServerEnabledRequestDescriptor =
    $convert.base64Decode(
        'ChpTZXRNY3BTZXJ2ZXJFbmFibGVkUmVxdWVzdBISCgRuYW1lGAEgASgJUgRuYW1lEhgKB2VuYW'
        'JsZWQYAiABKAhSB2VuYWJsZWQ=');

@$core.Deprecated('Use setMcpServerEnabledResponseDescriptor instead')
const SetMcpServerEnabledResponse$json = {
  '1': 'SetMcpServerEnabledResponse',
  '2': [
    {
      '1': 'server',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.McpServerSummary',
      '10': 'server'
    },
  ],
};

/// Descriptor for `SetMcpServerEnabledResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMcpServerEnabledResponseDescriptor =
    $convert.base64Decode(
        'ChtTZXRNY3BTZXJ2ZXJFbmFibGVkUmVzcG9uc2USOAoGc2VydmVyGAEgASgLMiAudmVyZG9yLm'
        'NvcmUudjEuTWNwU2VydmVyU3VtbWFyeVIGc2VydmVy');

@$core.Deprecated('Use reconnectMcpServerRequestDescriptor instead')
const ReconnectMcpServerRequest$json = {
  '1': 'ReconnectMcpServerRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `ReconnectMcpServerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reconnectMcpServerRequestDescriptor =
    $convert.base64Decode(
        'ChlSZWNvbm5lY3RNY3BTZXJ2ZXJSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWU=');

@$core.Deprecated('Use reconnectMcpServerResponseDescriptor instead')
const ReconnectMcpServerResponse$json = {
  '1': 'ReconnectMcpServerResponse',
  '2': [
    {
      '1': 'server',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.McpServerSummary',
      '10': 'server'
    },
  ],
};

/// Descriptor for `ReconnectMcpServerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reconnectMcpServerResponseDescriptor =
    $convert.base64Decode(
        'ChpSZWNvbm5lY3RNY3BTZXJ2ZXJSZXNwb25zZRI4CgZzZXJ2ZXIYASABKAsyIC52ZXJkb3IuY2'
        '9yZS52MS5NY3BTZXJ2ZXJTdW1tYXJ5UgZzZXJ2ZXI=');

@$core.Deprecated('Use updateHarnessConfigRequestDescriptor instead')
const UpdateHarnessConfigRequest$json = {
  '1': 'UpdateHarnessConfigRequest',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'kind'
    },
    {
      '1': 'enabled',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'enabled',
      '17': true
    },
    {
      '1': 'binary_path',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'binaryPath',
      '17': true
    },
    {
      '1': 'default_permission_mode',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'defaultPermissionMode',
      '17': true
    },
    {
      '1': 'inject_verdor_api',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 3,
      '10': 'injectVerdorApi',
      '17': true
    },
    {
      '1': 'options',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpdateHarnessConfigRequest.OptionsEntry',
      '10': 'options'
    },
    {
      '1': 'isolation_mode',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessIsolationMode',
      '9': 4,
      '10': 'isolationMode',
      '17': true
    },
    {'1': 'provider_id', '3': 8, '4': 1, '5': 9, '10': 'providerId'},
  ],
  '3': [UpdateHarnessConfigRequest_OptionsEntry$json],
  '8': [
    {'1': '_enabled'},
    {'1': '_binary_path'},
    {'1': '_default_permission_mode'},
    {'1': '_inject_verdor_api'},
    {'1': '_isolation_mode'},
  ],
};

@$core.Deprecated('Use updateHarnessConfigRequestDescriptor instead')
const UpdateHarnessConfigRequest_OptionsEntry$json = {
  '1': 'OptionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpdateHarnessConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateHarnessConfigRequestDescriptor = $convert.base64Decode(
    'ChpVcGRhdGVIYXJuZXNzQ29uZmlnUmVxdWVzdBIvCgRraW5kGAEgASgOMhsudmVyZG9yLmNvcm'
    'UudjEuSGFybmVzc0tpbmRSBGtpbmQSHQoHZW5hYmxlZBgCIAEoCEgAUgdlbmFibGVkiAEBEiQK'
    'C2JpbmFyeV9wYXRoGAMgASgJSAFSCmJpbmFyeVBhdGiIAQESOwoXZGVmYXVsdF9wZXJtaXNzaW'
    '9uX21vZGUYBCABKAlIAlIVZGVmYXVsdFBlcm1pc3Npb25Nb2RliAEBEi8KEWluamVjdF92ZXJk'
    'b3JfYXBpGAUgASgISANSD2luamVjdFZlcmRvckFwaYgBARJRCgdvcHRpb25zGAYgAygLMjcudm'
    'VyZG9yLmNvcmUudjEuVXBkYXRlSGFybmVzc0NvbmZpZ1JlcXVlc3QuT3B0aW9uc0VudHJ5Ugdv'
    'cHRpb25zElAKDmlzb2xhdGlvbl9tb2RlGAcgASgOMiQudmVyZG9yLmNvcmUudjEuSGFybmVzc0'
    'lzb2xhdGlvbk1vZGVIBFINaXNvbGF0aW9uTW9kZYgBARIfCgtwcm92aWRlcl9pZBgIIAEoCVIK'
    'cHJvdmlkZXJJZBo6CgxPcHRpb25zRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAi'
    'ABKAlSBXZhbHVlOgI4AUIKCghfZW5hYmxlZEIOCgxfYmluYXJ5X3BhdGhCGgoYX2RlZmF1bHRf'
    'cGVybWlzc2lvbl9tb2RlQhQKEl9pbmplY3RfdmVyZG9yX2FwaUIRCg9faXNvbGF0aW9uX21vZG'
    'U=');

@$core.Deprecated('Use updateHarnessConfigResponseDescriptor instead')
const UpdateHarnessConfigResponse$json = {
  '1': 'UpdateHarnessConfigResponse',
  '2': [
    {
      '1': 'harness',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessConfigSummary',
      '10': 'harness'
    },
  ],
};

/// Descriptor for `UpdateHarnessConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateHarnessConfigResponseDescriptor =
    $convert.base64Decode(
        'ChtVcGRhdGVIYXJuZXNzQ29uZmlnUmVzcG9uc2USPgoHaGFybmVzcxgBIAEoCzIkLnZlcmRvci'
        '5jb3JlLnYxLkhhcm5lc3NDb25maWdTdW1tYXJ5UgdoYXJuZXNz');

@$core.Deprecated('Use upsertCustomAcpProviderRequestDescriptor instead')
const UpsertCustomAcpProviderRequest$json = {
  '1': 'UpsertCustomAcpProviderRequest',
  '2': [
    {'1': 'slug', '3': 1, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'command', '3': 3, '4': 1, '5': 9, '10': 'command'},
    {'1': 'args', '3': 4, '4': 3, '5': 9, '10': 'args'},
    {
      '1': 'env',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpsertCustomAcpProviderRequest.EnvEntry',
      '10': 'env'
    },
    {'1': 'unset_env_keys', '3': 6, '4': 3, '5': 9, '10': 'unsetEnvKeys'},
    {
      '1': 'allow_multiplexing',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'allowMultiplexing'
    },
    {'1': 'enabled', '3': 8, '4': 1, '5': 8, '10': 'enabled'},
  ],
  '3': [UpsertCustomAcpProviderRequest_EnvEntry$json],
};

@$core.Deprecated('Use upsertCustomAcpProviderRequestDescriptor instead')
const UpsertCustomAcpProviderRequest_EnvEntry$json = {
  '1': 'EnvEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpsertCustomAcpProviderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertCustomAcpProviderRequestDescriptor = $convert.base64Decode(
    'Ch5VcHNlcnRDdXN0b21BY3BQcm92aWRlclJlcXVlc3QSEgoEc2x1ZxgBIAEoCVIEc2x1ZxIhCg'
    'xkaXNwbGF5X25hbWUYAiABKAlSC2Rpc3BsYXlOYW1lEhgKB2NvbW1hbmQYAyABKAlSB2NvbW1h'
    'bmQSEgoEYXJncxgEIAMoCVIEYXJncxJJCgNlbnYYBSADKAsyNy52ZXJkb3IuY29yZS52MS5VcH'
    'NlcnRDdXN0b21BY3BQcm92aWRlclJlcXVlc3QuRW52RW50cnlSA2VudhIkCg51bnNldF9lbnZf'
    'a2V5cxgGIAMoCVIMdW5zZXRFbnZLZXlzEi0KEmFsbG93X211bHRpcGxleGluZxgHIAEoCFIRYW'
    'xsb3dNdWx0aXBsZXhpbmcSGAoHZW5hYmxlZBgIIAEoCFIHZW5hYmxlZBo2CghFbnZFbnRyeRIQ'
    'CgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use upsertCustomAcpProviderResponseDescriptor instead')
const UpsertCustomAcpProviderResponse$json = {
  '1': 'UpsertCustomAcpProviderResponse',
  '2': [
    {
      '1': 'provider',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CustomAcpProviderSummary',
      '10': 'provider'
    },
  ],
};

/// Descriptor for `UpsertCustomAcpProviderResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertCustomAcpProviderResponseDescriptor =
    $convert.base64Decode(
        'Ch9VcHNlcnRDdXN0b21BY3BQcm92aWRlclJlc3BvbnNlEkQKCHByb3ZpZGVyGAEgASgLMigudm'
        'VyZG9yLmNvcmUudjEuQ3VzdG9tQWNwUHJvdmlkZXJTdW1tYXJ5Ughwcm92aWRlcg==');

@$core.Deprecated('Use deleteCustomAcpProviderRequestDescriptor instead')
const DeleteCustomAcpProviderRequest$json = {
  '1': 'DeleteCustomAcpProviderRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
  ],
};

/// Descriptor for `DeleteCustomAcpProviderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCustomAcpProviderRequestDescriptor =
    $convert.base64Decode(
        'Ch5EZWxldGVDdXN0b21BY3BQcm92aWRlclJlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCn'
        'Byb3ZpZGVySWQ=');

@$core.Deprecated('Use deleteCustomAcpProviderResponseDescriptor instead')
const DeleteCustomAcpProviderResponse$json = {
  '1': 'DeleteCustomAcpProviderResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteCustomAcpProviderResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCustomAcpProviderResponseDescriptor =
    $convert.base64Decode(
        'Ch9EZWxldGVDdXN0b21BY3BQcm92aWRlclJlc3BvbnNlEhgKB2RlbGV0ZWQYASABKAhSB2RlbG'
        'V0ZWQ=');

@$core.Deprecated('Use getIdentityRequestDescriptor instead')
const GetIdentityRequest$json = {
  '1': 'GetIdentityRequest',
};

/// Descriptor for `GetIdentityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIdentityRequestDescriptor =
    $convert.base64Decode('ChJHZXRJZGVudGl0eVJlcXVlc3Q=');

@$core.Deprecated('Use getIdentityResponseDescriptor instead')
const GetIdentityResponse$json = {
  '1': 'GetIdentityResponse',
  '2': [
    {'1': 'daemon_id', '3': 1, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'host_hash', '3': 2, '4': 1, '5': 9, '10': 'hostHash'},
    {'1': 'hostname', '3': 3, '4': 1, '5': 9, '10': 'hostname'},
    {
      '1': 'static_public_key_hex',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'staticPublicKeyHex'
    },
    {
      '1': 'static_public_key_fingerprint',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'staticPublicKeyFingerprint'
    },
    {
      '1': 'direct_cert_sha256',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'directCertSha256'
    },
  ],
};

/// Descriptor for `GetIdentityResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIdentityResponseDescriptor = $convert.base64Decode(
    'ChNHZXRJZGVudGl0eVJlc3BvbnNlEhsKCWRhZW1vbl9pZBgBIAEoCVIIZGFlbW9uSWQSGwoJaG'
    '9zdF9oYXNoGAIgASgJUghob3N0SGFzaBIaCghob3N0bmFtZRgDIAEoCVIIaG9zdG5hbWUSMQoV'
    'c3RhdGljX3B1YmxpY19rZXlfaGV4GAQgASgJUhJzdGF0aWNQdWJsaWNLZXlIZXgSQQodc3RhdG'
    'ljX3B1YmxpY19rZXlfZmluZ2VycHJpbnQYBSABKAlSGnN0YXRpY1B1YmxpY0tleUZpbmdlcnBy'
    'aW50EiwKEmRpcmVjdF9jZXJ0X3NoYTI1NhgGIAEoCVIQZGlyZWN0Q2VydFNoYTI1Ng==');

@$core.Deprecated('Use diagnosticCheckDescriptor instead')
const DiagnosticCheck$json = {
  '1': 'DiagnosticCheck',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `DiagnosticCheck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List diagnosticCheckDescriptor = $convert.base64Decode(
    'Cg9EaWFnbm9zdGljQ2hlY2sSEgoEbmFtZRgBIAEoCVIEbmFtZRIWCgZzdGF0dXMYAiABKAlSBn'
    'N0YXR1cxIYCgdtZXNzYWdlGAMgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use getDiagnosticsRequestDescriptor instead')
const GetDiagnosticsRequest$json = {
  '1': 'GetDiagnosticsRequest',
};

/// Descriptor for `GetDiagnosticsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDiagnosticsRequestDescriptor =
    $convert.base64Decode('ChVHZXREaWFnbm9zdGljc1JlcXVlc3Q=');

@$core.Deprecated('Use getDiagnosticsResponseDescriptor instead')
const GetDiagnosticsResponse$json = {
  '1': 'GetDiagnosticsResponse',
  '2': [
    {'1': 'daemon_dir', '3': 1, '4': 1, '5': 9, '10': 'daemonDir'},
    {'1': 'socket_path', '3': 2, '4': 1, '5': 9, '10': 'socketPath'},
    {'1': 'database_path', '3': 3, '4': 1, '5': 9, '10': 'databasePath'},
    {'1': 'database_ok', '3': 4, '4': 1, '5': 8, '10': 'databaseOk'},
    {
      '1': 'instruction_source',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.InstructionSource',
      '10': 'instructionSource'
    },
    {'1': 'instruction_path', '3': 6, '4': 1, '5': 9, '10': 'instructionPath'},
    {
      '1': 'instruction_error',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'instructionError'
    },
    {
      '1': 'checks',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DiagnosticCheck',
      '10': 'checks'
    },
  ],
};

/// Descriptor for `GetDiagnosticsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDiagnosticsResponseDescriptor = $convert.base64Decode(
    'ChZHZXREaWFnbm9zdGljc1Jlc3BvbnNlEh0KCmRhZW1vbl9kaXIYASABKAlSCWRhZW1vbkRpch'
    'IfCgtzb2NrZXRfcGF0aBgCIAEoCVIKc29ja2V0UGF0aBIjCg1kYXRhYmFzZV9wYXRoGAMgASgJ'
    'UgxkYXRhYmFzZVBhdGgSHwoLZGF0YWJhc2Vfb2sYBCABKAhSCmRhdGFiYXNlT2sSUAoSaW5zdH'
    'J1Y3Rpb25fc291cmNlGAUgASgOMiEudmVyZG9yLmNvcmUudjEuSW5zdHJ1Y3Rpb25Tb3VyY2VS'
    'EWluc3RydWN0aW9uU291cmNlEikKEGluc3RydWN0aW9uX3BhdGgYBiABKAlSD2luc3RydWN0aW'
    '9uUGF0aBIrChFpbnN0cnVjdGlvbl9lcnJvchgHIAEoCVIQaW5zdHJ1Y3Rpb25FcnJvchI3CgZj'
    'aGVja3MYCCADKAsyHy52ZXJkb3IuY29yZS52MS5EaWFnbm9zdGljQ2hlY2tSBmNoZWNrcw==');

@$core.Deprecated('Use exportDiagnosticLogsRequestDescriptor instead')
const ExportDiagnosticLogsRequest$json = {
  '1': 'ExportDiagnosticLogsRequest',
  '2': [
    {'1': 'since_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'sinceUnixMs'},
    {'1': 'max_total_bytes', '3': 2, '4': 1, '5': 13, '10': 'maxTotalBytes'},
    {
      '1': 'include_plugin_logs',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'includePluginLogs'
    },
    {
      '1': 'include_diagnostics',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'includeDiagnostics'
    },
    {'1': 'mask_home_dir', '3': 5, '4': 1, '5': 8, '10': 'maskHomeDir'},
  ],
};

/// Descriptor for `ExportDiagnosticLogsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportDiagnosticLogsRequestDescriptor = $convert.base64Decode(
    'ChtFeHBvcnREaWFnbm9zdGljTG9nc1JlcXVlc3QSIgoNc2luY2VfdW5peF9tcxgBIAEoA1ILc2'
    'luY2VVbml4TXMSJgoPbWF4X3RvdGFsX2J5dGVzGAIgASgNUg1tYXhUb3RhbEJ5dGVzEi4KE2lu'
    'Y2x1ZGVfcGx1Z2luX2xvZ3MYAyABKAhSEWluY2x1ZGVQbHVnaW5Mb2dzEi8KE2luY2x1ZGVfZG'
    'lhZ25vc3RpY3MYBCABKAhSEmluY2x1ZGVEaWFnbm9zdGljcxIiCg1tYXNrX2hvbWVfZGlyGAUg'
    'ASgIUgttYXNrSG9tZURpcg==');

@$core.Deprecated('Use diagnosticLogFileDescriptor instead')
const DiagnosticLogFile$json = {
  '1': 'DiagnosticLogFile',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {'1': 'original_bytes', '3': 3, '4': 1, '5': 4, '10': 'originalBytes'},
    {'1': 'truncated', '3': 4, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'redaction_count', '3': 5, '4': 1, '5': 13, '10': 'redactionCount'},
    {'1': 'modified_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'modifiedUnixMs'},
  ],
};

/// Descriptor for `DiagnosticLogFile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List diagnosticLogFileDescriptor = $convert.base64Decode(
    'ChFEaWFnbm9zdGljTG9nRmlsZRISCgRuYW1lGAEgASgJUgRuYW1lEhgKB2NvbnRlbnQYAiABKA'
    'lSB2NvbnRlbnQSJQoOb3JpZ2luYWxfYnl0ZXMYAyABKARSDW9yaWdpbmFsQnl0ZXMSHAoJdHJ1'
    'bmNhdGVkGAQgASgIUgl0cnVuY2F0ZWQSJwoPcmVkYWN0aW9uX2NvdW50GAUgASgNUg5yZWRhY3'
    'Rpb25Db3VudBIoChBtb2RpZmllZF91bml4X21zGAYgASgDUg5tb2RpZmllZFVuaXhNcw==');

@$core.Deprecated('Use exportDiagnosticLogsResponseDescriptor instead')
const ExportDiagnosticLogsResponse$json = {
  '1': 'ExportDiagnosticLogsResponse',
  '2': [
    {
      '1': 'generated_at_unix_ms',
      '3': 1,
      '4': 1,
      '5': 3,
      '10': 'generatedAtUnixMs'
    },
    {'1': 'daemon_id', '3': 2, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'daemon_version', '3': 3, '4': 1, '5': 9, '10': 'daemonVersion'},
    {'1': 'daemon_epoch', '3': 4, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'goos', '3': 5, '4': 1, '5': 9, '10': 'goos'},
    {'1': 'goarch', '3': 6, '4': 1, '5': 9, '10': 'goarch'},
    {
      '1': 'files',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DiagnosticLogFile',
      '10': 'files'
    },
    {
      '1': 'diagnostics',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetDiagnosticsResponse',
      '10': 'diagnostics'
    },
    {'1': 'warnings', '3': 9, '4': 3, '5': 9, '10': 'warnings'},
    {
      '1': 'total_redaction_count',
      '3': 10,
      '4': 1,
      '5': 13,
      '10': 'totalRedactionCount'
    },
  ],
};

/// Descriptor for `ExportDiagnosticLogsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportDiagnosticLogsResponseDescriptor = $convert.base64Decode(
    'ChxFeHBvcnREaWFnbm9zdGljTG9nc1Jlc3BvbnNlEi8KFGdlbmVyYXRlZF9hdF91bml4X21zGA'
    'EgASgDUhFnZW5lcmF0ZWRBdFVuaXhNcxIbCglkYWVtb25faWQYAiABKAlSCGRhZW1vbklkEiUK'
    'DmRhZW1vbl92ZXJzaW9uGAMgASgJUg1kYWVtb25WZXJzaW9uEiEKDGRhZW1vbl9lcG9jaBgEIA'
    'EoCVILZGFlbW9uRXBvY2gSEgoEZ29vcxgFIAEoCVIEZ29vcxIWCgZnb2FyY2gYBiABKAlSBmdv'
    'YXJjaBI3CgVmaWxlcxgHIAMoCzIhLnZlcmRvci5jb3JlLnYxLkRpYWdub3N0aWNMb2dGaWxlUg'
    'VmaWxlcxJICgtkaWFnbm9zdGljcxgIIAEoCzImLnZlcmRvci5jb3JlLnYxLkdldERpYWdub3N0'
    'aWNzUmVzcG9uc2VSC2RpYWdub3N0aWNzEhoKCHdhcm5pbmdzGAkgAygJUgh3YXJuaW5ncxIyCh'
    'V0b3RhbF9yZWRhY3Rpb25fY291bnQYCiABKA1SE3RvdGFsUmVkYWN0aW9uQ291bnQ=');

@$core.Deprecated('Use hubRelayEndpointStatusDescriptor instead')
const HubRelayEndpointStatus$json = {
  '1': 'HubRelayEndpointStatus',
  '2': [
    {'1': 'hub_endpoint', '3': 1, '4': 1, '5': 9, '10': 'hubEndpoint'},
    {'1': 'configured', '3': 2, '4': 1, '5': 8, '10': 'configured'},
    {'1': 'state', '3': 3, '4': 1, '5': 9, '10': 'state'},
    {'1': 'last_reason', '3': 4, '4': 1, '5': 9, '10': 'lastReason'},
    {'1': 'token_prefix', '3': 5, '4': 1, '5': 9, '10': 'tokenPrefix'},
  ],
};

/// Descriptor for `HubRelayEndpointStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hubRelayEndpointStatusDescriptor = $convert.base64Decode(
    'ChZIdWJSZWxheUVuZHBvaW50U3RhdHVzEiEKDGh1Yl9lbmRwb2ludBgBIAEoCVILaHViRW5kcG'
    '9pbnQSHgoKY29uZmlndXJlZBgCIAEoCFIKY29uZmlndXJlZBIUCgVzdGF0ZRgDIAEoCVIFc3Rh'
    'dGUSHwoLbGFzdF9yZWFzb24YBCABKAlSCmxhc3RSZWFzb24SIQoMdG9rZW5fcHJlZml4GAUgAS'
    'gJUgt0b2tlblByZWZpeA==');

@$core.Deprecated('Use setHubRelayConfigRequestDescriptor instead')
const SetHubRelayConfigRequest$json = {
  '1': 'SetHubRelayConfigRequest',
  '2': [
    {'1': 'hub_endpoint', '3': 1, '4': 1, '5': 9, '10': 'hubEndpoint'},
    {'1': 'relay_token', '3': 2, '4': 1, '5': 9, '10': 'relayToken'},
    {'1': 'clear', '3': 3, '4': 1, '5': 8, '10': 'clear'},
    {
      '1': 'replace_hub_endpoint',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'replaceHubEndpoint'
    },
  ],
};

/// Descriptor for `SetHubRelayConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHubRelayConfigRequestDescriptor = $convert.base64Decode(
    'ChhTZXRIdWJSZWxheUNvbmZpZ1JlcXVlc3QSIQoMaHViX2VuZHBvaW50GAEgASgJUgtodWJFbm'
    'Rwb2ludBIfCgtyZWxheV90b2tlbhgCIAEoCVIKcmVsYXlUb2tlbhIUCgVjbGVhchgDIAEoCFIF'
    'Y2xlYXISMAoUcmVwbGFjZV9odWJfZW5kcG9pbnQYBCABKAlSEnJlcGxhY2VIdWJFbmRwb2ludA'
    '==');

@$core.Deprecated('Use setHubRelayConfigResponseDescriptor instead')
const SetHubRelayConfigResponse$json = {
  '1': 'SetHubRelayConfigResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetHubRelayStatusResponse',
      '10': 'status'
    },
  ],
};

/// Descriptor for `SetHubRelayConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHubRelayConfigResponseDescriptor =
    $convert.base64Decode(
        'ChlTZXRIdWJSZWxheUNvbmZpZ1Jlc3BvbnNlEkEKBnN0YXR1cxgBIAEoCzIpLnZlcmRvci5jb3'
        'JlLnYxLkdldEh1YlJlbGF5U3RhdHVzUmVzcG9uc2VSBnN0YXR1cw==');

@$core.Deprecated('Use getHubRelayStatusRequestDescriptor instead')
const GetHubRelayStatusRequest$json = {
  '1': 'GetHubRelayStatusRequest',
};

/// Descriptor for `GetHubRelayStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHubRelayStatusRequestDescriptor =
    $convert.base64Decode('ChhHZXRIdWJSZWxheVN0YXR1c1JlcXVlc3Q=');

@$core.Deprecated('Use getHubRelayStatusResponseDescriptor instead')
const GetHubRelayStatusResponse$json = {
  '1': 'GetHubRelayStatusResponse',
  '2': [
    {'1': 'configured', '3': 1, '4': 1, '5': 8, '10': 'configured'},
    {'1': 'hub_endpoint', '3': 2, '4': 1, '5': 9, '10': 'hubEndpoint'},
    {'1': 'state', '3': 3, '4': 1, '5': 9, '10': 'state'},
    {'1': 'last_reason', '3': 4, '4': 1, '5': 9, '10': 'lastReason'},
    {'1': 'token_prefix', '3': 5, '4': 1, '5': 9, '10': 'tokenPrefix'},
    {
      '1': 'hubs',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HubRelayEndpointStatus',
      '10': 'hubs'
    },
  ],
};

/// Descriptor for `GetHubRelayStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHubRelayStatusResponseDescriptor = $convert.base64Decode(
    'ChlHZXRIdWJSZWxheVN0YXR1c1Jlc3BvbnNlEh4KCmNvbmZpZ3VyZWQYASABKAhSCmNvbmZpZ3'
    'VyZWQSIQoMaHViX2VuZHBvaW50GAIgASgJUgtodWJFbmRwb2ludBIUCgVzdGF0ZRgDIAEoCVIF'
    'c3RhdGUSHwoLbGFzdF9yZWFzb24YBCABKAlSCmxhc3RSZWFzb24SIQoMdG9rZW5fcHJlZml4GA'
    'UgASgJUgt0b2tlblByZWZpeBI6CgRodWJzGAYgAygLMiYudmVyZG9yLmNvcmUudjEuSHViUmVs'
    'YXlFbmRwb2ludFN0YXR1c1IEaHVicw==');

@$core.Deprecated('Use testCapabilityModelRequestDescriptor instead')
const TestCapabilityModelRequest$json = {
  '1': 'TestCapabilityModelRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `TestCapabilityModelRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testCapabilityModelRequestDescriptor =
    $convert.base64Decode(
        'ChpUZXN0Q2FwYWJpbGl0eU1vZGVsUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
        'lkZXJJZBIZCghtb2RlbF9pZBgCIAEoCVIHbW9kZWxJZA==');

@$core.Deprecated('Use testCapabilityModelResponseDescriptor instead')
const TestCapabilityModelResponse$json = {
  '1': 'TestCapabilityModelResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'latency_ms', '3': 2, '4': 1, '5': 3, '10': 'latencyMs'},
    {'1': 'provider_id', '3': 3, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'error_code', '3': 5, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'message', '3': 6, '4': 1, '5': 9, '10': 'message'},
    {'1': 'detail', '3': 7, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `TestCapabilityModelResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testCapabilityModelResponseDescriptor = $convert.base64Decode(
    'ChtUZXN0Q2FwYWJpbGl0eU1vZGVsUmVzcG9uc2USDgoCb2sYASABKAhSAm9rEh0KCmxhdGVuY3'
    'lfbXMYAiABKANSCWxhdGVuY3lNcxIfCgtwcm92aWRlcl9pZBgDIAEoCVIKcHJvdmlkZXJJZBIZ'
    'Cghtb2RlbF9pZBgEIAEoCVIHbW9kZWxJZBIdCgplcnJvcl9jb2RlGAUgASgJUgllcnJvckNvZG'
    'USGAoHbWVzc2FnZRgGIAEoCVIHbWVzc2FnZRIWCgZkZXRhaWwYByABKAlSBmRldGFpbA==');

@$core.Deprecated('Use platformAIActivityEntryDescriptor instead')
const PlatformAIActivityEntry$json = {
  '1': 'PlatformAIActivityEntry',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'feature', '3': 2, '4': 1, '5': 9, '10': 'feature'},
    {'1': 'status', '3': 3, '4': 1, '5': 9, '10': 'status'},
    {'1': 'trigger', '3': 4, '4': 1, '5': 9, '10': 'trigger'},
    {'1': 'provider_id', '3': 5, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 6, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'latency_ms', '3': 7, '4': 1, '5': 3, '10': 'latencyMs'},
    {'1': 'input_tokens', '3': 8, '4': 1, '5': 4, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 9, '4': 1, '5': 4, '10': 'outputTokens'},
    {'1': 'error_code', '3': 10, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'message', '3': 11, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'timestamp_unix_ms',
      '3': 12,
      '4': 1,
      '5': 3,
      '10': 'timestampUnixMs'
    },
    {
      '1': 'included_features',
      '3': 13,
      '4': 3,
      '5': 9,
      '10': 'includedFeatures'
    },
  ],
};

/// Descriptor for `PlatformAIActivityEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List platformAIActivityEntryDescriptor = $convert.base64Decode(
    'ChdQbGF0Zm9ybUFJQWN0aXZpdHlFbnRyeRIOCgJpZBgBIAEoCVICaWQSGAoHZmVhdHVyZRgCIA'
    'EoCVIHZmVhdHVyZRIWCgZzdGF0dXMYAyABKAlSBnN0YXR1cxIYCgd0cmlnZ2VyGAQgASgJUgd0'
    'cmlnZ2VyEh8KC3Byb3ZpZGVyX2lkGAUgASgJUgpwcm92aWRlcklkEhkKCG1vZGVsX2lkGAYgAS'
    'gJUgdtb2RlbElkEh0KCmxhdGVuY3lfbXMYByABKANSCWxhdGVuY3lNcxIhCgxpbnB1dF90b2tl'
    'bnMYCCABKARSC2lucHV0VG9rZW5zEiMKDW91dHB1dF90b2tlbnMYCSABKARSDG91dHB1dFRva2'
    'VucxIdCgplcnJvcl9jb2RlGAogASgJUgllcnJvckNvZGUSGAoHbWVzc2FnZRgLIAEoCVIHbWVz'
    'c2FnZRIqChF0aW1lc3RhbXBfdW5peF9tcxgMIAEoA1IPdGltZXN0YW1wVW5peE1zEisKEWluY2'
    'x1ZGVkX2ZlYXR1cmVzGA0gAygJUhBpbmNsdWRlZEZlYXR1cmVz');

@$core.Deprecated('Use getPlatformAICapabilityStatusRequestDescriptor instead')
const GetPlatformAICapabilityStatusRequest$json = {
  '1': 'GetPlatformAICapabilityStatusRequest',
};

/// Descriptor for `GetPlatformAICapabilityStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPlatformAICapabilityStatusRequestDescriptor =
    $convert
        .base64Decode('CiRHZXRQbGF0Zm9ybUFJQ2FwYWJpbGl0eVN0YXR1c1JlcXVlc3Q=');

@$core.Deprecated('Use getPlatformAICapabilityStatusResponseDescriptor instead')
const GetPlatformAICapabilityStatusResponse$json = {
  '1': 'GetPlatformAICapabilityStatusResponse',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'model_ready', '3': 2, '4': 1, '5': 8, '10': 'modelReady'},
    {'1': 'provider_id', '3': 3, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'supported_features',
      '3': 5,
      '4': 3,
      '5': 9,
      '10': 'supportedFeatures'
    },
    {
      '1': 'recent_activities',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PlatformAIActivityEntry',
      '10': 'recentActivities'
    },
  ],
};

/// Descriptor for `GetPlatformAICapabilityStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPlatformAICapabilityStatusResponseDescriptor = $convert.base64Decode(
    'CiVHZXRQbGF0Zm9ybUFJQ2FwYWJpbGl0eVN0YXR1c1Jlc3BvbnNlEhgKB2VuYWJsZWQYASABKA'
    'hSB2VuYWJsZWQSHwoLbW9kZWxfcmVhZHkYAiABKAhSCm1vZGVsUmVhZHkSHwoLcHJvdmlkZXJf'
    'aWQYAyABKAlSCnByb3ZpZGVySWQSGQoIbW9kZWxfaWQYBCABKAlSB21vZGVsSWQSLQoSc3VwcG'
    '9ydGVkX2ZlYXR1cmVzGAUgAygJUhFzdXBwb3J0ZWRGZWF0dXJlcxJUChFyZWNlbnRfYWN0aXZp'
    'dGllcxgGIAMoCzInLnZlcmRvci5jb3JlLnYxLlBsYXRmb3JtQUlBY3Rpdml0eUVudHJ5UhByZW'
    'NlbnRBY3Rpdml0aWVz');

@$core.Deprecated('Use listHarnessAccountsRequestDescriptor instead')
const ListHarnessAccountsRequest$json = {
  '1': 'ListHarnessAccountsRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
  ],
};

/// Descriptor for `ListHarnessAccountsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHarnessAccountsRequestDescriptor =
    $convert.base64Decode(
        'ChpMaXN0SGFybmVzc0FjY291bnRzUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
        'lkZXJJZA==');

@$core.Deprecated('Use listHarnessAccountsResponseDescriptor instead')
const ListHarnessAccountsResponse$json = {
  '1': 'ListHarnessAccountsResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'default_account_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'defaultAccountId'
    },
    {
      '1': 'accounts',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAccountSummary',
      '10': 'accounts'
    },
  ],
};

/// Descriptor for `ListHarnessAccountsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHarnessAccountsResponseDescriptor = $convert.base64Decode(
    'ChtMaXN0SGFybmVzc0FjY291bnRzUmVzcG9uc2USHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
    'ZpZGVySWQSLAoSZGVmYXVsdF9hY2NvdW50X2lkGAIgASgJUhBkZWZhdWx0QWNjb3VudElkEkEK'
    'CGFjY291bnRzGAMgAygLMiUudmVyZG9yLmNvcmUudjEuSGFybmVzc0FjY291bnRTdW1tYXJ5Ug'
    'hhY2NvdW50cw==');

@$core.Deprecated('Use createHarnessAccountRequestDescriptor instead')
const CreateHarnessAccountRequest$json = {
  '1': 'CreateHarnessAccountRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAccountKind',
      '10': 'kind'
    },
    {'1': 'auth_mode', '3': 4, '4': 1, '5': 9, '10': 'authMode'},
    {
      '1': 'env',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CreateHarnessAccountRequest.EnvEntry',
      '10': 'env'
    },
    {
      '1': 'copy_models_template',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'copyModelsTemplate'
    },
    {'1': 'set_as_default', '3': 7, '4': 1, '5': 8, '10': 'setAsDefault'},
  ],
  '3': [CreateHarnessAccountRequest_EnvEntry$json],
};

@$core.Deprecated('Use createHarnessAccountRequestDescriptor instead')
const CreateHarnessAccountRequest_EnvEntry$json = {
  '1': 'EnvEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CreateHarnessAccountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createHarnessAccountRequestDescriptor = $convert.base64Decode(
    'ChtDcmVhdGVIYXJuZXNzQWNjb3VudFJlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
    'ZpZGVySWQSFAoFbGFiZWwYAiABKAlSBWxhYmVsEjYKBGtpbmQYAyABKA4yIi52ZXJkb3IuY29y'
    'ZS52MS5IYXJuZXNzQWNjb3VudEtpbmRSBGtpbmQSGwoJYXV0aF9tb2RlGAQgASgJUghhdXRoTW'
    '9kZRJGCgNlbnYYBSADKAsyNC52ZXJkb3IuY29yZS52MS5DcmVhdGVIYXJuZXNzQWNjb3VudFJl'
    'cXVlc3QuRW52RW50cnlSA2VudhIwChRjb3B5X21vZGVsc190ZW1wbGF0ZRgGIAEoCFISY29weU'
    '1vZGVsc1RlbXBsYXRlEiQKDnNldF9hc19kZWZhdWx0GAcgASgIUgxzZXRBc0RlZmF1bHQaNgoI'
    'RW52RW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use createHarnessAccountResponseDescriptor instead')
const CreateHarnessAccountResponse$json = {
  '1': 'CreateHarnessAccountResponse',
  '2': [
    {
      '1': 'account',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAccountSummary',
      '10': 'account'
    },
  ],
};

/// Descriptor for `CreateHarnessAccountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createHarnessAccountResponseDescriptor =
    $convert.base64Decode(
        'ChxDcmVhdGVIYXJuZXNzQWNjb3VudFJlc3BvbnNlEj8KB2FjY291bnQYASABKAsyJS52ZXJkb3'
        'IuY29yZS52MS5IYXJuZXNzQWNjb3VudFN1bW1hcnlSB2FjY291bnQ=');

@$core.Deprecated('Use updateHarnessAccountRequestDescriptor instead')
const UpdateHarnessAccountRequest$json = {
  '1': 'UpdateHarnessAccountRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'label', '3': 3, '4': 1, '5': 9, '9': 0, '10': 'label', '17': true},
    {
      '1': 'enabled',
      '3': 4,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'enabled',
      '17': true
    },
    {
      '1': 'env',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpdateHarnessAccountRequest.EnvEntry',
      '10': 'env'
    },
    {'1': 'unset_env_keys', '3': 6, '4': 3, '5': 9, '10': 'unsetEnvKeys'},
  ],
  '3': [UpdateHarnessAccountRequest_EnvEntry$json],
  '8': [
    {'1': '_label'},
    {'1': '_enabled'},
  ],
};

@$core.Deprecated('Use updateHarnessAccountRequestDescriptor instead')
const UpdateHarnessAccountRequest_EnvEntry$json = {
  '1': 'EnvEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpdateHarnessAccountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateHarnessAccountRequestDescriptor = $convert.base64Decode(
    'ChtVcGRhdGVIYXJuZXNzQWNjb3VudFJlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
    'ZpZGVySWQSHQoKYWNjb3VudF9pZBgCIAEoCVIJYWNjb3VudElkEhkKBWxhYmVsGAMgASgJSABS'
    'BWxhYmVsiAEBEh0KB2VuYWJsZWQYBCABKAhIAVIHZW5hYmxlZIgBARJGCgNlbnYYBSADKAsyNC'
    '52ZXJkb3IuY29yZS52MS5VcGRhdGVIYXJuZXNzQWNjb3VudFJlcXVlc3QuRW52RW50cnlSA2Vu'
    'dhIkCg51bnNldF9lbnZfa2V5cxgGIAMoCVIMdW5zZXRFbnZLZXlzGjYKCEVudkVudHJ5EhAKA2'
    'tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAFCCAoGX2xhYmVsQgoKCF9l'
    'bmFibGVk');

@$core.Deprecated('Use updateHarnessAccountResponseDescriptor instead')
const UpdateHarnessAccountResponse$json = {
  '1': 'UpdateHarnessAccountResponse',
  '2': [
    {
      '1': 'account',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAccountSummary',
      '10': 'account'
    },
  ],
};

/// Descriptor for `UpdateHarnessAccountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateHarnessAccountResponseDescriptor =
    $convert.base64Decode(
        'ChxVcGRhdGVIYXJuZXNzQWNjb3VudFJlc3BvbnNlEj8KB2FjY291bnQYASABKAsyJS52ZXJkb3'
        'IuY29yZS52MS5IYXJuZXNzQWNjb3VudFN1bW1hcnlSB2FjY291bnQ=');

@$core.Deprecated('Use deleteHarnessAccountRequestDescriptor instead')
const DeleteHarnessAccountRequest$json = {
  '1': 'DeleteHarnessAccountRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
    {
      '1': 'acknowledge_history_sessions',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'acknowledgeHistorySessions'
    },
  ],
};

/// Descriptor for `DeleteHarnessAccountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteHarnessAccountRequestDescriptor =
    $convert.base64Decode(
        'ChtEZWxldGVIYXJuZXNzQWNjb3VudFJlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
        'ZpZGVySWQSHQoKYWNjb3VudF9pZBgCIAEoCVIJYWNjb3VudElkEkAKHGFja25vd2xlZGdlX2hp'
        'c3Rvcnlfc2Vzc2lvbnMYAyABKAhSGmFja25vd2xlZGdlSGlzdG9yeVNlc3Npb25z');

@$core.Deprecated('Use deleteHarnessAccountResponseDescriptor instead')
const DeleteHarnessAccountResponse$json = {
  '1': 'DeleteHarnessAccountResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {
      '1': 'fallback_default_account_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'fallbackDefaultAccountId'
    },
    {
      '1': 'affected_history_session_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'affectedHistorySessionCount'
    },
  ],
};

/// Descriptor for `DeleteHarnessAccountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteHarnessAccountResponseDescriptor = $convert.base64Decode(
    'ChxEZWxldGVIYXJuZXNzQWNjb3VudFJlc3BvbnNlEhgKB2RlbGV0ZWQYASABKAhSB2RlbGV0ZW'
    'QSPQobZmFsbGJhY2tfZGVmYXVsdF9hY2NvdW50X2lkGAIgASgJUhhmYWxsYmFja0RlZmF1bHRB'
    'Y2NvdW50SWQSQwoeYWZmZWN0ZWRfaGlzdG9yeV9zZXNzaW9uX2NvdW50GAMgASgNUhthZmZlY3'
    'RlZEhpc3RvcnlTZXNzaW9uQ291bnQ=');

@$core.Deprecated('Use setDefaultHarnessAccountRequestDescriptor instead')
const SetDefaultHarnessAccountRequest$json = {
  '1': 'SetDefaultHarnessAccountRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `SetDefaultHarnessAccountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setDefaultHarnessAccountRequestDescriptor =
    $convert.base64Decode(
        'Ch9TZXREZWZhdWx0SGFybmVzc0FjY291bnRSZXF1ZXN0Eh8KC3Byb3ZpZGVyX2lkGAEgASgJUg'
        'pwcm92aWRlcklkEh0KCmFjY291bnRfaWQYAiABKAlSCWFjY291bnRJZA==');

@$core.Deprecated('Use setDefaultHarnessAccountResponseDescriptor instead')
const SetDefaultHarnessAccountResponse$json = {
  '1': 'SetDefaultHarnessAccountResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'default_account_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'defaultAccountId'
    },
  ],
};

/// Descriptor for `SetDefaultHarnessAccountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setDefaultHarnessAccountResponseDescriptor =
    $convert.base64Decode(
        'CiBTZXREZWZhdWx0SGFybmVzc0FjY291bnRSZXNwb25zZRIfCgtwcm92aWRlcl9pZBgBIAEoCV'
        'IKcHJvdmlkZXJJZBIsChJkZWZhdWx0X2FjY291bnRfaWQYAiABKAlSEGRlZmF1bHRBY2NvdW50'
        'SWQ=');

@$core.Deprecated('Use getHarnessThirdPartyModelsRequestDescriptor instead')
const GetHarnessThirdPartyModelsRequest$json = {
  '1': 'GetHarnessThirdPartyModelsRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `GetHarnessThirdPartyModelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHarnessThirdPartyModelsRequestDescriptor =
    $convert.base64Decode(
        'CiFHZXRIYXJuZXNzVGhpcmRQYXJ0eU1vZGVsc1JlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKA'
        'lSCnByb3ZpZGVySWQSHQoKYWNjb3VudF9pZBgCIAEoCVIJYWNjb3VudElk');

@$core.Deprecated('Use harnessThirdPartyProviderEntryDescriptor instead')
const HarnessThirdPartyProviderEntry$json = {
  '1': 'HarnessThirdPartyProviderEntry',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'base_url', '3': 3, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'env_key', '3': 4, '4': 1, '5': 9, '10': 'envKey'},
    {'1': 'wire_api', '3': 5, '4': 1, '5': 9, '10': 'wireApi'},
    {
      '1': 'requires_openai_auth',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'requiresOpenaiAuth'
    },
    {'1': 'has_inline_token', '3': 7, '4': 1, '5': 8, '10': 'hasInlineToken'},
    {'1': 'inline_token_hint', '3': 8, '4': 1, '5': 9, '10': 'inlineTokenHint'},
    {'1': 'inline_token', '3': 9, '4': 1, '5': 9, '10': 'inlineToken'},
    {
      '1': 'clear_inline_token',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'clearInlineToken'
    },
  ],
};

/// Descriptor for `HarnessThirdPartyProviderEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessThirdPartyProviderEntryDescriptor = $convert.base64Decode(
    'Ch5IYXJuZXNzVGhpcmRQYXJ0eVByb3ZpZGVyRW50cnkSDgoCaWQYASABKAlSAmlkEiEKDGRpc3'
    'BsYXlfbmFtZRgCIAEoCVILZGlzcGxheU5hbWUSGQoIYmFzZV91cmwYAyABKAlSB2Jhc2VVcmwS'
    'FwoHZW52X2tleRgEIAEoCVIGZW52S2V5EhkKCHdpcmVfYXBpGAUgASgJUgd3aXJlQXBpEjAKFH'
    'JlcXVpcmVzX29wZW5haV9hdXRoGAYgASgIUhJyZXF1aXJlc09wZW5haUF1dGgSKAoQaGFzX2lu'
    'bGluZV90b2tlbhgHIAEoCFIOaGFzSW5saW5lVG9rZW4SKgoRaW5saW5lX3Rva2VuX2hpbnQYCC'
    'ABKAlSD2lubGluZVRva2VuSGludBIhCgxpbmxpbmVfdG9rZW4YCSABKAlSC2lubGluZVRva2Vu'
    'EiwKEmNsZWFyX2lubGluZV90b2tlbhgKIAEoCFIQY2xlYXJJbmxpbmVUb2tlbg==');

@$core.Deprecated('Use harnessThirdPartyModelEntryDescriptor instead')
const HarnessThirdPartyModelEntry$json = {
  '1': 'HarnessThirdPartyModelEntry',
  '2': [
    {'1': 'model_id', '3': 1, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'provider_id', '3': 3, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'profile_name', '3': 4, '4': 1, '5': 9, '10': 'profileName'},
    {'1': 'is_default', '3': 5, '4': 1, '5': 8, '10': 'isDefault'},
    {'1': 'reasoning_effort', '3': 6, '4': 1, '5': 9, '10': 'reasoningEffort'},
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
    {'1': 'context_window', '3': 8, '4': 1, '5': 4, '10': 'contextWindow'},
    {'1': 'catalog_ref', '3': 9, '4': 1, '5': 9, '10': 'catalogRef'},
    {'1': 'match_source', '3': 10, '4': 1, '5': 9, '10': 'matchSource'},
    {
      '1': 'effective_context_window',
      '3': 11,
      '4': 1,
      '5': 4,
      '10': 'effectiveContextWindow'
    },
    {
      '1': 'cached_display_name',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'cachedDisplayName'
    },
  ],
};

/// Descriptor for `HarnessThirdPartyModelEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessThirdPartyModelEntryDescriptor = $convert.base64Decode(
    'ChtIYXJuZXNzVGhpcmRQYXJ0eU1vZGVsRW50cnkSGQoIbW9kZWxfaWQYASABKAlSB21vZGVsSW'
    'QSIQoMZGlzcGxheV9uYW1lGAIgASgJUgtkaXNwbGF5TmFtZRIfCgtwcm92aWRlcl9pZBgDIAEo'
    'CVIKcHJvdmlkZXJJZBIhCgxwcm9maWxlX25hbWUYBCABKAlSC3Byb2ZpbGVOYW1lEh0KCmlzX2'
    'RlZmF1bHQYBSABKAhSCWlzRGVmYXVsdBIpChByZWFzb25pbmdfZWZmb3J0GAYgASgJUg9yZWFz'
    'b25pbmdFZmZvcnQSIAoLZGVzY3JpcHRpb24YByABKAlSC2Rlc2NyaXB0aW9uEiUKDmNvbnRleH'
    'Rfd2luZG93GAggASgEUg1jb250ZXh0V2luZG93Eh8KC2NhdGFsb2dfcmVmGAkgASgJUgpjYXRh'
    'bG9nUmVmEiEKDG1hdGNoX3NvdXJjZRgKIAEoCVILbWF0Y2hTb3VyY2USOAoYZWZmZWN0aXZlX2'
    'NvbnRleHRfd2luZG93GAsgASgEUhZlZmZlY3RpdmVDb250ZXh0V2luZG93Ei4KE2NhY2hlZF9k'
    'aXNwbGF5X25hbWUYDCABKAlSEWNhY2hlZERpc3BsYXlOYW1l');

@$core.Deprecated('Use claudeModelSlotOverridesDescriptor instead')
const ClaudeModelSlotOverrides$json = {
  '1': 'ClaudeModelSlotOverrides',
  '2': [
    {'1': 'sonnet_model', '3': 1, '4': 1, '5': 9, '10': 'sonnetModel'},
    {'1': 'opus_model', '3': 2, '4': 1, '5': 9, '10': 'opusModel'},
    {'1': 'haiku_model', '3': 3, '4': 1, '5': 9, '10': 'haikuModel'},
    {'1': 'small_fast_model', '3': 4, '4': 1, '5': 9, '10': 'smallFastModel'},
    {
      '1': 'custom_model_option',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'customModelOption'
    },
    {
      '1': 'custom_model_option_name',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'customModelOptionName'
    },
  ],
};

/// Descriptor for `ClaudeModelSlotOverrides`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List claudeModelSlotOverridesDescriptor = $convert.base64Decode(
    'ChhDbGF1ZGVNb2RlbFNsb3RPdmVycmlkZXMSIQoMc29ubmV0X21vZGVsGAEgASgJUgtzb25uZX'
    'RNb2RlbBIdCgpvcHVzX21vZGVsGAIgASgJUglvcHVzTW9kZWwSHwoLaGFpa3VfbW9kZWwYAyAB'
    'KAlSCmhhaWt1TW9kZWwSKAoQc21hbGxfZmFzdF9tb2RlbBgEIAEoCVIOc21hbGxGYXN0TW9kZW'
    'wSLgoTY3VzdG9tX21vZGVsX29wdGlvbhgFIAEoCVIRY3VzdG9tTW9kZWxPcHRpb24SNwoYY3Vz'
    'dG9tX21vZGVsX29wdGlvbl9uYW1lGAYgASgJUhVjdXN0b21Nb2RlbE9wdGlvbk5hbWU=');

@$core.Deprecated('Use harnessThirdPartyModelsConfigDescriptor instead')
const HarnessThirdPartyModelsConfig$json = {
  '1': 'HarnessThirdPartyModelsConfig',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'supported', '3': 3, '4': 1, '5': 8, '10': 'supported'},
    {'1': 'config_path', '3': 4, '4': 1, '5': 9, '10': 'configPath'},
    {'1': 'config_exists', '3': 5, '4': 1, '5': 8, '10': 'configExists'},
    {
      '1': 'active_provider_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'activeProviderId'
    },
    {'1': 'default_model', '3': 7, '4': 1, '5': 9, '10': 'defaultModel'},
    {
      '1': 'providers',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyProviderEntry',
      '10': 'providers'
    },
    {
      '1': 'models',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyModelEntry',
      '10': 'models'
    },
    {
      '1': 'claude_slots',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ClaudeModelSlotOverrides',
      '10': 'claudeSlots'
    },
    {
      '1': 'auth_token_env_key',
      '3': 11,
      '4': 1,
      '5': 9,
      '10': 'authTokenEnvKey'
    },
    {'1': 'read_only', '3': 12, '4': 1, '5': 8, '10': 'readOnly'},
    {'1': 'warning', '3': 13, '4': 1, '5': 9, '10': 'warning'},
  ],
};

/// Descriptor for `HarnessThirdPartyModelsConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessThirdPartyModelsConfigDescriptor = $convert.base64Decode(
    'Ch1IYXJuZXNzVGhpcmRQYXJ0eU1vZGVsc0NvbmZpZxIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcH'
    'JvdmlkZXJJZBIdCgphY2NvdW50X2lkGAIgASgJUglhY2NvdW50SWQSHAoJc3VwcG9ydGVkGAMg'
    'ASgIUglzdXBwb3J0ZWQSHwoLY29uZmlnX3BhdGgYBCABKAlSCmNvbmZpZ1BhdGgSIwoNY29uZm'
    'lnX2V4aXN0cxgFIAEoCFIMY29uZmlnRXhpc3RzEiwKEmFjdGl2ZV9wcm92aWRlcl9pZBgGIAEo'
    'CVIQYWN0aXZlUHJvdmlkZXJJZBIjCg1kZWZhdWx0X21vZGVsGAcgASgJUgxkZWZhdWx0TW9kZW'
    'wSTAoJcHJvdmlkZXJzGAggAygLMi4udmVyZG9yLmNvcmUudjEuSGFybmVzc1RoaXJkUGFydHlQ'
    'cm92aWRlckVudHJ5Uglwcm92aWRlcnMSQwoGbW9kZWxzGAkgAygLMisudmVyZG9yLmNvcmUudj'
    'EuSGFybmVzc1RoaXJkUGFydHlNb2RlbEVudHJ5UgZtb2RlbHMSSwoMY2xhdWRlX3Nsb3RzGAog'
    'ASgLMigudmVyZG9yLmNvcmUudjEuQ2xhdWRlTW9kZWxTbG90T3ZlcnJpZGVzUgtjbGF1ZGVTbG'
    '90cxIrChJhdXRoX3Rva2VuX2Vudl9rZXkYCyABKAlSD2F1dGhUb2tlbkVudktleRIbCglyZWFk'
    'X29ubHkYDCABKAhSCHJlYWRPbmx5EhgKB3dhcm5pbmcYDSABKAlSB3dhcm5pbmc=');

@$core.Deprecated('Use getHarnessThirdPartyModelsResponseDescriptor instead')
const GetHarnessThirdPartyModelsResponse$json = {
  '1': 'GetHarnessThirdPartyModelsResponse',
  '2': [
    {
      '1': 'config',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyModelsConfig',
      '10': 'config'
    },
  ],
};

/// Descriptor for `GetHarnessThirdPartyModelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHarnessThirdPartyModelsResponseDescriptor =
    $convert.base64Decode(
        'CiJHZXRIYXJuZXNzVGhpcmRQYXJ0eU1vZGVsc1Jlc3BvbnNlEkUKBmNvbmZpZxgBIAEoCzItLn'
        'ZlcmRvci5jb3JlLnYxLkhhcm5lc3NUaGlyZFBhcnR5TW9kZWxzQ29uZmlnUgZjb25maWc=');

@$core.Deprecated('Use saveHarnessThirdPartyModelsRequestDescriptor instead')
const SaveHarnessThirdPartyModelsRequest$json = {
  '1': 'SaveHarnessThirdPartyModelsRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
    {
      '1': 'active_provider_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'activeProviderId'
    },
    {'1': 'default_model', '3': 4, '4': 1, '5': 9, '10': 'defaultModel'},
    {
      '1': 'providers',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyProviderEntry',
      '10': 'providers'
    },
    {
      '1': 'models',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyModelEntry',
      '10': 'models'
    },
    {
      '1': 'claude_slots',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ClaudeModelSlotOverrides',
      '10': 'claudeSlots'
    },
    {
      '1': 'auth_token_env_key',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'authTokenEnvKey'
    },
  ],
};

/// Descriptor for `SaveHarnessThirdPartyModelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveHarnessThirdPartyModelsRequestDescriptor = $convert.base64Decode(
    'CiJTYXZlSGFybmVzc1RoaXJkUGFydHlNb2RlbHNSZXF1ZXN0Eh8KC3Byb3ZpZGVyX2lkGAEgAS'
    'gJUgpwcm92aWRlcklkEh0KCmFjY291bnRfaWQYAiABKAlSCWFjY291bnRJZBIsChJhY3RpdmVf'
    'cHJvdmlkZXJfaWQYAyABKAlSEGFjdGl2ZVByb3ZpZGVySWQSIwoNZGVmYXVsdF9tb2RlbBgEIA'
    'EoCVIMZGVmYXVsdE1vZGVsEkwKCXByb3ZpZGVycxgFIAMoCzIuLnZlcmRvci5jb3JlLnYxLkhh'
    'cm5lc3NUaGlyZFBhcnR5UHJvdmlkZXJFbnRyeVIJcHJvdmlkZXJzEkMKBm1vZGVscxgGIAMoCz'
    'IrLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NUaGlyZFBhcnR5TW9kZWxFbnRyeVIGbW9kZWxzEksK'
    'DGNsYXVkZV9zbG90cxgHIAEoCzIoLnZlcmRvci5jb3JlLnYxLkNsYXVkZU1vZGVsU2xvdE92ZX'
    'JyaWRlc1ILY2xhdWRlU2xvdHMSKwoSYXV0aF90b2tlbl9lbnZfa2V5GAggASgJUg9hdXRoVG9r'
    'ZW5FbnZLZXk=');

@$core.Deprecated('Use saveHarnessThirdPartyModelsResponseDescriptor instead')
const SaveHarnessThirdPartyModelsResponse$json = {
  '1': 'SaveHarnessThirdPartyModelsResponse',
  '2': [
    {
      '1': 'config',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessThirdPartyModelsConfig',
      '10': 'config'
    },
  ],
};

/// Descriptor for `SaveHarnessThirdPartyModelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveHarnessThirdPartyModelsResponseDescriptor =
    $convert.base64Decode(
        'CiNTYXZlSGFybmVzc1RoaXJkUGFydHlNb2RlbHNSZXNwb25zZRJFCgZjb25maWcYASABKAsyLS'
        '52ZXJkb3IuY29yZS52MS5IYXJuZXNzVGhpcmRQYXJ0eU1vZGVsc0NvbmZpZ1IGY29uZmln');

@$core.Deprecated('Use modelCatalogCandidateDescriptor instead')
const ModelCatalogCandidate$json = {
  '1': 'ModelCatalogCandidate',
  '2': [
    {'1': 'catalog_ref', '3': 1, '4': 1, '5': 9, '10': 'catalogRef'},
    {'1': 'provider_id', '3': 2, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 3, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'context_window', '3': 5, '4': 1, '5': 4, '10': 'contextWindow'},
    {'1': 'max_tokens', '3': 6, '4': 1, '5': 4, '10': 'maxTokens'},
    {'1': 'reasoning', '3': 7, '4': 1, '5': 8, '10': 'reasoning'},
    {'1': 'attachment', '3': 8, '4': 1, '5': 8, '10': 'attachment'},
    {'1': 'input', '3': 9, '4': 3, '5': 9, '10': 'input'},
    {'1': 'canonical_id', '3': 10, '4': 1, '5': 9, '10': 'canonicalId'},
    {'1': 'match_reason', '3': 11, '4': 1, '5': 9, '10': 'matchReason'},
  ],
};

/// Descriptor for `ModelCatalogCandidate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelCatalogCandidateDescriptor = $convert.base64Decode(
    'ChVNb2RlbENhdGFsb2dDYW5kaWRhdGUSHwoLY2F0YWxvZ19yZWYYASABKAlSCmNhdGFsb2dSZW'
    'YSHwoLcHJvdmlkZXJfaWQYAiABKAlSCnByb3ZpZGVySWQSGQoIbW9kZWxfaWQYAyABKAlSB21v'
    'ZGVsSWQSIQoMZGlzcGxheV9uYW1lGAQgASgJUgtkaXNwbGF5TmFtZRIlCg5jb250ZXh0X3dpbm'
    'RvdxgFIAEoBFINY29udGV4dFdpbmRvdxIdCgptYXhfdG9rZW5zGAYgASgEUgltYXhUb2tlbnMS'
    'HAoJcmVhc29uaW5nGAcgASgIUglyZWFzb25pbmcSHgoKYXR0YWNobWVudBgIIAEoCFIKYXR0YW'
    'NobWVudBIUCgVpbnB1dBgJIAMoCVIFaW5wdXQSIQoMY2Fub25pY2FsX2lkGAogASgJUgtjYW5v'
    'bmljYWxJZBIhCgxtYXRjaF9yZWFzb24YCyABKAlSC21hdGNoUmVhc29u');

@$core.Deprecated('Use modelCatalogBindingDescriptor instead')
const ModelCatalogBinding$json = {
  '1': 'ModelCatalogBinding',
  '2': [
    {'1': 'binding_id', '3': 1, '4': 1, '5': 9, '10': 'bindingId'},
    {'1': 'scope_provider_id', '3': 2, '4': 1, '5': 9, '10': 'scopeProviderId'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'display_name', '3': 5, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'catalog_ref', '3': 6, '4': 1, '5': 9, '10': 'catalogRef'},
    {'1': 'context_window', '3': 7, '4': 1, '5': 4, '10': 'contextWindow'},
    {
      '1': 'cached_context_window',
      '3': 8,
      '4': 1,
      '5': 4,
      '10': 'cachedContextWindow'
    },
    {'1': 'cached_max_tokens', '3': 9, '4': 1, '5': 4, '10': 'cachedMaxTokens'},
    {
      '1': 'cached_display_name',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'cachedDisplayName'
    },
    {'1': 'updated_unix_ms', '3': 11, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {
      '1': 'resolved_preview',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelDefinition',
      '10': 'resolvedPreview'
    },
  ],
};

/// Descriptor for `ModelCatalogBinding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelCatalogBindingDescriptor = $convert.base64Decode(
    'ChNNb2RlbENhdGFsb2dCaW5kaW5nEh0KCmJpbmRpbmdfaWQYASABKAlSCWJpbmRpbmdJZBIqCh'
    'FzY29wZV9wcm92aWRlcl9pZBgCIAEoCVIPc2NvcGVQcm92aWRlcklkEh0KCmFjY291bnRfaWQY'
    'AyABKAlSCWFjY291bnRJZBIZCghtb2RlbF9pZBgEIAEoCVIHbW9kZWxJZBIhCgxkaXNwbGF5X2'
    '5hbWUYBSABKAlSC2Rpc3BsYXlOYW1lEh8KC2NhdGFsb2dfcmVmGAYgASgJUgpjYXRhbG9nUmVm'
    'EiUKDmNvbnRleHRfd2luZG93GAcgASgEUg1jb250ZXh0V2luZG93EjIKFWNhY2hlZF9jb250ZX'
    'h0X3dpbmRvdxgIIAEoBFITY2FjaGVkQ29udGV4dFdpbmRvdxIqChFjYWNoZWRfbWF4X3Rva2Vu'
    'cxgJIAEoBFIPY2FjaGVkTWF4VG9rZW5zEi4KE2NhY2hlZF9kaXNwbGF5X25hbWUYCiABKAlSEW'
    'NhY2hlZERpc3BsYXlOYW1lEiYKD3VwZGF0ZWRfdW5peF9tcxgLIAEoA1INdXBkYXRlZFVuaXhN'
    'cxJKChByZXNvbHZlZF9wcmV2aWV3GAwgASgLMh8udmVyZG9yLmNvcmUudjEuTW9kZWxEZWZpbm'
    'l0aW9uUg9yZXNvbHZlZFByZXZpZXc=');

@$core.Deprecated('Use unregisteredModelEntryDescriptor instead')
const UnregisteredModelEntry$json = {
  '1': 'UnregisteredModelEntry',
  '2': [
    {'1': 'model_id', '3': 1, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'scope_provider_id', '3': 2, '4': 1, '5': 9, '10': 'scopeProviderId'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'source_labels', '3': 4, '4': 3, '5': 9, '10': 'sourceLabels'},
    {
      '1': 'recommended',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogCandidate',
      '10': 'recommended'
    },
    {'1': 'last_seen_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'lastSeenUnixMs'},
  ],
};

/// Descriptor for `UnregisteredModelEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unregisteredModelEntryDescriptor = $convert.base64Decode(
    'ChZVbnJlZ2lzdGVyZWRNb2RlbEVudHJ5EhkKCG1vZGVsX2lkGAEgASgJUgdtb2RlbElkEioKEX'
    'Njb3BlX3Byb3ZpZGVyX2lkGAIgASgJUg9zY29wZVByb3ZpZGVySWQSHQoKYWNjb3VudF9pZBgD'
    'IAEoCVIJYWNjb3VudElkEiMKDXNvdXJjZV9sYWJlbHMYBCADKAlSDHNvdXJjZUxhYmVscxJHCg'
    'tyZWNvbW1lbmRlZBgFIAMoCzIlLnZlcmRvci5jb3JlLnYxLk1vZGVsQ2F0YWxvZ0NhbmRpZGF0'
    'ZVILcmVjb21tZW5kZWQSKQoRbGFzdF9zZWVuX3VuaXhfbXMYBiABKANSDmxhc3RTZWVuVW5peE'
    '1z');

@$core.Deprecated('Use listModelRegistryOverviewRequestDescriptor instead')
const ListModelRegistryOverviewRequest$json = {
  '1': 'ListModelRegistryOverviewRequest',
};

/// Descriptor for `ListModelRegistryOverviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listModelRegistryOverviewRequestDescriptor =
    $convert.base64Decode('CiBMaXN0TW9kZWxSZWdpc3RyeU92ZXJ2aWV3UmVxdWVzdA==');

@$core.Deprecated('Use listModelRegistryOverviewResponseDescriptor instead')
const ListModelRegistryOverviewResponse$json = {
  '1': 'ListModelRegistryOverviewResponse',
  '2': [
    {
      '1': 'unregistered',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UnregisteredModelEntry',
      '10': 'unregistered'
    },
    {
      '1': 'registered',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogBinding',
      '10': 'registered'
    },
    {
      '1': 'total_catalog_models',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'totalCatalogModels'
    },
    {
      '1': 'catalog_updated_unix_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'catalogUpdatedUnixMs'
    },
    {'1': 'catalog_ready', '3': 5, '4': 1, '5': 8, '10': 'catalogReady'},
  ],
};

/// Descriptor for `ListModelRegistryOverviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listModelRegistryOverviewResponseDescriptor = $convert.base64Decode(
    'CiFMaXN0TW9kZWxSZWdpc3RyeU92ZXJ2aWV3UmVzcG9uc2USSgoMdW5yZWdpc3RlcmVkGAEgAy'
    'gLMiYudmVyZG9yLmNvcmUudjEuVW5yZWdpc3RlcmVkTW9kZWxFbnRyeVIMdW5yZWdpc3RlcmVk'
    'EkMKCnJlZ2lzdGVyZWQYAiADKAsyIy52ZXJkb3IuY29yZS52MS5Nb2RlbENhdGFsb2dCaW5kaW'
    '5nUgpyZWdpc3RlcmVkEjAKFHRvdGFsX2NhdGFsb2dfbW9kZWxzGAMgASgNUhJ0b3RhbENhdGFs'
    'b2dNb2RlbHMSNQoXY2F0YWxvZ191cGRhdGVkX3VuaXhfbXMYBCABKANSFGNhdGFsb2dVcGRhdG'
    'VkVW5peE1zEiMKDWNhdGFsb2dfcmVhZHkYBSABKAhSDGNhdGFsb2dSZWFkeQ==');

@$core.Deprecated('Use searchModelCatalogRequestDescriptor instead')
const SearchModelCatalogRequest$json = {
  '1': 'SearchModelCatalogRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '10': 'query'},
    {'1': 'hint_provider_id', '3': 2, '4': 1, '5': 9, '10': 'hintProviderId'},
    {'1': 'hint_model_id', '3': 3, '4': 1, '5': 9, '10': 'hintModelId'},
    {'1': 'limit', '3': 4, '4': 1, '5': 13, '10': 'limit'},
  ],
};

/// Descriptor for `SearchModelCatalogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchModelCatalogRequestDescriptor = $convert.base64Decode(
    'ChlTZWFyY2hNb2RlbENhdGFsb2dSZXF1ZXN0EhQKBXF1ZXJ5GAEgASgJUgVxdWVyeRIoChBoaW'
    '50X3Byb3ZpZGVyX2lkGAIgASgJUg5oaW50UHJvdmlkZXJJZBIiCg1oaW50X21vZGVsX2lkGAMg'
    'ASgJUgtoaW50TW9kZWxJZBIUCgVsaW1pdBgEIAEoDVIFbGltaXQ=');

@$core.Deprecated('Use searchModelCatalogResponseDescriptor instead')
const SearchModelCatalogResponse$json = {
  '1': 'SearchModelCatalogResponse',
  '2': [
    {
      '1': 'recommended',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogCandidate',
      '10': 'recommended'
    },
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogCandidate',
      '10': 'items'
    },
    {
      '1': 'total_catalog_models',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'totalCatalogModels'
    },
    {
      '1': 'catalog_updated_unix_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'catalogUpdatedUnixMs'
    },
    {'1': 'catalog_ready', '3': 5, '4': 1, '5': 8, '10': 'catalogReady'},
  ],
};

/// Descriptor for `SearchModelCatalogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchModelCatalogResponseDescriptor = $convert.base64Decode(
    'ChpTZWFyY2hNb2RlbENhdGFsb2dSZXNwb25zZRJHCgtyZWNvbW1lbmRlZBgBIAMoCzIlLnZlcm'
    'Rvci5jb3JlLnYxLk1vZGVsQ2F0YWxvZ0NhbmRpZGF0ZVILcmVjb21tZW5kZWQSOwoFaXRlbXMY'
    'AiADKAsyJS52ZXJkb3IuY29yZS52MS5Nb2RlbENhdGFsb2dDYW5kaWRhdGVSBWl0ZW1zEjAKFH'
    'RvdGFsX2NhdGFsb2dfbW9kZWxzGAMgASgNUhJ0b3RhbENhdGFsb2dNb2RlbHMSNQoXY2F0YWxv'
    'Z191cGRhdGVkX3VuaXhfbXMYBCABKANSFGNhdGFsb2dVcGRhdGVkVW5peE1zEiMKDWNhdGFsb2'
    'dfcmVhZHkYBSABKAhSDGNhdGFsb2dSZWFkeQ==');

@$core.Deprecated('Use upsertModelCatalogBindingRequestDescriptor instead')
const UpsertModelCatalogBindingRequest$json = {
  '1': 'UpsertModelCatalogBindingRequest',
  '2': [
    {
      '1': 'binding',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogBinding',
      '10': 'binding'
    },
  ],
};

/// Descriptor for `UpsertModelCatalogBindingRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertModelCatalogBindingRequestDescriptor =
    $convert.base64Decode(
        'CiBVcHNlcnRNb2RlbENhdGFsb2dCaW5kaW5nUmVxdWVzdBI9CgdiaW5kaW5nGAEgASgLMiMudm'
        'VyZG9yLmNvcmUudjEuTW9kZWxDYXRhbG9nQmluZGluZ1IHYmluZGluZw==');

@$core.Deprecated('Use upsertModelCatalogBindingResponseDescriptor instead')
const UpsertModelCatalogBindingResponse$json = {
  '1': 'UpsertModelCatalogBindingResponse',
  '2': [
    {
      '1': 'binding',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ModelCatalogBinding',
      '10': 'binding'
    },
  ],
};

/// Descriptor for `UpsertModelCatalogBindingResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertModelCatalogBindingResponseDescriptor =
    $convert.base64Decode(
        'CiFVcHNlcnRNb2RlbENhdGFsb2dCaW5kaW5nUmVzcG9uc2USPQoHYmluZGluZxgBIAEoCzIjLn'
        'ZlcmRvci5jb3JlLnYxLk1vZGVsQ2F0YWxvZ0JpbmRpbmdSB2JpbmRpbmc=');

@$core.Deprecated('Use deleteModelCatalogBindingRequestDescriptor instead')
const DeleteModelCatalogBindingRequest$json = {
  '1': 'DeleteModelCatalogBindingRequest',
  '2': [
    {'1': 'binding_id', '3': 1, '4': 1, '5': 9, '10': 'bindingId'},
  ],
};

/// Descriptor for `DeleteModelCatalogBindingRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteModelCatalogBindingRequestDescriptor =
    $convert.base64Decode(
        'CiBEZWxldGVNb2RlbENhdGFsb2dCaW5kaW5nUmVxdWVzdBIdCgpiaW5kaW5nX2lkGAEgASgJUg'
        'liaW5kaW5nSWQ=');

@$core.Deprecated('Use deleteModelCatalogBindingResponseDescriptor instead')
const DeleteModelCatalogBindingResponse$json = {
  '1': 'DeleteModelCatalogBindingResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteModelCatalogBindingResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteModelCatalogBindingResponseDescriptor =
    $convert.base64Decode(
        'CiFEZWxldGVNb2RlbENhdGFsb2dCaW5kaW5nUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZG'
        'VsZXRlZA==');

@$core.Deprecated('Use proxyEndpointDescriptor instead')
const ProxyEndpoint$json = {
  '1': 'ProxyEndpoint',
  '2': [
    {'1': 'protocol', '3': 1, '4': 1, '5': 9, '10': 'protocol'},
    {'1': 'host', '3': 2, '4': 1, '5': 9, '10': 'host'},
    {'1': 'port', '3': 3, '4': 1, '5': 13, '10': 'port'},
  ],
};

/// Descriptor for `ProxyEndpoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List proxyEndpointDescriptor = $convert.base64Decode(
    'Cg1Qcm94eUVuZHBvaW50EhoKCHByb3RvY29sGAEgASgJUghwcm90b2NvbBISCgRob3N0GAIgAS'
    'gJUgRob3N0EhIKBHBvcnQYAyABKA1SBHBvcnQ=');

@$core.Deprecated('Use proxyBypassListDescriptor instead')
const ProxyBypassList$json = {
  '1': 'ProxyBypassList',
  '2': [
    {'1': 'entries', '3': 1, '4': 3, '5': 9, '10': 'entries'},
  ],
};

/// Descriptor for `ProxyBypassList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List proxyBypassListDescriptor = $convert.base64Decode(
    'Cg9Qcm94eUJ5cGFzc0xpc3QSGAoHZW50cmllcxgBIAMoCVIHZW50cmllcw==');

@$core.Deprecated('Use detectedSystemProxySnapshotDescriptor instead')
const DetectedSystemProxySnapshot$json = {
  '1': 'DetectedSystemProxySnapshot',
  '2': [
    {'1': 'source', '3': 1, '4': 1, '5': 9, '10': 'source'},
    {'1': 'active', '3': 2, '4': 1, '5': 8, '10': 'active'},
    {
      '1': 'http',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'http'
    },
    {
      '1': 'https',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'https'
    },
    {
      '1': 'socks5',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'socks5'
    },
    {'1': 'bypass_entries', '3': 6, '4': 3, '5': 9, '10': 'bypassEntries'},
    {'1': 'pac_detected', '3': 7, '4': 1, '5': 8, '10': 'pacDetected'},
    {'1': 'pac_url_redacted', '3': 8, '4': 1, '5': 9, '10': 'pacUrlRedacted'},
    {
      '1': 'detected_at_unix_ms',
      '3': 9,
      '4': 1,
      '5': 3,
      '10': 'detectedAtUnixMs'
    },
  ],
};

/// Descriptor for `DetectedSystemProxySnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detectedSystemProxySnapshotDescriptor = $convert.base64Decode(
    'ChtEZXRlY3RlZFN5c3RlbVByb3h5U25hcHNob3QSFgoGc291cmNlGAEgASgJUgZzb3VyY2USFg'
    'oGYWN0aXZlGAIgASgIUgZhY3RpdmUSMQoEaHR0cBgDIAEoCzIdLnZlcmRvci5jb3JlLnYxLlBy'
    'b3h5RW5kcG9pbnRSBGh0dHASMwoFaHR0cHMYBCABKAsyHS52ZXJkb3IuY29yZS52MS5Qcm94eU'
    'VuZHBvaW50UgVodHRwcxI1CgZzb2NrczUYBSABKAsyHS52ZXJkb3IuY29yZS52MS5Qcm94eUVu'
    'ZHBvaW50UgZzb2NrczUSJQoOYnlwYXNzX2VudHJpZXMYBiADKAlSDWJ5cGFzc0VudHJpZXMSIQ'
    'oMcGFjX2RldGVjdGVkGAcgASgIUgtwYWNEZXRlY3RlZBIoChBwYWNfdXJsX3JlZGFjdGVkGAgg'
    'ASgJUg5wYWNVcmxSZWRhY3RlZBItChNkZXRlY3RlZF9hdF91bml4X21zGAkgASgDUhBkZXRlY3'
    'RlZEF0VW5peE1z');

@$core.Deprecated('Use networkProxySettingsSummaryDescriptor instead')
const NetworkProxySettingsSummary$json = {
  '1': 'NetworkProxySettingsSummary',
  '2': [
    {'1': 'mode', '3': 1, '4': 1, '5': 9, '10': 'mode'},
    {'1': 'use_per_protocol', '3': 2, '4': 1, '5': 8, '10': 'usePerProtocol'},
    {
      '1': 'unified',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'unified'
    },
    {
      '1': 'http',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'http'
    },
    {
      '1': 'https',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'https'
    },
    {
      '1': 'socks5',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'socks5'
    },
    {'1': 'auth_configured', '3': 7, '4': 1, '5': 8, '10': 'authConfigured'},
    {'1': 'username', '3': 8, '4': 1, '5': 9, '10': 'username'},
    {
      '1': 'bypass_private_ranges',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'bypassPrivateRanges'
    },
    {'1': 'bypass_list', '3': 10, '4': 3, '5': 9, '10': 'bypassList'},
    {
      '1': 'apply_to_harnesses',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'applyToHarnesses'
    },
    {
      '1': 'apply_to_terminal',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'applyToTerminal'
    },
    {
      '1': 'local_bridge_active',
      '3': 13,
      '4': 1,
      '5': 8,
      '10': 'localBridgeActive'
    },
    {'1': 'generation', '3': 14, '4': 1, '5': 4, '10': 'generation'},
    {
      '1': 'detected_system',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DetectedSystemProxySnapshot',
      '10': 'detectedSystem'
    },
    {
      '1': 'updated_at_unix_ms',
      '3': 16,
      '4': 1,
      '5': 3,
      '10': 'updatedAtUnixMs'
    },
  ],
};

/// Descriptor for `NetworkProxySettingsSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List networkProxySettingsSummaryDescriptor = $convert.base64Decode(
    'ChtOZXR3b3JrUHJveHlTZXR0aW5nc1N1bW1hcnkSEgoEbW9kZRgBIAEoCVIEbW9kZRIoChB1c2'
    'VfcGVyX3Byb3RvY29sGAIgASgIUg51c2VQZXJQcm90b2NvbBI3Cgd1bmlmaWVkGAMgASgLMh0u'
    'dmVyZG9yLmNvcmUudjEuUHJveHlFbmRwb2ludFIHdW5pZmllZBIxCgRodHRwGAQgASgLMh0udm'
    'VyZG9yLmNvcmUudjEuUHJveHlFbmRwb2ludFIEaHR0cBIzCgVodHRwcxgFIAEoCzIdLnZlcmRv'
    'ci5jb3JlLnYxLlByb3h5RW5kcG9pbnRSBWh0dHBzEjUKBnNvY2tzNRgGIAEoCzIdLnZlcmRvci'
    '5jb3JlLnYxLlByb3h5RW5kcG9pbnRSBnNvY2tzNRInCg9hdXRoX2NvbmZpZ3VyZWQYByABKAhS'
    'DmF1dGhDb25maWd1cmVkEhoKCHVzZXJuYW1lGAggASgJUgh1c2VybmFtZRIyChVieXBhc3NfcH'
    'JpdmF0ZV9yYW5nZXMYCSABKAhSE2J5cGFzc1ByaXZhdGVSYW5nZXMSHwoLYnlwYXNzX2xpc3QY'
    'CiADKAlSCmJ5cGFzc0xpc3QSLAoSYXBwbHlfdG9faGFybmVzc2VzGAsgASgIUhBhcHBseVRvSG'
    'FybmVzc2VzEioKEWFwcGx5X3RvX3Rlcm1pbmFsGAwgASgIUg9hcHBseVRvVGVybWluYWwSLgoT'
    'bG9jYWxfYnJpZGdlX2FjdGl2ZRgNIAEoCFIRbG9jYWxCcmlkZ2VBY3RpdmUSHgoKZ2VuZXJhdG'
    'lvbhgOIAEoBFIKZ2VuZXJhdGlvbhJUCg9kZXRlY3RlZF9zeXN0ZW0YDyABKAsyKy52ZXJkb3Iu'
    'Y29yZS52MS5EZXRlY3RlZFN5c3RlbVByb3h5U25hcHNob3RSDmRldGVjdGVkU3lzdGVtEisKEn'
    'VwZGF0ZWRfYXRfdW5peF9tcxgQIAEoA1IPdXBkYXRlZEF0VW5peE1z');

@$core.Deprecated('Use networkProxySettingsPatchDescriptor instead')
const NetworkProxySettingsPatch$json = {
  '1': 'NetworkProxySettingsPatch',
  '2': [
    {'1': 'mode', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'mode', '17': true},
    {
      '1': 'use_per_protocol',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'usePerProtocol',
      '17': true
    },
    {
      '1': 'unified',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'unified'
    },
    {
      '1': 'http',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'http'
    },
    {
      '1': 'https',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'https'
    },
    {
      '1': 'socks5',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyEndpoint',
      '10': 'socks5'
    },
    {
      '1': 'username',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'username',
      '17': true
    },
    {
      '1': 'password',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'password',
      '17': true
    },
    {
      '1': 'clear_auth',
      '3': 9,
      '4': 1,
      '5': 8,
      '9': 4,
      '10': 'clearAuth',
      '17': true
    },
    {
      '1': 'bypass_private_ranges',
      '3': 10,
      '4': 1,
      '5': 8,
      '9': 5,
      '10': 'bypassPrivateRanges',
      '17': true
    },
    {
      '1': 'bypass_list',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProxyBypassList',
      '10': 'bypassList'
    },
    {
      '1': 'apply_to_harnesses',
      '3': 12,
      '4': 1,
      '5': 8,
      '9': 6,
      '10': 'applyToHarnesses',
      '17': true
    },
    {
      '1': 'apply_to_terminal',
      '3': 13,
      '4': 1,
      '5': 8,
      '9': 7,
      '10': 'applyToTerminal',
      '17': true
    },
  ],
  '8': [
    {'1': '_mode'},
    {'1': '_use_per_protocol'},
    {'1': '_username'},
    {'1': '_password'},
    {'1': '_clear_auth'},
    {'1': '_bypass_private_ranges'},
    {'1': '_apply_to_harnesses'},
    {'1': '_apply_to_terminal'},
  ],
};

/// Descriptor for `NetworkProxySettingsPatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List networkProxySettingsPatchDescriptor = $convert.base64Decode(
    'ChlOZXR3b3JrUHJveHlTZXR0aW5nc1BhdGNoEhcKBG1vZGUYASABKAlIAFIEbW9kZYgBARItCh'
    'B1c2VfcGVyX3Byb3RvY29sGAIgASgISAFSDnVzZVBlclByb3RvY29siAEBEjcKB3VuaWZpZWQY'
    'AyABKAsyHS52ZXJkb3IuY29yZS52MS5Qcm94eUVuZHBvaW50Ugd1bmlmaWVkEjEKBGh0dHAYBC'
    'ABKAsyHS52ZXJkb3IuY29yZS52MS5Qcm94eUVuZHBvaW50UgRodHRwEjMKBWh0dHBzGAUgASgL'
    'Mh0udmVyZG9yLmNvcmUudjEuUHJveHlFbmRwb2ludFIFaHR0cHMSNQoGc29ja3M1GAYgASgLMh'
    '0udmVyZG9yLmNvcmUudjEuUHJveHlFbmRwb2ludFIGc29ja3M1Eh8KCHVzZXJuYW1lGAcgASgJ'
    'SAJSCHVzZXJuYW1liAEBEh8KCHBhc3N3b3JkGAggASgJSANSCHBhc3N3b3JkiAEBEiIKCmNsZW'
    'FyX2F1dGgYCSABKAhIBFIJY2xlYXJBdXRoiAEBEjcKFWJ5cGFzc19wcml2YXRlX3JhbmdlcxgK'
    'IAEoCEgFUhNieXBhc3NQcml2YXRlUmFuZ2VziAEBEkAKC2J5cGFzc19saXN0GAsgASgLMh8udm'
    'VyZG9yLmNvcmUudjEuUHJveHlCeXBhc3NMaXN0UgpieXBhc3NMaXN0EjEKEmFwcGx5X3RvX2hh'
    'cm5lc3NlcxgMIAEoCEgGUhBhcHBseVRvSGFybmVzc2VziAEBEi8KEWFwcGx5X3RvX3Rlcm1pbm'
    'FsGA0gASgISAdSD2FwcGx5VG9UZXJtaW5hbIgBAUIHCgVfbW9kZUITChFfdXNlX3Blcl9wcm90'
    'b2NvbEILCglfdXNlcm5hbWVCCwoJX3Bhc3N3b3JkQg0KC19jbGVhcl9hdXRoQhgKFl9ieXBhc3'
    'NfcHJpdmF0ZV9yYW5nZXNCFQoTX2FwcGx5X3RvX2hhcm5lc3Nlc0IUChJfYXBwbHlfdG9fdGVy'
    'bWluYWw=');

@$core.Deprecated('Use detectSystemProxyRequestDescriptor instead')
const DetectSystemProxyRequest$json = {
  '1': 'DetectSystemProxyRequest',
  '2': [
    {'1': 'force_refresh', '3': 1, '4': 1, '5': 8, '10': 'forceRefresh'},
  ],
};

/// Descriptor for `DetectSystemProxyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detectSystemProxyRequestDescriptor =
    $convert.base64Decode(
        'ChhEZXRlY3RTeXN0ZW1Qcm94eVJlcXVlc3QSIwoNZm9yY2VfcmVmcmVzaBgBIAEoCFIMZm9yY2'
        'VSZWZyZXNo');

@$core.Deprecated('Use detectSystemProxyResponseDescriptor instead')
const DetectSystemProxyResponse$json = {
  '1': 'DetectSystemProxyResponse',
  '2': [
    {
      '1': 'detected',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DetectedSystemProxySnapshot',
      '10': 'detected'
    },
  ],
};

/// Descriptor for `DetectSystemProxyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detectSystemProxyResponseDescriptor =
    $convert.base64Decode(
        'ChlEZXRlY3RTeXN0ZW1Qcm94eVJlc3BvbnNlEkcKCGRldGVjdGVkGAEgASgLMisudmVyZG9yLm'
        'NvcmUudjEuRGV0ZWN0ZWRTeXN0ZW1Qcm94eVNuYXBzaG90UghkZXRlY3RlZA==');

@$core.Deprecated('Use testNetworkProxyRequestDescriptor instead')
const TestNetworkProxyRequest$json = {
  '1': 'TestNetworkProxyRequest',
  '2': [
    {'1': 'target_url', '3': 1, '4': 1, '5': 9, '10': 'targetUrl'},
    {
      '1': 'draft_override',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NetworkProxySettingsPatch',
      '10': 'draftOverride'
    },
    {'1': 'timeout_ms', '3': 3, '4': 1, '5': 13, '10': 'timeoutMs'},
  ],
};

/// Descriptor for `TestNetworkProxyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testNetworkProxyRequestDescriptor = $convert.base64Decode(
    'ChdUZXN0TmV0d29ya1Byb3h5UmVxdWVzdBIdCgp0YXJnZXRfdXJsGAEgASgJUgl0YXJnZXRVcm'
    'wSUAoOZHJhZnRfb3ZlcnJpZGUYAiABKAsyKS52ZXJkb3IuY29yZS52MS5OZXR3b3JrUHJveHlT'
    'ZXR0aW5nc1BhdGNoUg1kcmFmdE92ZXJyaWRlEh0KCnRpbWVvdXRfbXMYAyABKA1SCXRpbWVvdX'
    'RNcw==');

@$core.Deprecated('Use testNetworkProxyResponseDescriptor instead')
const TestNetworkProxyResponse$json = {
  '1': 'TestNetworkProxyResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'latency_ms', '3': 2, '4': 1, '5': 3, '10': 'latencyMs'},
    {'1': 'http_status', '3': 3, '4': 1, '5': 5, '10': 'httpStatus'},
    {'1': 'effective_mode', '3': 4, '4': 1, '5': 9, '10': 'effectiveMode'},
    {'1': 'resolved_route', '3': 5, '4': 1, '5': 9, '10': 'resolvedRoute'},
    {'1': 'error_reason', '3': 6, '4': 1, '5': 9, '10': 'errorReason'},
    {'1': 'message', '3': 7, '4': 1, '5': 9, '10': 'message'},
    {'1': 'detail', '3': 8, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `TestNetworkProxyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testNetworkProxyResponseDescriptor = $convert.base64Decode(
    'ChhUZXN0TmV0d29ya1Byb3h5UmVzcG9uc2USDgoCb2sYASABKAhSAm9rEh0KCmxhdGVuY3lfbX'
    'MYAiABKANSCWxhdGVuY3lNcxIfCgtodHRwX3N0YXR1cxgDIAEoBVIKaHR0cFN0YXR1cxIlCg5l'
    'ZmZlY3RpdmVfbW9kZRgEIAEoCVINZWZmZWN0aXZlTW9kZRIlCg5yZXNvbHZlZF9yb3V0ZRgFIA'
    'EoCVINcmVzb2x2ZWRSb3V0ZRIhCgxlcnJvcl9yZWFzb24YBiABKAlSC2Vycm9yUmVhc29uEhgK'
    'B21lc3NhZ2UYByABKAlSB21lc3NhZ2USFgoGZGV0YWlsGAggASgJUgZkZXRhaWw=');
