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
    'N0YXR1cxIhCgxjYW5vbmljYWxfaWQYESABKAlSC2Nhbm9uaWNhbElk');

@$core.Deprecated('Use modelMetadataQueryDescriptor instead')
const ModelMetadataQuery$json = {
  '1': 'ModelMetadataQuery',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `ModelMetadataQuery`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelMetadataQueryDescriptor = $convert.base64Decode(
    'ChJNb2RlbE1ldGFkYXRhUXVlcnkSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySWQSGQ'
    'oIbW9kZWxfaWQYAiABKAlSB21vZGVsSWQ=');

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
  ],
};

/// Descriptor for `ResolvedModelMetadata`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvedModelMetadataDescriptor = $convert.base64Decode(
    'ChVSZXNvbHZlZE1vZGVsTWV0YWRhdGESKgoRcXVlcnlfcHJvdmlkZXJfaWQYASABKAlSD3F1ZX'
    'J5UHJvdmlkZXJJZBIkCg5xdWVyeV9tb2RlbF9pZBgCIAEoCVIMcXVlcnlNb2RlbElkEhgKB21h'
    'dGNoZWQYAyABKAhSB21hdGNoZWQSKQoQbWF0Y2hlZF9wcm92aWRlchgEIAEoCVIPbWF0Y2hlZF'
    'Byb3ZpZGVyEjUKBW1vZGVsGAUgASgLMh8udmVyZG9yLmNvcmUudjEuTW9kZWxEZWZpbml0aW9u'
    'UgVtb2RlbA==');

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
    'dHJ5UghmZWF0dXJlcxo7Cg1GZWF0dXJlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbH'
    'VlGAIgASgIUgV2YWx1ZToCOAE=');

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
    'Byb3ZpZGVyX2lkGAggASgJUgpwcm92aWRlcklkGjoKDE9wdGlvbnNFbnRyeRIQCgNrZXkYASAB'
    'KAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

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
    'dmVfc3VwcG9ydGVkGBggASgIUhBhcmNoaXZlU3VwcG9ydGVk');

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
    'KA1IDFIXYXJjaGl2ZWRXb3JrdHJlZVR0bERheXOIAQFCEwoRX2RlZmF1bHRfcHJvdmlkZXJCEA'
    'oOX2RlZmF1bHRfbW9kZWxCGQoXX2RlZmF1bHRfdGhpbmtpbmdfbGV2ZWxCFQoTX2RpcmVjdF9s'
    'aXN0ZW5fYWRkckIRCg9fZGlyZWN0X2VuYWJsZWRCDwoNX2h1Yl9lbmRwb2ludEIOCgxfc29ja2'
    'V0X3BhdGhCEQoPX3VwZGF0ZV9jaGFubmVsQhsKGV9tYXhfcm9sbGJhY2tfY2hlY2twb2ludHNC'
    'IQofX2FsbG93X2Jyb3dzZXJfaW50ZXJuYWxfY29va2llc0IZChdfYXV0b19hcmNoaXZlX2lkbG'
    'VfZGF5c0IeChxfYXJjaGl2ZWRfd29ya3RyZWVfbWF4X2NvdW50Qh0KG19hcmNoaXZlZF93b3Jr'
    'dHJlZV90dGxfZGF5cw==');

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
  ],
};

/// Descriptor for `UpdateSettingsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSettingsResponseDescriptor =
    $convert.base64Decode(
        'ChZVcGRhdGVTZXR0aW5nc1Jlc3BvbnNlEkIKB3N1bW1hcnkYASABKAsyKC52ZXJkb3IuY29yZS'
        '52MS5HZXRDb25maWdTdW1tYXJ5UmVzcG9uc2VSB3N1bW1hcnk=');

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
    'UgxhdXRoT3B0aW9uYWwaOgoMSGVhZGVyc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbH'
    'VlGAIgASgJUgV2YWx1ZToCOAE=');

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
    'LmNvcmUudjEuTWNwVG9vbFN1bW1hcnlSBXRvb2xz');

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
