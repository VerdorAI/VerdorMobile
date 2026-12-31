// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/plugin.proto.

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

@$core.Deprecated('Use previewLinkSourceDescriptor instead')
const PreviewLinkSource$json = {
  '1': 'PreviewLinkSource',
  '2': [
    {'1': 'PREVIEW_LINK_SOURCE_UNSPECIFIED', '2': 0},
    {'1': 'PREVIEW_LINK_SOURCE_PLUGIN', '2': 1},
    {'1': 'PREVIEW_LINK_SOURCE_BUILTIN', '2': 2},
    {'1': 'PREVIEW_LINK_SOURCE_WEB_OG', '2': 3},
  ],
};

/// Descriptor for `PreviewLinkSource`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List previewLinkSourceDescriptor = $convert.base64Decode(
    'ChFQcmV2aWV3TGlua1NvdXJjZRIjCh9QUkVWSUVXX0xJTktfU09VUkNFX1VOU1BFQ0lGSUVEEA'
    'ASHgoaUFJFVklFV19MSU5LX1NPVVJDRV9QTFVHSU4QARIfChtQUkVWSUVXX0xJTktfU09VUkNF'
    'X0JVSUxUSU4QAhIeChpQUkVWSUVXX0xJTktfU09VUkNFX1dFQl9PRxAD');

@$core.Deprecated('Use linkCardTemplateDescriptor instead')
const LinkCardTemplate$json = {
  '1': 'LinkCardTemplate',
  '2': [
    {'1': 'LINK_CARD_TEMPLATE_UNSPECIFIED', '2': 0},
    {'1': 'LINK_CARD_TEMPLATE_SUMMARY', '2': 1},
    {'1': 'LINK_CARD_TEMPLATE_REFERENCE', '2': 2},
    {'1': 'LINK_CARD_TEMPLATE_MEDIA_ROW', '2': 3},
    {'1': 'LINK_CARD_TEMPLATE_MEDIA_BANNER', '2': 4},
    {'1': 'LINK_CARD_TEMPLATE_GRID', '2': 5},
    {'1': 'LINK_CARD_TEMPLATE_CUSTOM_CANVAS', '2': 6},
  ],
};

/// Descriptor for `LinkCardTemplate`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List linkCardTemplateDescriptor = $convert.base64Decode(
    'ChBMaW5rQ2FyZFRlbXBsYXRlEiIKHkxJTktfQ0FSRF9URU1QTEFURV9VTlNQRUNJRklFRBAAEh'
    '4KGkxJTktfQ0FSRF9URU1QTEFURV9TVU1NQVJZEAESIAocTElOS19DQVJEX1RFTVBMQVRFX1JF'
    'RkVSRU5DRRACEiAKHExJTktfQ0FSRF9URU1QTEFURV9NRURJQV9ST1cQAxIjCh9MSU5LX0NBUk'
    'RfVEVNUExBVEVfTUVESUFfQkFOTkVSEAQSGwoXTElOS19DQVJEX1RFTVBMQVRFX0dSSUQQBRIk'
    'CiBMSU5LX0NBUkRfVEVNUExBVEVfQ1VTVE9NX0NBTlZBUxAG');

@$core.Deprecated('Use linkCardToneDescriptor instead')
const LinkCardTone$json = {
  '1': 'LinkCardTone',
  '2': [
    {'1': 'LINK_CARD_TONE_UNSPECIFIED', '2': 0},
    {'1': 'LINK_CARD_TONE_DEFAULT', '2': 1},
    {'1': 'LINK_CARD_TONE_PRIMARY', '2': 2},
    {'1': 'LINK_CARD_TONE_MUTED', '2': 3},
    {'1': 'LINK_CARD_TONE_DESTRUCTIVE', '2': 4},
    {'1': 'LINK_CARD_TONE_AMBER', '2': 5},
  ],
};

/// Descriptor for `LinkCardTone`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List linkCardToneDescriptor = $convert.base64Decode(
    'CgxMaW5rQ2FyZFRvbmUSHgoaTElOS19DQVJEX1RPTkVfVU5TUEVDSUZJRUQQABIaChZMSU5LX0'
    'NBUkRfVE9ORV9ERUZBVUxUEAESGgoWTElOS19DQVJEX1RPTkVfUFJJTUFSWRACEhgKFExJTktf'
    'Q0FSRF9UT05FX01VVEVEEAMSHgoaTElOS19DQVJEX1RPTkVfREVTVFJVQ1RJVkUQBBIYChRMSU'
    '5LX0NBUkRfVE9ORV9BTUJFUhAF');

@$core.Deprecated('Use pluginRuntimeKindDescriptor instead')
const PluginRuntimeKind$json = {
  '1': 'PluginRuntimeKind',
  '2': [
    {'1': 'PLUGIN_RUNTIME_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_RUNTIME_KIND_GRPC', '2': 1},
    {'1': 'PLUGIN_RUNTIME_KIND_WASM', '2': 2},
    {'1': 'PLUGIN_RUNTIME_KIND_MCP', '2': 3},
    {'1': 'PLUGIN_RUNTIME_KIND_ASSETS', '2': 4},
    {'1': 'PLUGIN_RUNTIME_KIND_BUILTIN', '2': 5},
  ],
};

/// Descriptor for `PluginRuntimeKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginRuntimeKindDescriptor = $convert.base64Decode(
    'ChFQbHVnaW5SdW50aW1lS2luZBIjCh9QTFVHSU5fUlVOVElNRV9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASHAoYUExVR0lOX1JVTlRJTUVfS0lORF9HUlBDEAESHAoYUExVR0lOX1JVTlRJTUVfS0lORF9X'
    'QVNNEAISGwoXUExVR0lOX1JVTlRJTUVfS0lORF9NQ1AQAxIeChpQTFVHSU5fUlVOVElNRV9LSU'
    '5EX0FTU0VUUxAEEh8KG1BMVUdJTl9SVU5USU1FX0tJTkRfQlVJTFRJThAF');

@$core.Deprecated('Use pluginSourceKindDescriptor instead')
const PluginSourceKind$json = {
  '1': 'PluginSourceKind',
  '2': [
    {'1': 'PLUGIN_SOURCE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_SOURCE_KIND_GLOBAL', '2': 1},
    {'1': 'PLUGIN_SOURCE_KIND_WORKSPACE', '2': 2},
    {'1': 'PLUGIN_SOURCE_KIND_BUILTIN', '2': 3},
  ],
};

/// Descriptor for `PluginSourceKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginSourceKindDescriptor = $convert.base64Decode(
    'ChBQbHVnaW5Tb3VyY2VLaW5kEiIKHlBMVUdJTl9TT1VSQ0VfS0lORF9VTlNQRUNJRklFRBAAEh'
    '0KGVBMVUdJTl9TT1VSQ0VfS0lORF9HTE9CQUwQARIgChxQTFVHSU5fU09VUkNFX0tJTkRfV09S'
    'S1NQQUNFEAISHgoaUExVR0lOX1NPVVJDRV9LSU5EX0JVSUxUSU4QAw==');

@$core.Deprecated('Use pluginLifecycleStateDescriptor instead')
const PluginLifecycleState$json = {
  '1': 'PluginLifecycleState',
  '2': [
    {'1': 'PLUGIN_LIFECYCLE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_LIFECYCLE_STATE_READY', '2': 1},
    {'1': 'PLUGIN_LIFECYCLE_STATE_STOPPED', '2': 2},
    {'1': 'PLUGIN_LIFECYCLE_STATE_UNTRUSTED', '2': 3},
    {'1': 'PLUGIN_LIFECYCLE_STATE_DISABLED', '2': 4},
    {'1': 'PLUGIN_LIFECYCLE_STATE_ERROR', '2': 5},
  ],
};

/// Descriptor for `PluginLifecycleState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginLifecycleStateDescriptor = $convert.base64Decode(
    'ChRQbHVnaW5MaWZlY3ljbGVTdGF0ZRImCiJQTFVHSU5fTElGRUNZQ0xFX1NUQVRFX1VOU1BFQ0'
    'lGSUVEEAASIAocUExVR0lOX0xJRkVDWUNMRV9TVEFURV9SRUFEWRABEiIKHlBMVUdJTl9MSUZF'
    'Q1lDTEVfU1RBVEVfU1RPUFBFRBACEiQKIFBMVUdJTl9MSUZFQ1lDTEVfU1RBVEVfVU5UUlVTVE'
    'VEEAMSIwofUExVR0lOX0xJRkVDWUNMRV9TVEFURV9ESVNBQkxFRBAEEiAKHFBMVUdJTl9MSUZF'
    'Q1lDTEVfU1RBVEVfRVJST1IQBQ==');

@$core.Deprecated('Use pluginEnabledModeDescriptor instead')
const PluginEnabledMode$json = {
  '1': 'PluginEnabledMode',
  '2': [
    {'1': 'PLUGIN_ENABLED_MODE_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_ENABLED_MODE_DEFAULT', '2': 1},
    {'1': 'PLUGIN_ENABLED_MODE_EXPLICIT', '2': 2},
  ],
};

/// Descriptor for `PluginEnabledMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginEnabledModeDescriptor = $convert.base64Decode(
    'ChFQbHVnaW5FbmFibGVkTW9kZRIjCh9QTFVHSU5fRU5BQkxFRF9NT0RFX1VOU1BFQ0lGSUVEEA'
    'ASHwobUExVR0lOX0VOQUJMRURfTU9ERV9ERUZBVUxUEAESIAocUExVR0lOX0VOQUJMRURfTU9E'
    'RV9FWFBMSUNJVBAC');

@$core.Deprecated('Use pluginEnabledOverrideOpDescriptor instead')
const PluginEnabledOverrideOp$json = {
  '1': 'PluginEnabledOverrideOp',
  '2': [
    {'1': 'PLUGIN_ENABLED_OVERRIDE_OP_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_ENABLED_OVERRIDE_OP_SET_EXPLICIT', '2': 1},
    {'1': 'PLUGIN_ENABLED_OVERRIDE_OP_PRESERVE', '2': 2},
    {'1': 'PLUGIN_ENABLED_OVERRIDE_OP_FOLLOW_DEFAULT', '2': 3},
  ],
};

/// Descriptor for `PluginEnabledOverrideOp`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginEnabledOverrideOpDescriptor = $convert.base64Decode(
    'ChdQbHVnaW5FbmFibGVkT3ZlcnJpZGVPcBIqCiZQTFVHSU5fRU5BQkxFRF9PVkVSUklERV9PUF'
    '9VTlNQRUNJRklFRBAAEisKJ1BMVUdJTl9FTkFCTEVEX09WRVJSSURFX09QX1NFVF9FWFBMSUNJ'
    'VBABEicKI1BMVUdJTl9FTkFCTEVEX09WRVJSSURFX09QX1BSRVNFUlZFEAISLQopUExVR0lOX0'
    'VOQUJMRURfT1ZFUlJJREVfT1BfRk9MTE9XX0RFRkFVTFQQAw==');

@$core.Deprecated('Use externalPluginEcosystemDescriptor instead')
const ExternalPluginEcosystem$json = {
  '1': 'ExternalPluginEcosystem',
  '2': [
    {'1': 'EXTERNAL_PLUGIN_ECOSYSTEM_UNSPECIFIED', '2': 0},
    {'1': 'EXTERNAL_PLUGIN_ECOSYSTEM_CLAUDE_CODE', '2': 1},
    {'1': 'EXTERNAL_PLUGIN_ECOSYSTEM_CODEX', '2': 2},
    {'1': 'EXTERNAL_PLUGIN_ECOSYSTEM_MANIFESTLESS', '2': 3},
  ],
};

/// Descriptor for `ExternalPluginEcosystem`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List externalPluginEcosystemDescriptor = $convert.base64Decode(
    'ChdFeHRlcm5hbFBsdWdpbkVjb3N5c3RlbRIpCiVFWFRFUk5BTF9QTFVHSU5fRUNPU1lTVEVNX1'
    'VOU1BFQ0lGSUVEEAASKQolRVhURVJOQUxfUExVR0lOX0VDT1NZU1RFTV9DTEFVREVfQ09ERRAB'
    'EiMKH0VYVEVSTkFMX1BMVUdJTl9FQ09TWVNURU1fQ09ERVgQAhIqCiZFWFRFUk5BTF9QTFVHSU'
    '5fRUNPU1lTVEVNX01BTklGRVNUTEVTUxAD');

@$core.Deprecated('Use externalPluginSourceKindDescriptor instead')
const ExternalPluginSourceKind$json = {
  '1': 'ExternalPluginSourceKind',
  '2': [
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_LOCAL_PATH', '2': 1},
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_GIT_REPO', '2': 2},
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_MARKETPLACE_URL', '2': 3},
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_CLAUDE_CACHE', '2': 4},
    {'1': 'EXTERNAL_PLUGIN_SOURCE_KIND_CODEX_CACHE', '2': 5},
  ],
};

/// Descriptor for `ExternalPluginSourceKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List externalPluginSourceKindDescriptor = $convert.base64Decode(
    'ChhFeHRlcm5hbFBsdWdpblNvdXJjZUtpbmQSKwonRVhURVJOQUxfUExVR0lOX1NPVVJDRV9LSU'
    '5EX1VOU1BFQ0lGSUVEEAASKgomRVhURVJOQUxfUExVR0lOX1NPVVJDRV9LSU5EX0xPQ0FMX1BB'
    'VEgQARIoCiRFWFRFUk5BTF9QTFVHSU5fU09VUkNFX0tJTkRfR0lUX1JFUE8QAhIvCitFWFRFUk'
    '5BTF9QTFVHSU5fU09VUkNFX0tJTkRfTUFSS0VUUExBQ0VfVVJMEAMSLAooRVhURVJOQUxfUExV'
    'R0lOX1NPVVJDRV9LSU5EX0NMQVVERV9DQUNIRRAEEisKJ0VYVEVSTkFMX1BMVUdJTl9TT1VSQ0'
    'VfS0lORF9DT0RFWF9DQUNIRRAF');

@$core.Deprecated('Use importCompatibilityStatusDescriptor instead')
const ImportCompatibilityStatus$json = {
  '1': 'ImportCompatibilityStatus',
  '2': [
    {'1': 'IMPORT_COMPATIBILITY_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'IMPORT_COMPATIBILITY_STATUS_SUPPORTED', '2': 1},
    {'1': 'IMPORT_COMPATIBILITY_STATUS_DEGRADED', '2': 2},
    {'1': 'IMPORT_COMPATIBILITY_STATUS_PRESERVED', '2': 3},
    {'1': 'IMPORT_COMPATIBILITY_STATUS_SKIPPED', '2': 4},
  ],
};

/// Descriptor for `ImportCompatibilityStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List importCompatibilityStatusDescriptor = $convert.base64Decode(
    'ChlJbXBvcnRDb21wYXRpYmlsaXR5U3RhdHVzEisKJ0lNUE9SVF9DT01QQVRJQklMSVRZX1NUQV'
    'RVU19VTlNQRUNJRklFRBAAEikKJUlNUE9SVF9DT01QQVRJQklMSVRZX1NUQVRVU19TVVBQT1JU'
    'RUQQARIoCiRJTVBPUlRfQ09NUEFUSUJJTElUWV9TVEFUVVNfREVHUkFERUQQAhIpCiVJTVBPUl'
    'RfQ09NUEFUSUJJTElUWV9TVEFUVVNfUFJFU0VSVkVEEAMSJwojSU1QT1JUX0NPTVBBVElCSUxJ'
    'VFlfU1RBVFVTX1NLSVBQRUQQBA==');

@$core.Deprecated('Use pluginActionApprovalStateDescriptor instead')
const PluginActionApprovalState$json = {
  '1': 'PluginActionApprovalState',
  '2': [
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_PENDING', '2': 1},
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_APPROVED', '2': 2},
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_DENIED', '2': 3},
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_EXPIRED', '2': 4},
    {'1': 'PLUGIN_ACTION_APPROVAL_STATE_REVOKED', '2': 5},
  ],
};

/// Descriptor for `PluginActionApprovalState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginActionApprovalStateDescriptor = $convert.base64Decode(
    'ChlQbHVnaW5BY3Rpb25BcHByb3ZhbFN0YXRlEiwKKFBMVUdJTl9BQ1RJT05fQVBQUk9WQUxfU1'
    'RBVEVfVU5TUEVDSUZJRUQQABIoCiRQTFVHSU5fQUNUSU9OX0FQUFJPVkFMX1NUQVRFX1BFTkRJ'
    'TkcQARIpCiVQTFVHSU5fQUNUSU9OX0FQUFJPVkFMX1NUQVRFX0FQUFJPVkVEEAISJwojUExVR0'
    'lOX0FDVElPTl9BUFBST1ZBTF9TVEFURV9ERU5JRUQQAxIoCiRQTFVHSU5fQUNUSU9OX0FQUFJP'
    'VkFMX1NUQVRFX0VYUElSRUQQBBIoCiRQTFVHSU5fQUNUSU9OX0FQUFJPVkFMX1NUQVRFX1JFVk'
    '9LRUQQBQ==');

@$core.Deprecated('Use previewLinkRequestDescriptor instead')
const PreviewLinkRequest$json = {
  '1': 'PreviewLinkRequest',
  '2': [
    {'1': 'url', '3': 1, '4': 1, '5': 9, '10': 'url'},
    {'1': 'workspace_id', '3': 2, '4': 1, '5': 9, '10': 'workspaceId'},
    {'1': 'locale', '3': 3, '4': 1, '5': 9, '10': 'locale'},
    {
      '1': 'allow_web_preview',
      '3': 4,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'allowWebPreview',
      '17': true
    },
  ],
  '8': [
    {'1': '_allow_web_preview'},
  ],
};

/// Descriptor for `PreviewLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewLinkRequestDescriptor = $convert.base64Decode(
    'ChJQcmV2aWV3TGlua1JlcXVlc3QSEAoDdXJsGAEgASgJUgN1cmwSIQoMd29ya3NwYWNlX2lkGA'
    'IgASgJUgt3b3Jrc3BhY2VJZBIWCgZsb2NhbGUYAyABKAlSBmxvY2FsZRIvChFhbGxvd193ZWJf'
    'cHJldmlldxgEIAEoCEgAUg9hbGxvd1dlYlByZXZpZXeIAQFCFAoSX2FsbG93X3dlYl9wcmV2aW'
    'V3');

@$core.Deprecated('Use linkCardBadgeDescriptor instead')
const LinkCardBadge$json = {
  '1': 'LinkCardBadge',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {
      '1': 'tone',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.LinkCardTone',
      '10': 'tone'
    },
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
  ],
};

/// Descriptor for `LinkCardBadge`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardBadgeDescriptor = $convert.base64Decode(
    'Cg1MaW5rQ2FyZEJhZGdlEhIKBHRleHQYASABKAlSBHRleHQSMAoEdG9uZRgCIAEoDjIcLnZlcm'
    'Rvci5jb3JlLnYxLkxpbmtDYXJkVG9uZVIEdG9uZRISCgRpY29uGAMgASgJUgRpY29u');

@$core.Deprecated('Use linkCardFieldDescriptor instead')
const LinkCardField$json = {
  '1': 'LinkCardField',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
    {'1': 'mono', '3': 3, '4': 1, '5': 8, '10': 'mono'},
  ],
};

/// Descriptor for `LinkCardField`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardFieldDescriptor = $convert.base64Decode(
    'Cg1MaW5rQ2FyZEZpZWxkEhQKBWxhYmVsGAEgASgJUgVsYWJlbBIUCgV2YWx1ZRgCIAEoCVIFdm'
    'FsdWUSEgoEbW9ubxgDIAEoCFIEbW9ubw==');

@$core.Deprecated('Use linkCardAuthorDescriptor instead')
const LinkCardAuthor$json = {
  '1': 'LinkCardAuthor',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'avatar_data_url', '3': 2, '4': 1, '5': 9, '10': 'avatarDataUrl'},
  ],
};

/// Descriptor for `LinkCardAuthor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardAuthorDescriptor = $convert.base64Decode(
    'Cg5MaW5rQ2FyZEF1dGhvchISCgRuYW1lGAEgASgJUgRuYW1lEiYKD2F2YXRhcl9kYXRhX3VybB'
    'gCIAEoCVINYXZhdGFyRGF0YVVybA==');

@$core.Deprecated('Use linkCardDiffStatsDescriptor instead')
const LinkCardDiffStats$json = {
  '1': 'LinkCardDiffStats',
  '2': [
    {'1': 'additions', '3': 1, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 2, '4': 1, '5': 13, '10': 'deletions'},
  ],
};

/// Descriptor for `LinkCardDiffStats`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardDiffStatsDescriptor = $convert.base64Decode(
    'ChFMaW5rQ2FyZERpZmZTdGF0cxIcCglhZGRpdGlvbnMYASABKA1SCWFkZGl0aW9ucxIcCglkZW'
    'xldGlvbnMYAiABKA1SCWRlbGV0aW9ucw==');

@$core.Deprecated('Use linkCardCanvasSlotDescriptor instead')
const LinkCardCanvasSlot$json = {
  '1': 'LinkCardCanvasSlot',
  '2': [
    {'1': 'sdui_view_json', '3': 1, '4': 1, '5': 9, '10': 'sduiViewJson'},
    {'1': 'iframe_path', '3': 2, '4': 1, '5': 9, '10': 'iframePath'},
    {'1': 'fallback_summary', '3': 3, '4': 1, '5': 9, '10': 'fallbackSummary'},
    {'1': 'max_height_px', '3': 4, '4': 1, '5': 13, '10': 'maxHeightPx'},
  ],
};

/// Descriptor for `LinkCardCanvasSlot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardCanvasSlotDescriptor = $convert.base64Decode(
    'ChJMaW5rQ2FyZENhbnZhc1Nsb3QSJAoOc2R1aV92aWV3X2pzb24YASABKAlSDHNkdWlWaWV3Sn'
    'NvbhIfCgtpZnJhbWVfcGF0aBgCIAEoCVIKaWZyYW1lUGF0aBIpChBmYWxsYmFja19zdW1tYXJ5'
    'GAMgASgJUg9mYWxsYmFja1N1bW1hcnkSIgoNbWF4X2hlaWdodF9weBgEIAEoDVILbWF4SGVpZ2'
    'h0UHg=');

@$core.Deprecated('Use linkCardDescriptor instead')
const LinkCard$json = {
  '1': 'LinkCard',
  '2': [
    {
      '1': 'template',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.LinkCardTemplate',
      '10': 'template'
    },
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'end', '3': 3, '4': 1, '5': 9, '10': 'end'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 5, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'body', '3': 6, '4': 1, '5': 9, '10': 'body'},
    {
      '1': 'badges',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.LinkCardBadge',
      '10': 'badges'
    },
    {
      '1': 'fields',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.LinkCardField',
      '10': 'fields'
    },
    {'1': 'media_data_url', '3': 9, '4': 1, '5': 9, '10': 'mediaDataUrl'},
    {'1': 'media_width', '3': 10, '4': 1, '5': 13, '10': 'mediaWidth'},
    {'1': 'media_height', '3': 11, '4': 1, '5': 13, '10': 'mediaHeight'},
    {'1': 'footer_text', '3': 12, '4': 1, '5': 9, '10': 'footerText'},
    {
      '1': 'footer_icon_data_url',
      '3': 13,
      '4': 1,
      '5': 9,
      '10': 'footerIconDataUrl'
    },
    {'1': 'canonical_url', '3': 14, '4': 1, '5': 9, '10': 'canonicalUrl'},
    {
      '1': 'author',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LinkCardAuthor',
      '10': 'author'
    },
    {
      '1': 'diff_stats',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LinkCardDiffStats',
      '10': 'diffStats'
    },
    {
      '1': 'canvas_slot',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LinkCardCanvasSlot',
      '10': 'canvasSlot'
    },
    {'1': 'open_view_id', '3': 18, '4': 1, '5': 9, '10': 'openViewId'},
    {'1': 'open_sheet', '3': 19, '4': 1, '5': 8, '10': 'openSheet'},
  ],
};

/// Descriptor for `LinkCard`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkCardDescriptor = $convert.base64Decode(
    'CghMaW5rQ2FyZBI8Cgh0ZW1wbGF0ZRgBIAEoDjIgLnZlcmRvci5jb3JlLnYxLkxpbmtDYXJkVG'
    'VtcGxhdGVSCHRlbXBsYXRlEhQKBWxhYmVsGAIgASgJUgVsYWJlbBIQCgNlbmQYAyABKAlSA2Vu'
    'ZBIUCgV0aXRsZRgEIAEoCVIFdGl0bGUSGgoIc3VidGl0bGUYBSABKAlSCHN1YnRpdGxlEhIKBG'
    'JvZHkYBiABKAlSBGJvZHkSNQoGYmFkZ2VzGAcgAygLMh0udmVyZG9yLmNvcmUudjEuTGlua0Nh'
    'cmRCYWRnZVIGYmFkZ2VzEjUKBmZpZWxkcxgIIAMoCzIdLnZlcmRvci5jb3JlLnYxLkxpbmtDYX'
    'JkRmllbGRSBmZpZWxkcxIkCg5tZWRpYV9kYXRhX3VybBgJIAEoCVIMbWVkaWFEYXRhVXJsEh8K'
    'C21lZGlhX3dpZHRoGAogASgNUgptZWRpYVdpZHRoEiEKDG1lZGlhX2hlaWdodBgLIAEoDVILbW'
    'VkaWFIZWlnaHQSHwoLZm9vdGVyX3RleHQYDCABKAlSCmZvb3RlclRleHQSLwoUZm9vdGVyX2lj'
    'b25fZGF0YV91cmwYDSABKAlSEWZvb3Rlckljb25EYXRhVXJsEiMKDWNhbm9uaWNhbF91cmwYDi'
    'ABKAlSDGNhbm9uaWNhbFVybBI2CgZhdXRob3IYDyABKAsyHi52ZXJkb3IuY29yZS52MS5MaW5r'
    'Q2FyZEF1dGhvclIGYXV0aG9yEkAKCmRpZmZfc3RhdHMYECABKAsyIS52ZXJkb3IuY29yZS52MS'
    '5MaW5rQ2FyZERpZmZTdGF0c1IJZGlmZlN0YXRzEkMKC2NhbnZhc19zbG90GBEgASgLMiIudmVy'
    'ZG9yLmNvcmUudjEuTGlua0NhcmRDYW52YXNTbG90UgpjYW52YXNTbG90EiAKDG9wZW5fdmlld1'
    '9pZBgSIAEoCVIKb3BlblZpZXdJZBIdCgpvcGVuX3NoZWV0GBMgASgIUglvcGVuU2hlZXQ=');

@$core.Deprecated('Use previewLinkResponseDescriptor instead')
const PreviewLinkResponse$json = {
  '1': 'PreviewLinkResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {
      '1': 'source',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PreviewLinkSource',
      '10': 'source'
    },
    {'1': 'plugin_id', '3': 3, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'card',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.LinkCard',
      '10': 'card'
    },
    {'1': 'failure_reason', '3': 5, '4': 1, '5': 9, '10': 'failureReason'},
    {'1': 'error_reason', '3': 6, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PreviewLinkResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [PreviewLinkResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use previewLinkResponseDescriptor instead')
const PreviewLinkResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PreviewLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewLinkResponseDescriptor = $convert.base64Decode(
    'ChNQcmV2aWV3TGlua1Jlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxI5CgZzb3VyY2UYAiABKA4yIS'
    '52ZXJkb3IuY29yZS52MS5QcmV2aWV3TGlua1NvdXJjZVIGc291cmNlEhsKCXBsdWdpbl9pZBgD'
    'IAEoCVIIcGx1Z2luSWQSLAoEY2FyZBgEIAEoCzIYLnZlcmRvci5jb3JlLnYxLkxpbmtDYXJkUg'
    'RjYXJkEiUKDmZhaWx1cmVfcmVhc29uGAUgASgJUg1mYWlsdXJlUmVhc29uEiEKDGVycm9yX3Jl'
    'YXNvbhgGIAEoCVILZXJyb3JSZWFzb24SXQoOZXJyb3JfbWV0YWRhdGEYByADKAsyNi52ZXJkb3'
    'IuY29yZS52MS5QcmV2aWV3TGlua1Jlc3BvbnNlLkVycm9yTWV0YWRhdGFFbnRyeVINZXJyb3JN'
    'ZXRhZGF0YRpAChJFcnJvck1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdW'
    'UYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use pluginRegisteredViewDescriptor instead')
const PluginRegisteredView$json = {
  '1': 'PluginRegisteredView',
  '2': [
    {'1': 'view_id', '3': 1, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'slot', '3': 2, '4': 1, '5': 9, '10': 'slot'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'skeleton_kind', '3': 4, '4': 1, '5': 9, '10': 'skeletonKind'},
    {'1': 'stale_after_ms', '3': 5, '4': 1, '5': 13, '10': 'staleAfterMs'},
    {
      '1': 'optimistic_title_template',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'optimisticTitleTemplate'
    },
    {
      '1': 'optimistic_subtitle_template',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'optimisticSubtitleTemplate'
    },
  ],
};

/// Descriptor for `PluginRegisteredView`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginRegisteredViewDescriptor = $convert.base64Decode(
    'ChRQbHVnaW5SZWdpc3RlcmVkVmlldxIXCgd2aWV3X2lkGAEgASgJUgZ2aWV3SWQSEgoEc2xvdB'
    'gCIAEoCVIEc2xvdBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSIwoNc2tlbGV0b25fa2luZBgEIAEo'
    'CVIMc2tlbGV0b25LaW5kEiQKDnN0YWxlX2FmdGVyX21zGAUgASgNUgxzdGFsZUFmdGVyTXMSOg'
    'oZb3B0aW1pc3RpY190aXRsZV90ZW1wbGF0ZRgGIAEoCVIXb3B0aW1pc3RpY1RpdGxlVGVtcGxh'
    'dGUSQAocb3B0aW1pc3RpY19zdWJ0aXRsZV90ZW1wbGF0ZRgHIAEoCVIab3B0aW1pc3RpY1N1Yn'
    'RpdGxlVGVtcGxhdGU=');

@$core.Deprecated('Use pluginActivationClauseDescriptor instead')
const PluginActivationClause$json = {
  '1': 'PluginActivationClause',
  '2': [
    {
      '1': 'requires_workspace',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'requiresWorkspace'
    },
    {'1': 'requires_git_repo', '3': 2, '4': 1, '5': 8, '10': 'requiresGitRepo'},
    {'1': 'git_host_kinds', '3': 3, '4': 3, '5': 9, '10': 'gitHostKinds'},
    {
      '1': 'any_workspace_files',
      '3': 4,
      '4': 3,
      '5': 9,
      '10': 'anyWorkspaceFiles'
    },
    {
      '1': 'all_workspace_files',
      '3': 5,
      '4': 3,
      '5': 9,
      '10': 'allWorkspaceFiles'
    },
    {
      '1': 'required_settings',
      '3': 6,
      '4': 3,
      '5': 9,
      '10': 'requiredSettings'
    },
    {'1': 'required_secrets', '3': 7, '4': 3, '5': 9, '10': 'requiredSecrets'},
  ],
};

/// Descriptor for `PluginActivationClause`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginActivationClauseDescriptor = $convert.base64Decode(
    'ChZQbHVnaW5BY3RpdmF0aW9uQ2xhdXNlEi0KEnJlcXVpcmVzX3dvcmtzcGFjZRgBIAEoCFIRcm'
    'VxdWlyZXNXb3Jrc3BhY2USKgoRcmVxdWlyZXNfZ2l0X3JlcG8YAiABKAhSD3JlcXVpcmVzR2l0'
    'UmVwbxIkCg5naXRfaG9zdF9raW5kcxgDIAMoCVIMZ2l0SG9zdEtpbmRzEi4KE2FueV93b3Jrc3'
    'BhY2VfZmlsZXMYBCADKAlSEWFueVdvcmtzcGFjZUZpbGVzEi4KE2FsbF93b3Jrc3BhY2VfZmls'
    'ZXMYBSADKAlSEWFsbFdvcmtzcGFjZUZpbGVzEisKEXJlcXVpcmVkX3NldHRpbmdzGAYgAygJUh'
    'ByZXF1aXJlZFNldHRpbmdzEikKEHJlcXVpcmVkX3NlY3JldHMYByADKAlSD3JlcXVpcmVkU2Vj'
    'cmV0cw==');

@$core.Deprecated('Use pluginSurfaceActivationInfoDescriptor instead')
const PluginSurfaceActivationInfo$json = {
  '1': 'PluginSurfaceActivationInfo',
  '2': [
    {'1': 'contexts', '3': 1, '4': 3, '5': 9, '10': 'contexts'},
    {
      '1': 'allow_archived_session',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'allowArchivedSession',
      '17': true
    },
    {
      '1': 'requires_workspace',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'requiresWorkspace'
    },
    {'1': 'requires_git_repo', '3': 4, '4': 1, '5': 8, '10': 'requiresGitRepo'},
    {'1': 'git_host_kinds', '3': 5, '4': 3, '5': 9, '10': 'gitHostKinds'},
    {
      '1': 'any_workspace_files',
      '3': 6,
      '4': 3,
      '5': 9,
      '10': 'anyWorkspaceFiles'
    },
    {
      '1': 'all_workspace_files',
      '3': 7,
      '4': 3,
      '5': 9,
      '10': 'allWorkspaceFiles'
    },
    {
      '1': 'required_settings',
      '3': 8,
      '4': 3,
      '5': 9,
      '10': 'requiredSettings'
    },
    {'1': 'required_secrets', '3': 9, '4': 3, '5': 9, '10': 'requiredSecrets'},
    {
      '1': 'any_of',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginActivationClause',
      '10': 'anyOf'
    },
    {'1': 'dynamic_check', '3': 11, '4': 1, '5': 8, '10': 'dynamicCheck'},
    {'1': 'inactive_hint', '3': 12, '4': 1, '5': 9, '10': 'inactiveHint'},
    {'1': 'inactive_action', '3': 13, '4': 1, '5': 9, '10': 'inactiveAction'},
    {
      '1': 'requires_daemon_evaluation',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'requiresDaemonEvaluation'
    },
  ],
  '8': [
    {'1': '_allow_archived_session'},
  ],
};

/// Descriptor for `PluginSurfaceActivationInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginSurfaceActivationInfoDescriptor = $convert.base64Decode(
    'ChtQbHVnaW5TdXJmYWNlQWN0aXZhdGlvbkluZm8SGgoIY29udGV4dHMYASADKAlSCGNvbnRleH'
    'RzEjkKFmFsbG93X2FyY2hpdmVkX3Nlc3Npb24YAiABKAhIAFIUYWxsb3dBcmNoaXZlZFNlc3Np'
    'b26IAQESLQoScmVxdWlyZXNfd29ya3NwYWNlGAMgASgIUhFyZXF1aXJlc1dvcmtzcGFjZRIqCh'
    'FyZXF1aXJlc19naXRfcmVwbxgEIAEoCFIPcmVxdWlyZXNHaXRSZXBvEiQKDmdpdF9ob3N0X2tp'
    'bmRzGAUgAygJUgxnaXRIb3N0S2luZHMSLgoTYW55X3dvcmtzcGFjZV9maWxlcxgGIAMoCVIRYW'
    '55V29ya3NwYWNlRmlsZXMSLgoTYWxsX3dvcmtzcGFjZV9maWxlcxgHIAMoCVIRYWxsV29ya3Nw'
    'YWNlRmlsZXMSKwoRcmVxdWlyZWRfc2V0dGluZ3MYCCADKAlSEHJlcXVpcmVkU2V0dGluZ3MSKQ'
    'oQcmVxdWlyZWRfc2VjcmV0cxgJIAMoCVIPcmVxdWlyZWRTZWNyZXRzEj0KBmFueV9vZhgKIAMo'
    'CzImLnZlcmRvci5jb3JlLnYxLlBsdWdpbkFjdGl2YXRpb25DbGF1c2VSBWFueU9mEiMKDWR5bm'
    'FtaWNfY2hlY2sYCyABKAhSDGR5bmFtaWNDaGVjaxIjCg1pbmFjdGl2ZV9oaW50GAwgASgJUgxp'
    'bmFjdGl2ZUhpbnQSJwoPaW5hY3RpdmVfYWN0aW9uGA0gASgJUg5pbmFjdGl2ZUFjdGlvbhI8Ch'
    'pyZXF1aXJlc19kYWVtb25fZXZhbHVhdGlvbhgOIAEoCFIYcmVxdWlyZXNEYWVtb25FdmFsdWF0'
    'aW9uQhkKF19hbGxvd19hcmNoaXZlZF9zZXNzaW9u');

@$core.Deprecated('Use pluginRightSideInfoDescriptor instead')
const PluginRightSideInfo$json = {
  '1': 'PluginRightSideInfo',
  '2': [
    {'1': 'register', '3': 1, '4': 1, '5': 8, '10': 'register'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'ui_mode', '3': 4, '4': 1, '5': 9, '10': 'uiMode'},
    {'1': 'entry', '3': 5, '4': 1, '5': 9, '10': 'entry'},
    {'1': 'sheet_enabled', '3': 6, '4': 1, '5': 8, '10': 'sheetEnabled'},
    {'1': 'sheet_policy', '3': 7, '4': 1, '5': 9, '10': 'sheetPolicy'},
    {
      '1': 'default_width_ratio',
      '3': 8,
      '4': 1,
      '5': 1,
      '10': 'defaultWidthRatio'
    },
    {'1': 'mobile_fallback', '3': 9, '4': 1, '5': 9, '10': 'mobileFallback'},
    {'1': 'tui_fallback', '3': 10, '4': 1, '5': 9, '10': 'tuiFallback'},
    {'1': 'chrome_mode', '3': 11, '4': 1, '5': 9, '10': 'chromeMode'},
    {'1': 'keep_alive', '3': 12, '4': 1, '5': 8, '10': 'keepAlive'},
    {
      '1': 'registered_views',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginRegisteredView',
      '10': 'registeredViews'
    },
    {
      '1': 'activation',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginSurfaceActivationInfo',
      '10': 'activation'
    },
  ],
};

/// Descriptor for `PluginRightSideInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginRightSideInfoDescriptor = $convert.base64Decode(
    'ChNQbHVnaW5SaWdodFNpZGVJbmZvEhoKCHJlZ2lzdGVyGAEgASgIUghyZWdpc3RlchIUCgV0aX'
    'RsZRgCIAEoCVIFdGl0bGUSEgoEaWNvbhgDIAEoCVIEaWNvbhIXCgd1aV9tb2RlGAQgASgJUgZ1'
    'aU1vZGUSFAoFZW50cnkYBSABKAlSBWVudHJ5EiMKDXNoZWV0X2VuYWJsZWQYBiABKAhSDHNoZW'
    'V0RW5hYmxlZBIhCgxzaGVldF9wb2xpY3kYByABKAlSC3NoZWV0UG9saWN5Ei4KE2RlZmF1bHRf'
    'd2lkdGhfcmF0aW8YCCABKAFSEWRlZmF1bHRXaWR0aFJhdGlvEicKD21vYmlsZV9mYWxsYmFjax'
    'gJIAEoCVIObW9iaWxlRmFsbGJhY2sSIQoMdHVpX2ZhbGxiYWNrGAogASgJUgt0dWlGYWxsYmFj'
    'axIfCgtjaHJvbWVfbW9kZRgLIAEoCVIKY2hyb21lTW9kZRIdCgprZWVwX2FsaXZlGAwgASgIUg'
    'lrZWVwQWxpdmUSTwoQcmVnaXN0ZXJlZF92aWV3cxgNIAMoCzIkLnZlcmRvci5jb3JlLnYxLlBs'
    'dWdpblJlZ2lzdGVyZWRWaWV3Ug9yZWdpc3RlcmVkVmlld3MSSwoKYWN0aXZhdGlvbhgOIAEoCz'
    'IrLnZlcmRvci5jb3JlLnYxLlBsdWdpblN1cmZhY2VBY3RpdmF0aW9uSW5mb1IKYWN0aXZhdGlv'
    'bg==');

@$core.Deprecated('Use pluginToolInfoDescriptor instead')
const PluginToolInfo$json = {
  '1': 'PluginToolInfo',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'qualified_name', '3': 2, '4': 1, '5': 9, '10': 'qualifiedName'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'requires_approval',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'requiresApproval'
    },
    {'1': 'input_schema_json', '3': 5, '4': 1, '5': 9, '10': 'inputSchemaJson'},
  ],
};

/// Descriptor for `PluginToolInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolInfoDescriptor = $convert.base64Decode(
    'Cg5QbHVnaW5Ub29sSW5mbxISCgRuYW1lGAEgASgJUgRuYW1lEiUKDnF1YWxpZmllZF9uYW1lGA'
    'IgASgJUg1xdWFsaWZpZWROYW1lEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhIr'
    'ChFyZXF1aXJlc19hcHByb3ZhbBgEIAEoCFIQcmVxdWlyZXNBcHByb3ZhbBIqChFpbnB1dF9zY2'
    'hlbWFfanNvbhgFIAEoCVIPaW5wdXRTY2hlbWFKc29u');

@$core.Deprecated('Use pluginLinkRuleInfoDescriptor instead')
const PluginLinkRuleInfo$json = {
  '1': 'PluginLinkRuleInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'patterns', '3': 2, '4': 3, '5': 9, '10': 'patterns'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {
      '1': 'open_view_id_template',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'openViewIdTemplate'
    },
    {'1': 'open_sheet', '3': 5, '4': 1, '5': 8, '10': 'openSheet'},
  ],
};

/// Descriptor for `PluginLinkRuleInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginLinkRuleInfoDescriptor = $convert.base64Decode(
    'ChJQbHVnaW5MaW5rUnVsZUluZm8SDgoCaWQYASABKAlSAmlkEhoKCHBhdHRlcm5zGAIgAygJUg'
    'hwYXR0ZXJucxISCgRpY29uGAMgASgJUgRpY29uEjEKFW9wZW5fdmlld19pZF90ZW1wbGF0ZRgE'
    'IAEoCVISb3BlblZpZXdJZFRlbXBsYXRlEh0KCm9wZW5fc2hlZXQYBSABKAhSCW9wZW5TaGVldA'
    '==');

@$core.Deprecated('Use pluginBundleComponentDescriptor instead')
const PluginBundleComponent$json = {
  '1': 'PluginBundleComponent',
  '2': [
    {'1': 'kind', '3': 1, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'rel_path', '3': 4, '4': 1, '5': 9, '10': 'relPath'},
    {'1': 'support_mode', '3': 5, '4': 1, '5': 9, '10': 'supportMode'},
  ],
};

/// Descriptor for `PluginBundleComponent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginBundleComponentDescriptor = $convert.base64Decode(
    'ChVQbHVnaW5CdW5kbGVDb21wb25lbnQSEgoEa2luZBgBIAEoCVIEa2luZBISCgRuYW1lGAIgAS'
    'gJUgRuYW1lEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhIZCghyZWxfcGF0aBgE'
    'IAEoCVIHcmVsUGF0aBIhCgxzdXBwb3J0X21vZGUYBSABKAlSC3N1cHBvcnRNb2Rl');

@$core.Deprecated('Use pluginInfoDescriptor instead')
const PluginInfo$json = {
  '1': 'PluginInfo',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'source',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginSourceKind',
      '10': 'source'
    },
    {'1': 'workspace_root', '3': 6, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'runtime_kind',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginRuntimeKind',
      '10': 'runtimeKind'
    },
    {
      '1': 'state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginLifecycleState',
      '10': 'state'
    },
    {'1': 'trusted', '3': 9, '4': 1, '5': 8, '10': 'trusted'},
    {'1': 'enabled', '3': 10, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'manifest_hash', '3': 11, '4': 1, '5': 9, '10': 'manifestHash'},
    {'1': 'last_error', '3': 12, '4': 1, '5': 9, '10': 'lastError'},
    {
      '1': 'abilities_provides',
      '3': 13,
      '4': 3,
      '5': 9,
      '10': 'abilitiesProvides'
    },
    {'1': 'abilities_uses', '3': 14, '4': 3, '5': 9, '10': 'abilitiesUses'},
    {'1': 'permissions', '3': 15, '4': 3, '5': 9, '10': 'permissions'},
    {
      '1': 'granted_permissions',
      '3': 16,
      '4': 3,
      '5': 9,
      '10': 'grantedPermissions'
    },
    {
      '1': 'right_side',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginRightSideInfo',
      '10': 'rightSide'
    },
    {
      '1': 'tools',
      '3': 18,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolInfo',
      '10': 'tools'
    },
    {
      '1': 'links',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginLinkRuleInfo',
      '10': 'links'
    },
    {'1': 'icon_asset_path', '3': 20, '4': 1, '5': 9, '10': 'iconAssetPath'},
    {
      '1': 'origin',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ImportedPluginOrigin',
      '10': 'origin'
    },
    {
      '1': 'market_origin',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketPluginOrigin',
      '10': 'marketOrigin'
    },
    {'1': 'grant_revision', '3': 23, '4': 1, '5': 4, '10': 'grantRevision'},
    {
      '1': 'pending_sensitive_permissions',
      '3': 24,
      '4': 3,
      '5': 9,
      '10': 'pendingSensitivePermissions'
    },
    {
      '1': 'requires_permission_review',
      '3': 25,
      '4': 1,
      '5': 8,
      '10': 'requiresPermissionReview'
    },
    {
      '1': 'slash_commands',
      '3': 26,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginSlashCommandDescriptor',
      '10': 'slashCommands'
    },
    {'1': 'supports_mention', '3': 27, '4': 1, '5': 8, '10': 'supportsMention'},
    {
      '1': 'supports_commit_message',
      '3': 28,
      '4': 1,
      '5': 8,
      '10': 'supportsCommitMessage'
    },
    {
      '1': 'bundle_components',
      '3': 29,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBundleComponent',
      '10': 'bundleComponents'
    },
    {'1': 'readme_rel_path', '3': 30, '4': 1, '5': 9, '10': 'readmeRelPath'},
    {
      '1': 'supports_board_tracking',
      '3': 31,
      '4': 1,
      '5': 8,
      '10': 'supportsBoardTracking'
    },
    {'1': 'origin_ecosystem', '3': 32, '4': 1, '5': 9, '10': 'originEcosystem'},
    {
      '1': 'readonly_external',
      '3': 33,
      '4': 1,
      '5': 8,
      '10': 'readonlyExternal'
    },
    {'1': 'origin_key', '3': 34, '4': 1, '5': 9, '10': 'originKey'},
    {
      '1': 'discovery_approval_state',
      '3': 35,
      '4': 1,
      '5': 9,
      '10': 'discoveryApprovalState'
    },
    {
      '1': 'shadowed_ecosystems',
      '3': 36,
      '4': 3,
      '5': 9,
      '10': 'shadowedEcosystems'
    },
    {'1': 'source_sha256', '3': 37, '4': 1, '5': 9, '10': 'sourceSha256'},
    {'1': 'has_native_hooks', '3': 38, '4': 1, '5': 8, '10': 'hasNativeHooks'},
    {'1': 'release_stage', '3': 39, '4': 1, '5': 9, '10': 'releaseStage'},
    {'1': 'default_enabled', '3': 40, '4': 1, '5': 8, '10': 'defaultEnabled'},
    {
      '1': 'enabled_mode',
      '3': 41,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginEnabledMode',
      '10': 'enabledMode'
    },
    {
      '1': 'windows',
      '3': 42,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowBlueprintInfo',
      '10': 'windows'
    },
  ],
};

/// Descriptor for `PluginInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginInfoDescriptor = $convert.base64Decode(
    'CgpQbHVnaW5JbmZvEhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSIQoMZGlzcGxheV9uYW'
    '1lGAIgASgJUgtkaXNwbGF5TmFtZRIYCgd2ZXJzaW9uGAMgASgJUgd2ZXJzaW9uEiAKC2Rlc2Ny'
    'aXB0aW9uGAQgASgJUgtkZXNjcmlwdGlvbhI4CgZzb3VyY2UYBSABKA4yIC52ZXJkb3IuY29yZS'
    '52MS5QbHVnaW5Tb3VyY2VLaW5kUgZzb3VyY2USJQoOd29ya3NwYWNlX3Jvb3QYBiABKAlSDXdv'
    'cmtzcGFjZVJvb3QSRAoMcnVudGltZV9raW5kGAcgASgOMiEudmVyZG9yLmNvcmUudjEuUGx1Z2'
    'luUnVudGltZUtpbmRSC3J1bnRpbWVLaW5kEjoKBXN0YXRlGAggASgOMiQudmVyZG9yLmNvcmUu'
    'djEuUGx1Z2luTGlmZWN5Y2xlU3RhdGVSBXN0YXRlEhgKB3RydXN0ZWQYCSABKAhSB3RydXN0ZW'
    'QSGAoHZW5hYmxlZBgKIAEoCFIHZW5hYmxlZBIjCg1tYW5pZmVzdF9oYXNoGAsgASgJUgxtYW5p'
    'ZmVzdEhhc2gSHQoKbGFzdF9lcnJvchgMIAEoCVIJbGFzdEVycm9yEi0KEmFiaWxpdGllc19wcm'
    '92aWRlcxgNIAMoCVIRYWJpbGl0aWVzUHJvdmlkZXMSJQoOYWJpbGl0aWVzX3VzZXMYDiADKAlS'
    'DWFiaWxpdGllc1VzZXMSIAoLcGVybWlzc2lvbnMYDyADKAlSC3Blcm1pc3Npb25zEi8KE2dyYW'
    '50ZWRfcGVybWlzc2lvbnMYECADKAlSEmdyYW50ZWRQZXJtaXNzaW9ucxJCCgpyaWdodF9zaWRl'
    'GBEgASgLMiMudmVyZG9yLmNvcmUudjEuUGx1Z2luUmlnaHRTaWRlSW5mb1IJcmlnaHRTaWRlEj'
    'QKBXRvb2xzGBIgAygLMh4udmVyZG9yLmNvcmUudjEuUGx1Z2luVG9vbEluZm9SBXRvb2xzEjgK'
    'BWxpbmtzGBMgAygLMiIudmVyZG9yLmNvcmUudjEuUGx1Z2luTGlua1J1bGVJbmZvUgVsaW5rcx'
    'ImCg9pY29uX2Fzc2V0X3BhdGgYFCABKAlSDWljb25Bc3NldFBhdGgSPAoGb3JpZ2luGBUgASgL'
    'MiQudmVyZG9yLmNvcmUudjEuSW1wb3J0ZWRQbHVnaW5PcmlnaW5SBm9yaWdpbhJHCg1tYXJrZX'
    'Rfb3JpZ2luGBYgASgLMiIudmVyZG9yLmNvcmUudjEuTWFya2V0UGx1Z2luT3JpZ2luUgxtYXJr'
    'ZXRPcmlnaW4SJQoOZ3JhbnRfcmV2aXNpb24YFyABKARSDWdyYW50UmV2aXNpb24SQgodcGVuZG'
    'luZ19zZW5zaXRpdmVfcGVybWlzc2lvbnMYGCADKAlSG3BlbmRpbmdTZW5zaXRpdmVQZXJtaXNz'
    'aW9ucxI8ChpyZXF1aXJlc19wZXJtaXNzaW9uX3JldmlldxgZIAEoCFIYcmVxdWlyZXNQZXJtaX'
    'NzaW9uUmV2aWV3ElMKDnNsYXNoX2NvbW1hbmRzGBogAygLMiwudmVyZG9yLmNvcmUudjEuUGx1'
    'Z2luU2xhc2hDb21tYW5kRGVzY3JpcHRvclINc2xhc2hDb21tYW5kcxIpChBzdXBwb3J0c19tZW'
    '50aW9uGBsgASgIUg9zdXBwb3J0c01lbnRpb24SNgoXc3VwcG9ydHNfY29tbWl0X21lc3NhZ2UY'
    'HCABKAhSFXN1cHBvcnRzQ29tbWl0TWVzc2FnZRJSChFidW5kbGVfY29tcG9uZW50cxgdIAMoCz'
    'IlLnZlcmRvci5jb3JlLnYxLlBsdWdpbkJ1bmRsZUNvbXBvbmVudFIQYnVuZGxlQ29tcG9uZW50'
    'cxImCg9yZWFkbWVfcmVsX3BhdGgYHiABKAlSDXJlYWRtZVJlbFBhdGgSNgoXc3VwcG9ydHNfYm'
    '9hcmRfdHJhY2tpbmcYHyABKAhSFXN1cHBvcnRzQm9hcmRUcmFja2luZxIpChBvcmlnaW5fZWNv'
    'c3lzdGVtGCAgASgJUg9vcmlnaW5FY29zeXN0ZW0SKwoRcmVhZG9ubHlfZXh0ZXJuYWwYISABKA'
    'hSEHJlYWRvbmx5RXh0ZXJuYWwSHQoKb3JpZ2luX2tleRgiIAEoCVIJb3JpZ2luS2V5EjgKGGRp'
    'c2NvdmVyeV9hcHByb3ZhbF9zdGF0ZRgjIAEoCVIWZGlzY292ZXJ5QXBwcm92YWxTdGF0ZRIvCh'
    'NzaGFkb3dlZF9lY29zeXN0ZW1zGCQgAygJUhJzaGFkb3dlZEVjb3N5c3RlbXMSIwoNc291cmNl'
    'X3NoYTI1NhglIAEoCVIMc291cmNlU2hhMjU2EigKEGhhc19uYXRpdmVfaG9va3MYJiABKAhSDm'
    'hhc05hdGl2ZUhvb2tzEiMKDXJlbGVhc2Vfc3RhZ2UYJyABKAlSDHJlbGVhc2VTdGFnZRInCg9k'
    'ZWZhdWx0X2VuYWJsZWQYKCABKAhSDmRlZmF1bHRFbmFibGVkEkQKDGVuYWJsZWRfbW9kZRgpIA'
    'EoDjIhLnZlcmRvci5jb3JlLnYxLlBsdWdpbkVuYWJsZWRNb2RlUgtlbmFibGVkTW9kZRJDCgd3'
    'aW5kb3dzGCogAygLMikudmVyZG9yLmNvcmUudjEuUGx1Z2luV2luZG93Qmx1ZXByaW50SW5mb1'
    'IHd2luZG93cw==');

@$core.Deprecated('Use listPluginsRequestDescriptor instead')
const ListPluginsRequest$json = {
  '1': 'ListPluginsRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'include_disabled', '3': 2, '4': 1, '5': 8, '10': 'includeDisabled'},
  ],
};

/// Descriptor for `ListPluginsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginsRequestDescriptor = $convert.base64Decode(
    'ChJMaXN0UGx1Z2luc1JlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcmtzcGFjZV'
    'Jvb3QSKQoQaW5jbHVkZV9kaXNhYmxlZBgCIAEoCFIPaW5jbHVkZURpc2FibGVk');

@$core.Deprecated('Use listPluginsResponseDescriptor instead')
const ListPluginsResponse$json = {
  '1': 'ListPluginsResponse',
  '2': [
    {
      '1': 'plugins',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginInfo',
      '10': 'plugins'
    },
    {'1': 'plugins_enabled', '3': 2, '4': 1, '5': 8, '10': 'pluginsEnabled'},
  ],
};

/// Descriptor for `ListPluginsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginsResponseDescriptor = $convert.base64Decode(
    'ChNMaXN0UGx1Z2luc1Jlc3BvbnNlEjQKB3BsdWdpbnMYASADKAsyGi52ZXJkb3IuY29yZS52MS'
    '5QbHVnaW5JbmZvUgdwbHVnaW5zEicKD3BsdWdpbnNfZW5hYmxlZBgCIAEoCFIOcGx1Z2luc0Vu'
    'YWJsZWQ=');

@$core.Deprecated('Use setPluginTrustRequestDescriptor instead')
const SetPluginTrustRequest$json = {
  '1': 'SetPluginTrustRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'manifest_hash', '3': 3, '4': 1, '5': 9, '10': 'manifestHash'},
    {'1': 'trusted', '3': 4, '4': 1, '5': 8, '10': 'trusted'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {
      '1': 'granted_permissions',
      '3': 6,
      '4': 3,
      '5': 9,
      '10': 'grantedPermissions'
    },
    {
      '1': 'enabled_override_op',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginEnabledOverrideOp',
      '10': 'enabledOverrideOp'
    },
  ],
};

/// Descriptor for `SetPluginTrustRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPluginTrustRequestDescriptor = $convert.base64Decode(
    'ChVTZXRQbHVnaW5UcnVzdFJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZBIlCg'
    '53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIjCg1tYW5pZmVzdF9oYXNoGAMg'
    'ASgJUgxtYW5pZmVzdEhhc2gSGAoHdHJ1c3RlZBgEIAEoCFIHdHJ1c3RlZBIYCgdlbmFibGVkGA'
    'UgASgIUgdlbmFibGVkEi8KE2dyYW50ZWRfcGVybWlzc2lvbnMYBiADKAlSEmdyYW50ZWRQZXJt'
    'aXNzaW9ucxJXChNlbmFibGVkX292ZXJyaWRlX29wGAcgASgOMicudmVyZG9yLmNvcmUudjEuUG'
    'x1Z2luRW5hYmxlZE92ZXJyaWRlT3BSEWVuYWJsZWRPdmVycmlkZU9w');

@$core.Deprecated('Use setPluginTrustResponseDescriptor instead')
const SetPluginTrustResponse$json = {
  '1': 'SetPluginTrustResponse',
  '2': [
    {
      '1': 'plugin',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginInfo',
      '10': 'plugin'
    },
  ],
};

/// Descriptor for `SetPluginTrustResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPluginTrustResponseDescriptor =
    $convert.base64Decode(
        'ChZTZXRQbHVnaW5UcnVzdFJlc3BvbnNlEjIKBnBsdWdpbhgBIAEoCzIaLnZlcmRvci5jb3JlLn'
        'YxLlBsdWdpbkluZm9SBnBsdWdpbg==');

@$core.Deprecated('Use readPluginAssetRequestDescriptor instead')
const ReadPluginAssetRequest$json = {
  '1': 'ReadPluginAssetRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'asset_path', '3': 3, '4': 1, '5': 9, '10': 'assetPath'},
    {'1': 'if_none_match', '3': 4, '4': 1, '5': 9, '10': 'ifNoneMatch'},
  ],
};

/// Descriptor for `ReadPluginAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginAssetRequestDescriptor = $convert.base64Decode(
    'ChZSZWFkUGx1Z2luQXNzZXRSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSJQ'
    'oOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKYXNzZXRfcGF0aBgDIAEo'
    'CVIJYXNzZXRQYXRoEiIKDWlmX25vbmVfbWF0Y2gYBCABKAlSC2lmTm9uZU1hdGNo');

@$core.Deprecated('Use readPluginAssetResponseDescriptor instead')
const ReadPluginAssetResponse$json = {
  '1': 'ReadPluginAssetResponse',
  '2': [
    {'1': 'not_modified', '3': 1, '4': 1, '5': 8, '10': 'notModified'},
    {'1': 'content_type', '3': 2, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'etag', '3': 3, '4': 1, '5': 9, '10': 'etag'},
    {'1': 'content', '3': 4, '4': 1, '5': 12, '10': 'content'},
  ],
};

/// Descriptor for `ReadPluginAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginAssetResponseDescriptor = $convert.base64Decode(
    'ChdSZWFkUGx1Z2luQXNzZXRSZXNwb25zZRIhCgxub3RfbW9kaWZpZWQYASABKAhSC25vdE1vZG'
    'lmaWVkEiEKDGNvbnRlbnRfdHlwZRgCIAEoCVILY29udGVudFR5cGUSEgoEZXRhZxgDIAEoCVIE'
    'ZXRhZxIYCgdjb250ZW50GAQgASgMUgdjb250ZW50');

@$core.Deprecated('Use readPluginBundleFileRequestDescriptor instead')
const ReadPluginBundleFileRequest$json = {
  '1': 'ReadPluginBundleFileRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'rel_path', '3': 3, '4': 1, '5': 9, '10': 'relPath'},
  ],
};

/// Descriptor for `ReadPluginBundleFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginBundleFileRequestDescriptor =
    $convert.base64Decode(
        'ChtSZWFkUGx1Z2luQnVuZGxlRmlsZVJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW'
        '5JZBIlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIZCghyZWxfcGF0aBgD'
        'IAEoCVIHcmVsUGF0aA==');

@$core.Deprecated('Use readPluginBundleFileResponseDescriptor instead')
const ReadPluginBundleFileResponse$json = {
  '1': 'ReadPluginBundleFileResponse',
  '2': [
    {'1': 'rel_path', '3': 1, '4': 1, '5': 9, '10': 'relPath'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {'1': 'truncated', '3': 3, '4': 1, '5': 8, '10': 'truncated'},
  ],
};

/// Descriptor for `ReadPluginBundleFileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginBundleFileResponseDescriptor =
    $convert.base64Decode(
        'ChxSZWFkUGx1Z2luQnVuZGxlRmlsZVJlc3BvbnNlEhkKCHJlbF9wYXRoGAEgASgJUgdyZWxQYX'
        'RoEhgKB2NvbnRlbnQYAiABKAlSB2NvbnRlbnQSHAoJdHJ1bmNhdGVkGAMgASgIUgl0cnVuY2F0'
        'ZWQ=');

@$core.Deprecated('Use pluginViewNodeDescriptor instead')
const PluginViewNode$json = {
  '1': 'PluginViewNode',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'label', '3': 3, '4': 1, '5': 9, '10': 'label'},
    {'1': 'text', '3': 4, '4': 1, '5': 9, '10': 'text'},
    {'1': 'tone', '3': 5, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'surface', '3': 6, '4': 1, '5': 9, '10': 'surface'},
    {'1': 'state_key', '3': 7, '4': 1, '5': 9, '10': 'stateKey'},
    {'1': 'visible_when', '3': 8, '4': 1, '5': 9, '10': 'visibleWhen'},
    {'1': 'disabled_when', '3': 9, '4': 1, '5': 9, '10': 'disabledWhen'},
    {'1': 'action_id', '3': 10, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'action_kind', '3': 11, '4': 1, '5': 9, '10': 'actionKind'},
    {
      '1': 'action_payload_json',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'actionPayloadJson'
    },
    {'1': 'props_json', '3': 13, '4': 1, '5': 9, '10': 'propsJson'},
    {
      '1': 'children',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewNode',
      '10': 'children'
    },
    {'1': 'client_only', '3': 15, '4': 1, '5': 8, '10': 'clientOnly'},
    {'1': 'link_target_id', '3': 16, '4': 1, '5': 9, '10': 'linkTargetId'},
    {
      '1': 'optimistic_sheet_json',
      '3': 17,
      '4': 1,
      '5': 9,
      '10': 'optimisticSheetJson'
    },
    {'1': 'data_key', '3': 18, '4': 1, '5': 9, '10': 'dataKey'},
  ],
};

/// Descriptor for `PluginViewNode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginViewNodeDescriptor = $convert.base64Decode(
    'Cg5QbHVnaW5WaWV3Tm9kZRIOCgJpZBgBIAEoCVICaWQSEgoEa2luZBgCIAEoCVIEa2luZBIUCg'
    'VsYWJlbBgDIAEoCVIFbGFiZWwSEgoEdGV4dBgEIAEoCVIEdGV4dBISCgR0b25lGAUgASgJUgR0'
    'b25lEhgKB3N1cmZhY2UYBiABKAlSB3N1cmZhY2USGwoJc3RhdGVfa2V5GAcgASgJUghzdGF0ZU'
    'tleRIhCgx2aXNpYmxlX3doZW4YCCABKAlSC3Zpc2libGVXaGVuEiMKDWRpc2FibGVkX3doZW4Y'
    'CSABKAlSDGRpc2FibGVkV2hlbhIbCglhY3Rpb25faWQYCiABKAlSCGFjdGlvbklkEh8KC2FjdG'
    'lvbl9raW5kGAsgASgJUgphY3Rpb25LaW5kEi4KE2FjdGlvbl9wYXlsb2FkX2pzb24YDCABKAlS'
    'EWFjdGlvblBheWxvYWRKc29uEh0KCnByb3BzX2pzb24YDSABKAlSCXByb3BzSnNvbhI6CghjaG'
    'lsZHJlbhgOIAMoCzIeLnZlcmRvci5jb3JlLnYxLlBsdWdpblZpZXdOb2RlUghjaGlsZHJlbhIf'
    'CgtjbGllbnRfb25seRgPIAEoCFIKY2xpZW50T25seRIkCg5saW5rX3RhcmdldF9pZBgQIAEoCV'
    'IMbGlua1RhcmdldElkEjIKFW9wdGltaXN0aWNfc2hlZXRfanNvbhgRIAEoCVITb3B0aW1pc3Rp'
    'Y1NoZWV0SnNvbhIZCghkYXRhX2tleRgSIAEoCVIHZGF0YUtleQ==');

@$core.Deprecated('Use pluginViewDocumentDescriptor instead')
const PluginViewDocument$json = {
  '1': 'PluginViewDocument',
  '2': [
    {'1': 'view_id', '3': 1, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'layout_hash', '3': 2, '4': 1, '5': 9, '10': 'layoutHash'},
    {'1': 'data_rev', '3': 3, '4': 1, '5': 4, '10': 'dataRev'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 5, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'state_json', '3': 6, '4': 1, '5': 9, '10': 'stateJson'},
    {
      '1': 'root',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewNode',
      '10': 'root'
    },
    {
      '1': 'footer_actions',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewNode',
      '10': 'footerActions'
    },
    {'1': 'chrome_mode', '3': 9, '4': 1, '5': 9, '10': 'chromeMode'},
    {'1': 'stale_after_ms', '3': 10, '4': 1, '5': 13, '10': 'staleAfterMs'},
    {
      '1': 'revalidating_hint',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'revalidatingHint'
    },
    {
      '1': 'window_summary',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowSummary',
      '10': 'windowSummary'
    },
  ],
};

/// Descriptor for `PluginViewDocument`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginViewDocumentDescriptor = $convert.base64Decode(
    'ChJQbHVnaW5WaWV3RG9jdW1lbnQSFwoHdmlld19pZBgBIAEoCVIGdmlld0lkEh8KC2xheW91dF'
    '9oYXNoGAIgASgJUgpsYXlvdXRIYXNoEhkKCGRhdGFfcmV2GAMgASgEUgdkYXRhUmV2EhQKBXRp'
    'dGxlGAQgASgJUgV0aXRsZRIaCghzdWJ0aXRsZRgFIAEoCVIIc3VidGl0bGUSHQoKc3RhdGVfan'
    'NvbhgGIAEoCVIJc3RhdGVKc29uEjIKBHJvb3QYByABKAsyHi52ZXJkb3IuY29yZS52MS5QbHVn'
    'aW5WaWV3Tm9kZVIEcm9vdBJFCg5mb290ZXJfYWN0aW9ucxgIIAMoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlBsdWdpblZpZXdOb2RlUg1mb290ZXJBY3Rpb25zEh8KC2Nocm9tZV9tb2RlGAkgASgJUgpj'
    'aHJvbWVNb2RlEiQKDnN0YWxlX2FmdGVyX21zGAogASgNUgxzdGFsZUFmdGVyTXMSKwoRcmV2YW'
    'xpZGF0aW5nX2hpbnQYCyABKAhSEHJldmFsaWRhdGluZ0hpbnQSSgoOd2luZG93X3N1bW1hcnkY'
    'DCABKAsyIy52ZXJkb3IuY29yZS52MS5QbHVnaW5XaW5kb3dTdW1tYXJ5Ug13aW5kb3dTdW1tYX'
    'J5');

@$core.Deprecated('Use pluginViewPatchDescriptor instead')
const PluginViewPatch$json = {
  '1': 'PluginViewPatch',
  '2': [
    {'1': 'data_rev', '3': 1, '4': 1, '5': 4, '10': 'dataRev'},
    {'1': 'target_node_id', '3': 2, '4': 1, '5': 9, '10': 'targetNodeId'},
    {'1': 'op', '3': 3, '4': 1, '5': 9, '10': 'op'},
    {'1': 'path', '3': 4, '4': 1, '5': 9, '10': 'path'},
    {'1': 'payload_json', '3': 5, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'next_cursor', '3': 6, '4': 1, '5': 9, '10': 'nextCursor'},
    {
      '1': 'replacement_node',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewNode',
      '10': 'replacementNode'
    },
  ],
};

/// Descriptor for `PluginViewPatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginViewPatchDescriptor = $convert.base64Decode(
    'Cg9QbHVnaW5WaWV3UGF0Y2gSGQoIZGF0YV9yZXYYASABKARSB2RhdGFSZXYSJAoOdGFyZ2V0X2'
    '5vZGVfaWQYAiABKAlSDHRhcmdldE5vZGVJZBIOCgJvcBgDIAEoCVICb3ASEgoEcGF0aBgEIAEo'
    'CVIEcGF0aBIhCgxwYXlsb2FkX2pzb24YBSABKAlSC3BheWxvYWRKc29uEh8KC25leHRfY3Vyc2'
    '9yGAYgASgJUgpuZXh0Q3Vyc29yEkkKEHJlcGxhY2VtZW50X25vZGUYByABKAsyHi52ZXJkb3Iu'
    'Y29yZS52MS5QbHVnaW5WaWV3Tm9kZVIPcmVwbGFjZW1lbnROb2Rl');

@$core.Deprecated('Use getPluginViewRequestDescriptor instead')
const GetPluginViewRequest$json = {
  '1': 'GetPluginViewRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'view_id', '3': 4, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'known_layout_hash', '3': 5, '4': 1, '5': 9, '10': 'knownLayoutHash'},
    {'1': 'known_data_rev', '3': 6, '4': 1, '5': 4, '10': 'knownDataRev'},
    {'1': 'slot', '3': 7, '4': 1, '5': 9, '10': 'slot'},
    {'1': 'cursor', '3': 8, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'page_size', '3': 9, '4': 1, '5': 13, '10': 'pageSize'},
    {'1': 'repo_ids', '3': 10, '4': 3, '5': 9, '10': 'repoIds'},
  ],
};

/// Descriptor for `GetPluginViewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPluginViewRequestDescriptor = $convert.base64Decode(
    'ChRHZXRQbHVnaW5WaWV3UmVxdWVzdBIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEiUKDn'
    'dvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290Eh0KCnNlc3Npb25faWQYAyABKAlS'
    'CXNlc3Npb25JZBIXCgd2aWV3X2lkGAQgASgJUgZ2aWV3SWQSKgoRa25vd25fbGF5b3V0X2hhc2'
    'gYBSABKAlSD2tub3duTGF5b3V0SGFzaBIkCg5rbm93bl9kYXRhX3JldhgGIAEoBFIMa25vd25E'
    'YXRhUmV2EhIKBHNsb3QYByABKAlSBHNsb3QSFgoGY3Vyc29yGAggASgJUgZjdXJzb3ISGwoJcG'
    'FnZV9zaXplGAkgASgNUghwYWdlU2l6ZRIZCghyZXBvX2lkcxgKIAMoCVIHcmVwb0lkcw==');

@$core.Deprecated('Use getPluginViewResponseDescriptor instead')
const GetPluginViewResponse$json = {
  '1': 'GetPluginViewResponse',
  '2': [
    {'1': 'not_modified', '3': 1, '4': 1, '5': 8, '10': 'notModified'},
    {'1': 'layout_unchanged', '3': 2, '4': 1, '5': 8, '10': 'layoutUnchanged'},
    {
      '1': 'document',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewDocument',
      '10': 'document'
    },
    {
      '1': 'patches',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewPatch',
      '10': 'patches'
    },
  ],
};

/// Descriptor for `GetPluginViewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPluginViewResponseDescriptor = $convert.base64Decode(
    'ChVHZXRQbHVnaW5WaWV3UmVzcG9uc2USIQoMbm90X21vZGlmaWVkGAEgASgIUgtub3RNb2RpZm'
    'llZBIpChBsYXlvdXRfdW5jaGFuZ2VkGAIgASgIUg9sYXlvdXRVbmNoYW5nZWQSPgoIZG9jdW1l'
    'bnQYAyABKAsyIi52ZXJkb3IuY29yZS52MS5QbHVnaW5WaWV3RG9jdW1lbnRSCGRvY3VtZW50Ej'
    'kKB3BhdGNoZXMYBCADKAsyHy52ZXJkb3IuY29yZS52MS5QbHVnaW5WaWV3UGF0Y2hSB3BhdGNo'
    'ZXM=');

@$core.Deprecated('Use invokePluginActionRequestDescriptor instead')
const InvokePluginActionRequest$json = {
  '1': 'InvokePluginActionRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'view_id', '3': 4, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'action_id', '3': 5, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'payload_json', '3': 6, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'state_json', '3': 7, '4': 1, '5': 9, '10': 'stateJson'},
    {'1': 'cursor', '3': 8, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'page_size', '3': 9, '4': 1, '5': 13, '10': 'pageSize'},
    {'1': 'repo_ids', '3': 10, '4': 3, '5': 9, '10': 'repoIds'},
  ],
};

/// Descriptor for `InvokePluginActionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invokePluginActionRequestDescriptor = $convert.base64Decode(
    'ChlJbnZva2VQbHVnaW5BY3Rpb25SZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSW'
    'QSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKc2Vzc2lvbl9pZBgD'
    'IAEoCVIJc2Vzc2lvbklkEhcKB3ZpZXdfaWQYBCABKAlSBnZpZXdJZBIbCglhY3Rpb25faWQYBS'
    'ABKAlSCGFjdGlvbklkEiEKDHBheWxvYWRfanNvbhgGIAEoCVILcGF5bG9hZEpzb24SHQoKc3Rh'
    'dGVfanNvbhgHIAEoCVIJc3RhdGVKc29uEhYKBmN1cnNvchgIIAEoCVIGY3Vyc29yEhsKCXBhZ2'
    'Vfc2l6ZRgJIAEoDVIIcGFnZVNpemUSGQoIcmVwb19pZHMYCiADKAlSB3JlcG9JZHM=');

@$core.Deprecated('Use pluginUiNavigateTargetDescriptor instead')
const PluginUiNavigateTarget$json = {
  '1': 'PluginUiNavigateTarget',
  '2': [
    {'1': 'module', '3': 1, '4': 1, '5': 9, '10': 'module'},
    {'1': 'mount_id', '3': 2, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'relative_path', '3': 3, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'line', '3': 4, '4': 1, '5': 13, '10': 'line'},
    {'1': 'staged', '3': 5, '4': 1, '5': 8, '10': 'staged'},
  ],
};

/// Descriptor for `PluginUiNavigateTarget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginUiNavigateTargetDescriptor = $convert.base64Decode(
    'ChZQbHVnaW5VaU5hdmlnYXRlVGFyZ2V0EhYKBm1vZHVsZRgBIAEoCVIGbW9kdWxlEhkKCG1vdW'
    '50X2lkGAIgASgJUgdtb3VudElkEiMKDXJlbGF0aXZlX3BhdGgYAyABKAlSDHJlbGF0aXZlUGF0'
    'aBISCgRsaW5lGAQgASgNUgRsaW5lEhYKBnN0YWdlZBgFIAEoCFIGc3RhZ2Vk');

@$core.Deprecated('Use invokePluginActionResponseDescriptor instead')
const InvokePluginActionResponse$json = {
  '1': 'InvokePluginActionResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'result_json', '3': 2, '4': 1, '5': 9, '10': 'resultJson'},
    {'1': 'error_message', '3': 3, '4': 1, '5': 9, '10': 'errorMessage'},
    {
      '1': 'patches',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewPatch',
      '10': 'patches'
    },
    {
      '1': 'updated_document',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewDocument',
      '10': 'updatedDocument'
    },
    {'1': 'compose_quote', '3': 6, '4': 1, '5': 9, '10': 'composeQuote'},
    {'1': 'open_sheet', '3': 7, '4': 1, '5': 8, '10': 'openSheet'},
    {'1': 'close_sheet', '3': 8, '4': 1, '5': 8, '10': 'closeSheet'},
    {'1': 'focus_item_id', '3': 9, '4': 1, '5': 9, '10': 'focusItemId'},
    {'1': 'error_reason', '3': 10, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.InvokePluginActionResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
    {
      '1': 'navigate_target',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginUiNavigateTarget',
      '10': 'navigateTarget'
    },
  ],
  '3': [InvokePluginActionResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use invokePluginActionResponseDescriptor instead')
const InvokePluginActionResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `InvokePluginActionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invokePluginActionResponseDescriptor = $convert.base64Decode(
    'ChpJbnZva2VQbHVnaW5BY3Rpb25SZXNwb25zZRIOCgJvaxgBIAEoCFICb2sSHwoLcmVzdWx0X2'
    'pzb24YAiABKAlSCnJlc3VsdEpzb24SIwoNZXJyb3JfbWVzc2FnZRgDIAEoCVIMZXJyb3JNZXNz'
    'YWdlEjkKB3BhdGNoZXMYBCADKAsyHy52ZXJkb3IuY29yZS52MS5QbHVnaW5WaWV3UGF0Y2hSB3'
    'BhdGNoZXMSTQoQdXBkYXRlZF9kb2N1bWVudBgFIAEoCzIiLnZlcmRvci5jb3JlLnYxLlBsdWdp'
    'blZpZXdEb2N1bWVudFIPdXBkYXRlZERvY3VtZW50EiMKDWNvbXBvc2VfcXVvdGUYBiABKAlSDG'
    'NvbXBvc2VRdW90ZRIdCgpvcGVuX3NoZWV0GAcgASgIUglvcGVuU2hlZXQSHwoLY2xvc2Vfc2hl'
    'ZXQYCCABKAhSCmNsb3NlU2hlZXQSIgoNZm9jdXNfaXRlbV9pZBgJIAEoCVILZm9jdXNJdGVtSW'
    'QSIQoMZXJyb3JfcmVhc29uGAogASgJUgtlcnJvclJlYXNvbhJkCg5lcnJvcl9tZXRhZGF0YRgL'
    'IAMoCzI9LnZlcmRvci5jb3JlLnYxLkludm9rZVBsdWdpbkFjdGlvblJlc3BvbnNlLkVycm9yTW'
    'V0YWRhdGFFbnRyeVINZXJyb3JNZXRhZGF0YRJPCg9uYXZpZ2F0ZV90YXJnZXQYDCABKAsyJi52'
    'ZXJkb3IuY29yZS52MS5QbHVnaW5VaU5hdmlnYXRlVGFyZ2V0Ug5uYXZpZ2F0ZVRhcmdldBpACh'
    'JFcnJvck1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZh'
    'bHVlOgI4AQ==');

@$core.Deprecated('Use queryPluginDataRequestDescriptor instead')
const QueryPluginDataRequest$json = {
  '1': 'QueryPluginDataRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'data_key', '3': 4, '4': 1, '5': 9, '10': 'dataKey'},
    {'1': 'params_json', '3': 5, '4': 1, '5': 9, '10': 'paramsJson'},
    {'1': 'known_etag', '3': 6, '4': 1, '5': 9, '10': 'knownEtag'},
    {'1': 'locale', '3': 7, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'repo_ids', '3': 8, '4': 3, '5': 9, '10': 'repoIds'},
  ],
};

/// Descriptor for `QueryPluginDataRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryPluginDataRequestDescriptor = $convert.base64Decode(
    'ChZRdWVyeVBsdWdpbkRhdGFSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSJQ'
    'oOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKc2Vzc2lvbl9pZBgDIAEo'
    'CVIJc2Vzc2lvbklkEhkKCGRhdGFfa2V5GAQgASgJUgdkYXRhS2V5Eh8KC3BhcmFtc19qc29uGA'
    'UgASgJUgpwYXJhbXNKc29uEh0KCmtub3duX2V0YWcYBiABKAlSCWtub3duRXRhZxIWCgZsb2Nh'
    'bGUYByABKAlSBmxvY2FsZRIZCghyZXBvX2lkcxgIIAMoCVIHcmVwb0lkcw==');

@$core.Deprecated('Use queryPluginDataResponseDescriptor instead')
const QueryPluginDataResponse$json = {
  '1': 'QueryPluginDataResponse',
  '2': [
    {'1': 'not_modified', '3': 1, '4': 1, '5': 8, '10': 'notModified'},
    {'1': 'etag', '3': 2, '4': 1, '5': 9, '10': 'etag'},
    {'1': 'payload_json', '3': 3, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'stale_after_ms', '3': 4, '4': 1, '5': 13, '10': 'staleAfterMs'},
    {'1': 'error_reason', '3': 5, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.QueryPluginDataResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [QueryPluginDataResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use queryPluginDataResponseDescriptor instead')
const QueryPluginDataResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `QueryPluginDataResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryPluginDataResponseDescriptor = $convert.base64Decode(
    'ChdRdWVyeVBsdWdpbkRhdGFSZXNwb25zZRIhCgxub3RfbW9kaWZpZWQYASABKAhSC25vdE1vZG'
    'lmaWVkEhIKBGV0YWcYAiABKAlSBGV0YWcSIQoMcGF5bG9hZF9qc29uGAMgASgJUgtwYXlsb2Fk'
    'SnNvbhIkCg5zdGFsZV9hZnRlcl9tcxgEIAEoDVIMc3RhbGVBZnRlck1zEiEKDGVycm9yX3JlYX'
    'NvbhgFIAEoCVILZXJyb3JSZWFzb24SYQoOZXJyb3JfbWV0YWRhdGEYBiADKAsyOi52ZXJkb3Iu'
    'Y29yZS52MS5RdWVyeVBsdWdpbkRhdGFSZXNwb25zZS5FcnJvck1ldGFkYXRhRW50cnlSDWVycm'
    '9yTWV0YWRhdGEaQAoSRXJyb3JNZXRhZGF0YUVudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZh'
    'bHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use renderPluginTuiRequestDescriptor instead')
const RenderPluginTuiRequest$json = {
  '1': 'RenderPluginTuiRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'view_id', '3': 3, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'cols', '3': 4, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 5, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'key_event', '3': 6, '4': 1, '5': 9, '10': 'keyEvent'},
    {'1': 'state_json', '3': 7, '4': 1, '5': 9, '10': 'stateJson'},
    {'1': 'last_frame_rev', '3': 8, '4': 1, '5': 4, '10': 'lastFrameRev'},
  ],
};

/// Descriptor for `RenderPluginTuiRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List renderPluginTuiRequestDescriptor = $convert.base64Decode(
    'ChZSZW5kZXJQbHVnaW5UdWlSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSJQ'
    'oOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSFwoHdmlld19pZBgDIAEoCVIG'
    'dmlld0lkEhIKBGNvbHMYBCABKA1SBGNvbHMSEgoEcm93cxgFIAEoDVIEcm93cxIbCglrZXlfZX'
    'ZlbnQYBiABKAlSCGtleUV2ZW50Eh0KCnN0YXRlX2pzb24YByABKAlSCXN0YXRlSnNvbhIkCg5s'
    'YXN0X2ZyYW1lX3JldhgIIAEoBFIMbGFzdEZyYW1lUmV2');

@$core.Deprecated('Use pluginTuiDirtyRowDescriptor instead')
const PluginTuiDirtyRow$json = {
  '1': 'PluginTuiDirtyRow',
  '2': [
    {'1': 'row', '3': 1, '4': 1, '5': 13, '10': 'row'},
    {'1': 'ansi_line', '3': 2, '4': 1, '5': 9, '10': 'ansiLine'},
  ],
};

/// Descriptor for `PluginTuiDirtyRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginTuiDirtyRowDescriptor = $convert.base64Decode(
    'ChFQbHVnaW5UdWlEaXJ0eVJvdxIQCgNyb3cYASABKA1SA3JvdxIbCglhbnNpX2xpbmUYAiABKA'
    'lSCGFuc2lMaW5l');

@$core.Deprecated('Use renderPluginTuiResponseDescriptor instead')
const RenderPluginTuiResponse$json = {
  '1': 'RenderPluginTuiResponse',
  '2': [
    {'1': 'frame_rev', '3': 1, '4': 1, '5': 4, '10': 'frameRev'},
    {'1': 'ansi_frame', '3': 2, '4': 1, '5': 9, '10': 'ansiFrame'},
    {
      '1': 'dirty_rows',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginTuiDirtyRow',
      '10': 'dirtyRows'
    },
    {'1': 'close_requested', '3': 4, '4': 1, '5': 8, '10': 'closeRequested'},
    {'1': 'compose_quote', '3': 5, '4': 1, '5': 9, '10': 'composeQuote'},
  ],
};

/// Descriptor for `RenderPluginTuiResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List renderPluginTuiResponseDescriptor = $convert.base64Decode(
    'ChdSZW5kZXJQbHVnaW5UdWlSZXNwb25zZRIbCglmcmFtZV9yZXYYASABKARSCGZyYW1lUmV2Eh'
    '0KCmFuc2lfZnJhbWUYAiABKAlSCWFuc2lGcmFtZRJACgpkaXJ0eV9yb3dzGAMgAygLMiEudmVy'
    'ZG9yLmNvcmUudjEuUGx1Z2luVHVpRGlydHlSb3dSCWRpcnR5Um93cxInCg9jbG9zZV9yZXF1ZX'
    'N0ZWQYBCABKAhSDmNsb3NlUmVxdWVzdGVkEiMKDWNvbXBvc2VfcXVvdGUYBSABKAlSDGNvbXBv'
    'c2VRdW90ZQ==');

@$core.Deprecated('Use pluginBoardStatusItemDescriptor instead')
const PluginBoardStatusItem$json = {
  '1': 'PluginBoardStatusItem',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'label', '3': 3, '4': 1, '5': 9, '10': 'label'},
    {'1': 'value', '3': 4, '4': 1, '5': 9, '10': 'value'},
    {'1': 'tone', '3': 5, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'detail', '3': 6, '4': 1, '5': 9, '10': 'detail'},
    {'1': 'action_id', '3': 7, '4': 1, '5': 9, '10': 'actionId'},
    {
      '1': 'plugin_display_name',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'lifecycle', '3': 9, '4': 1, '5': 9, '10': 'lifecycle'},
    {'1': 'track_source', '3': 10, '4': 1, '5': 9, '10': 'trackSource'},
    {'1': 'canonical_url', '3': 11, '4': 1, '5': 9, '10': 'canonicalUrl'},
    {'1': 'open_view_id', '3': 12, '4': 1, '5': 9, '10': 'openViewId'},
    {'1': 'open_sheet', '3': 13, '4': 1, '5': 8, '10': 'openSheet'},
    {'1': 'removable', '3': 14, '4': 1, '5': 8, '10': 'removable'},
    {'1': 'icon', '3': 15, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'updated_unix_ms', '3': 16, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `PluginBoardStatusItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginBoardStatusItemDescriptor = $convert.base64Decode(
    'ChVQbHVnaW5Cb2FyZFN0YXR1c0l0ZW0SGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZBIOCg'
    'JpZBgCIAEoCVICaWQSFAoFbGFiZWwYAyABKAlSBWxhYmVsEhQKBXZhbHVlGAQgASgJUgV2YWx1'
    'ZRISCgR0b25lGAUgASgJUgR0b25lEhYKBmRldGFpbBgGIAEoCVIGZGV0YWlsEhsKCWFjdGlvbl'
    '9pZBgHIAEoCVIIYWN0aW9uSWQSLgoTcGx1Z2luX2Rpc3BsYXlfbmFtZRgIIAEoCVIRcGx1Z2lu'
    'RGlzcGxheU5hbWUSHAoJbGlmZWN5Y2xlGAkgASgJUglsaWZlY3ljbGUSIQoMdHJhY2tfc291cm'
    'NlGAogASgJUgt0cmFja1NvdXJjZRIjCg1jYW5vbmljYWxfdXJsGAsgASgJUgxjYW5vbmljYWxV'
    'cmwSIAoMb3Blbl92aWV3X2lkGAwgASgJUgpvcGVuVmlld0lkEh0KCm9wZW5fc2hlZXQYDSABKA'
    'hSCW9wZW5TaGVldBIcCglyZW1vdmFibGUYDiABKAhSCXJlbW92YWJsZRISCgRpY29uGA8gASgJ'
    'UgRpY29uEiYKD3VwZGF0ZWRfdW5peF9tcxgQIAEoA1INdXBkYXRlZFVuaXhNcw==');

@$core.Deprecated('Use listPluginBoardStatusRequestDescriptor instead')
const ListPluginBoardStatusRequest$json = {
  '1': 'ListPluginBoardStatusRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `ListPluginBoardStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginBoardStatusRequestDescriptor =
    $convert.base64Decode(
        'ChxMaXN0UGx1Z2luQm9hcmRTdGF0dXNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg'
        '13b3Jrc3BhY2VSb290Eh0KCnNlc3Npb25faWQYAiABKAlSCXNlc3Npb25JZA==');

@$core.Deprecated('Use listPluginBoardStatusResponseDescriptor instead')
const ListPluginBoardStatusResponse$json = {
  '1': 'ListPluginBoardStatusResponse',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBoardStatusItem',
      '10': 'items'
    },
  ],
};

/// Descriptor for `ListPluginBoardStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginBoardStatusResponseDescriptor =
    $convert.base64Decode(
        'Ch1MaXN0UGx1Z2luQm9hcmRTdGF0dXNSZXNwb25zZRI7CgVpdGVtcxgBIAMoCzIlLnZlcmRvci'
        '5jb3JlLnYxLlBsdWdpbkJvYXJkU3RhdHVzSXRlbVIFaXRlbXM=');

@$core.Deprecated('Use trackPluginBoardStatusRequestDescriptor instead')
const TrackPluginBoardStatusRequest$json = {
  '1': 'TrackPluginBoardStatusRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'target_key', '3': 4, '4': 1, '5': 9, '10': 'targetKey'},
    {'1': 'canonical_url', '3': 5, '4': 1, '5': 9, '10': 'canonicalUrl'},
    {'1': 'rule_id', '3': 6, '4': 1, '5': 9, '10': 'ruleId'},
    {
      '1': 'params',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TrackPluginBoardStatusRequest.ParamsEntry',
      '10': 'params'
    },
    {'1': 'display_hint', '3': 8, '4': 1, '5': 9, '10': 'displayHint'},
    {'1': 'source', '3': 9, '4': 1, '5': 9, '10': 'source'},
    {'1': 'locale', '3': 10, '4': 1, '5': 9, '10': 'locale'},
  ],
  '3': [TrackPluginBoardStatusRequest_ParamsEntry$json],
};

@$core.Deprecated('Use trackPluginBoardStatusRequestDescriptor instead')
const TrackPluginBoardStatusRequest_ParamsEntry$json = {
  '1': 'ParamsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `TrackPluginBoardStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trackPluginBoardStatusRequestDescriptor = $convert.base64Decode(
    'Ch1UcmFja1BsdWdpbkJvYXJkU3RhdHVzUmVxdWVzdBIbCglwbHVnaW5faWQYASABKAlSCHBsdW'
    'dpbklkEiUKDndvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290Eh0KCnNlc3Npb25f'
    'aWQYAyABKAlSCXNlc3Npb25JZBIdCgp0YXJnZXRfa2V5GAQgASgJUgl0YXJnZXRLZXkSIwoNY2'
    'Fub25pY2FsX3VybBgFIAEoCVIMY2Fub25pY2FsVXJsEhcKB3J1bGVfaWQYBiABKAlSBnJ1bGVJ'
    'ZBJRCgZwYXJhbXMYByADKAsyOS52ZXJkb3IuY29yZS52MS5UcmFja1BsdWdpbkJvYXJkU3RhdH'
    'VzUmVxdWVzdC5QYXJhbXNFbnRyeVIGcGFyYW1zEiEKDGRpc3BsYXlfaGludBgIIAEoCVILZGlz'
    'cGxheUhpbnQSFgoGc291cmNlGAkgASgJUgZzb3VyY2USFgoGbG9jYWxlGAogASgJUgZsb2NhbG'
    'UaOQoLUGFyYW1zRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVl'
    'OgI4AQ==');

@$core.Deprecated('Use trackPluginBoardStatusResponseDescriptor instead')
const TrackPluginBoardStatusResponse$json = {
  '1': 'TrackPluginBoardStatusResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {
      '1': 'item',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginBoardStatusItem',
      '10': 'item'
    },
    {
      '1': 'items',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBoardStatusItem',
      '10': 'items'
    },
    {'1': 'error_reason', '3': 4, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TrackPluginBoardStatusResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [TrackPluginBoardStatusResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use trackPluginBoardStatusResponseDescriptor instead')
const TrackPluginBoardStatusResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `TrackPluginBoardStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trackPluginBoardStatusResponseDescriptor = $convert.base64Decode(
    'Ch5UcmFja1BsdWdpbkJvYXJkU3RhdHVzUmVzcG9uc2USDgoCb2sYASABKAhSAm9rEjkKBGl0ZW'
    '0YAiABKAsyJS52ZXJkb3IuY29yZS52MS5QbHVnaW5Cb2FyZFN0YXR1c0l0ZW1SBGl0ZW0SOwoF'
    'aXRlbXMYAyADKAsyJS52ZXJkb3IuY29yZS52MS5QbHVnaW5Cb2FyZFN0YXR1c0l0ZW1SBWl0ZW'
    '1zEiEKDGVycm9yX3JlYXNvbhgEIAEoCVILZXJyb3JSZWFzb24SaAoOZXJyb3JfbWV0YWRhdGEY'
    'BSADKAsyQS52ZXJkb3IuY29yZS52MS5UcmFja1BsdWdpbkJvYXJkU3RhdHVzUmVzcG9uc2UuRX'
    'Jyb3JNZXRhZGF0YUVudHJ5Ug1lcnJvck1ldGFkYXRhGkAKEkVycm9yTWV0YWRhdGFFbnRyeRIQ'
    'CgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use untrackPluginBoardStatusRequestDescriptor instead')
const UntrackPluginBoardStatusRequest$json = {
  '1': 'UntrackPluginBoardStatusRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'item_id', '3': 4, '4': 1, '5': 9, '10': 'itemId'},
    {'1': 'locale', '3': 5, '4': 1, '5': 9, '10': 'locale'},
  ],
};

/// Descriptor for `UntrackPluginBoardStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List untrackPluginBoardStatusRequestDescriptor =
    $convert.base64Decode(
        'Ch9VbnRyYWNrUGx1Z2luQm9hcmRTdGF0dXNSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcG'
        'x1Z2luSWQSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKc2Vzc2lv'
        'bl9pZBgDIAEoCVIJc2Vzc2lvbklkEhcKB2l0ZW1faWQYBCABKAlSBml0ZW1JZBIWCgZsb2NhbG'
        'UYBSABKAlSBmxvY2FsZQ==');

@$core.Deprecated('Use untrackPluginBoardStatusResponseDescriptor instead')
const UntrackPluginBoardStatusResponse$json = {
  '1': 'UntrackPluginBoardStatusResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBoardStatusItem',
      '10': 'items'
    },
    {'1': 'error_reason', '3': 3, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 4,
      '4': 3,
      '5': 11,
      '6':
          '.verdor.core.v1.UntrackPluginBoardStatusResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [UntrackPluginBoardStatusResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use untrackPluginBoardStatusResponseDescriptor instead')
const UntrackPluginBoardStatusResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UntrackPluginBoardStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List untrackPluginBoardStatusResponseDescriptor = $convert.base64Decode(
    'CiBVbnRyYWNrUGx1Z2luQm9hcmRTdGF0dXNSZXNwb25zZRIOCgJvaxgBIAEoCFICb2sSOwoFaX'
    'RlbXMYAiADKAsyJS52ZXJkb3IuY29yZS52MS5QbHVnaW5Cb2FyZFN0YXR1c0l0ZW1SBWl0ZW1z'
    'EiEKDGVycm9yX3JlYXNvbhgDIAEoCVILZXJyb3JSZWFzb24SagoOZXJyb3JfbWV0YWRhdGEYBC'
    'ADKAsyQy52ZXJkb3IuY29yZS52MS5VbnRyYWNrUGx1Z2luQm9hcmRTdGF0dXNSZXNwb25zZS5F'
    'cnJvck1ldGFkYXRhRW50cnlSDWVycm9yTWV0YWRhdGEaQAoSRXJyb3JNZXRhZGF0YUVudHJ5Eh'
    'AKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use importedPluginOriginDescriptor instead')
const ImportedPluginOrigin$json = {
  '1': 'ImportedPluginOrigin',
  '2': [
    {
      '1': 'ecosystem',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginEcosystem',
      '10': 'ecosystem'
    },
    {
      '1': 'source_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginSourceKind',
      '10': 'sourceKind'
    },
    {'1': 'external_key', '3': 3, '4': 1, '5': 9, '10': 'externalKey'},
    {'1': 'marketplace_name', '3': 4, '4': 1, '5': 9, '10': 'marketplaceName'},
    {'1': 'source_location', '3': 5, '4': 1, '5': 9, '10': 'sourceLocation'},
    {
      '1': 'installed_version',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'installedVersion'
    },
    {'1': 'source_revision', '3': 7, '4': 1, '5': 9, '10': 'sourceRevision'},
    {'1': 'imported_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'importedUnixMs'},
  ],
};

/// Descriptor for `ImportedPluginOrigin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importedPluginOriginDescriptor = $convert.base64Decode(
    'ChRJbXBvcnRlZFBsdWdpbk9yaWdpbhJFCgllY29zeXN0ZW0YASABKA4yJy52ZXJkb3IuY29yZS'
    '52MS5FeHRlcm5hbFBsdWdpbkVjb3N5c3RlbVIJZWNvc3lzdGVtEkkKC3NvdXJjZV9raW5kGAIg'
    'ASgOMigudmVyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5Tb3VyY2VLaW5kUgpzb3VyY2VLaW'
    '5kEiEKDGV4dGVybmFsX2tleRgDIAEoCVILZXh0ZXJuYWxLZXkSKQoQbWFya2V0cGxhY2VfbmFt'
    'ZRgEIAEoCVIPbWFya2V0cGxhY2VOYW1lEicKD3NvdXJjZV9sb2NhdGlvbhgFIAEoCVIOc291cm'
    'NlTG9jYXRpb24SKwoRaW5zdGFsbGVkX3ZlcnNpb24YBiABKAlSEGluc3RhbGxlZFZlcnNpb24S'
    'JwoPc291cmNlX3JldmlzaW9uGAcgASgJUg5zb3VyY2VSZXZpc2lvbhIoChBpbXBvcnRlZF91bm'
    'l4X21zGAggASgDUg5pbXBvcnRlZFVuaXhNcw==');

@$core.Deprecated('Use importCompatibilityItemDescriptor instead')
const ImportCompatibilityItem$json = {
  '1': 'ImportCompatibilityItem',
  '2': [
    {'1': 'asset_kind', '3': 1, '4': 1, '5': 9, '10': 'assetKind'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'target', '3': 3, '4': 1, '5': 9, '10': 'target'},
    {
      '1': 'status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ImportCompatibilityStatus',
      '10': 'status'
    },
    {'1': 'note', '3': 5, '4': 1, '5': 9, '10': 'note'},
  ],
};

/// Descriptor for `ImportCompatibilityItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importCompatibilityItemDescriptor = $convert.base64Decode(
    'ChdJbXBvcnRDb21wYXRpYmlsaXR5SXRlbRIdCgphc3NldF9raW5kGAEgASgJUglhc3NldEtpbm'
    'QSEgoEbmFtZRgCIAEoCVIEbmFtZRIWCgZ0YXJnZXQYAyABKAlSBnRhcmdldBJBCgZzdGF0dXMY'
    'BCABKA4yKS52ZXJkb3IuY29yZS52MS5JbXBvcnRDb21wYXRpYmlsaXR5U3RhdHVzUgZzdGF0dX'
    'MSEgoEbm90ZRgFIAEoCVIEbm90ZQ==');

@$core.Deprecated('Use importEnvRequirementDescriptor instead')
const ImportEnvRequirement$json = {
  '1': 'ImportEnvRequirement',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'required', '3': 2, '4': 1, '5': 8, '10': 'required'},
    {'1': 'default_value', '3': 3, '4': 1, '5': 9, '10': 'defaultValue'},
    {'1': 'is_set', '3': 4, '4': 1, '5': 8, '10': 'isSet'},
    {'1': 'referenced_by', '3': 5, '4': 3, '5': 9, '10': 'referencedBy'},
  ],
};

/// Descriptor for `ImportEnvRequirement`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importEnvRequirementDescriptor = $convert.base64Decode(
    'ChRJbXBvcnRFbnZSZXF1aXJlbWVudBISCgRuYW1lGAEgASgJUgRuYW1lEhoKCHJlcXVpcmVkGA'
    'IgASgIUghyZXF1aXJlZBIjCg1kZWZhdWx0X3ZhbHVlGAMgASgJUgxkZWZhdWx0VmFsdWUSFQoG'
    'aXNfc2V0GAQgASgIUgVpc1NldBIjCg1yZWZlcmVuY2VkX2J5GAUgAygJUgxyZWZlcmVuY2VkQn'
    'k=');

@$core.Deprecated('Use externalMcpServerPreviewDescriptor instead')
const ExternalMcpServerPreview$json = {
  '1': 'ExternalMcpServerPreview',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'transport', '3': 3, '4': 1, '5': 9, '10': 'transport'},
    {'1': 'command', '3': 4, '4': 1, '5': 9, '10': 'command'},
    {'1': 'args', '3': 5, '4': 3, '5': 9, '10': 'args'},
    {'1': 'url', '3': 6, '4': 1, '5': 9, '10': 'url'},
    {'1': 'has_stdio_command', '3': 7, '4': 1, '5': 8, '10': 'hasStdioCommand'},
  ],
};

/// Descriptor for `ExternalMcpServerPreview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List externalMcpServerPreviewDescriptor = $convert.base64Decode(
    'ChhFeHRlcm5hbE1jcFNlcnZlclByZXZpZXcSDgoCaWQYASABKAlSAmlkEhIKBG5hbWUYAiABKA'
    'lSBG5hbWUSHAoJdHJhbnNwb3J0GAMgASgJUgl0cmFuc3BvcnQSGAoHY29tbWFuZBgEIAEoCVIH'
    'Y29tbWFuZBISCgRhcmdzGAUgAygJUgRhcmdzEhAKA3VybBgGIAEoCVIDdXJsEioKEWhhc19zdG'
    'Rpb19jb21tYW5kGAcgASgIUg9oYXNTdGRpb0NvbW1hbmQ=');

@$core.Deprecated('Use externalPluginCandidateDescriptor instead')
const ExternalPluginCandidate$json = {
  '1': 'ExternalPluginCandidate',
  '2': [
    {
      '1': 'ecosystem',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginEcosystem',
      '10': 'ecosystem'
    },
    {
      '1': 'source_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginSourceKind',
      '10': 'sourceKind'
    },
    {'1': 'external_key', '3': 3, '4': 1, '5': 9, '10': 'externalKey'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'display_name', '3': 5, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'version', '3': 6, '4': 1, '5': 9, '10': 'version'},
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
    {'1': 'marketplace_name', '3': 8, '4': 1, '5': 9, '10': 'marketplaceName'},
    {'1': 'source_location', '3': 9, '4': 1, '5': 9, '10': 'sourceLocation'},
    {'1': 'source_revision', '3': 10, '4': 1, '5': 9, '10': 'sourceRevision'},
    {
      '1': 'enabled_in_origin',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'enabledInOrigin'
    },
    {
      '1': 'installed_plugin_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'installedPluginId'
    },
    {'1': 'install_status', '3': 13, '4': 1, '5': 9, '10': 'installStatus'},
  ],
};

/// Descriptor for `ExternalPluginCandidate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List externalPluginCandidateDescriptor = $convert.base64Decode(
    'ChdFeHRlcm5hbFBsdWdpbkNhbmRpZGF0ZRJFCgllY29zeXN0ZW0YASABKA4yJy52ZXJkb3IuY2'
    '9yZS52MS5FeHRlcm5hbFBsdWdpbkVjb3N5c3RlbVIJZWNvc3lzdGVtEkkKC3NvdXJjZV9raW5k'
    'GAIgASgOMigudmVyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5Tb3VyY2VLaW5kUgpzb3VyY2'
    'VLaW5kEiEKDGV4dGVybmFsX2tleRgDIAEoCVILZXh0ZXJuYWxLZXkSEgoEbmFtZRgEIAEoCVIE'
    'bmFtZRIhCgxkaXNwbGF5X25hbWUYBSABKAlSC2Rpc3BsYXlOYW1lEhgKB3ZlcnNpb24YBiABKA'
    'lSB3ZlcnNpb24SIAoLZGVzY3JpcHRpb24YByABKAlSC2Rlc2NyaXB0aW9uEikKEG1hcmtldHBs'
    'YWNlX25hbWUYCCABKAlSD21hcmtldHBsYWNlTmFtZRInCg9zb3VyY2VfbG9jYXRpb24YCSABKA'
    'lSDnNvdXJjZUxvY2F0aW9uEicKD3NvdXJjZV9yZXZpc2lvbhgKIAEoCVIOc291cmNlUmV2aXNp'
    'b24SKgoRZW5hYmxlZF9pbl9vcmlnaW4YCyABKAhSD2VuYWJsZWRJbk9yaWdpbhIuChNpbnN0YW'
    'xsZWRfcGx1Z2luX2lkGAwgASgJUhFpbnN0YWxsZWRQbHVnaW5JZBIlCg5pbnN0YWxsX3N0YXR1'
    'cxgNIAEoCVINaW5zdGFsbFN0YXR1cw==');

@$core.Deprecated('Use externalPluginInspectionDescriptor instead')
const ExternalPluginInspection$json = {
  '1': 'ExternalPluginInspection',
  '2': [
    {
      '1': 'ecosystem',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginEcosystem',
      '10': 'ecosystem'
    },
    {
      '1': 'source_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginSourceKind',
      '10': 'sourceKind'
    },
    {
      '1': 'suggested_plugin_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'suggestedPluginId'
    },
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'version', '3': 5, '4': 1, '5': 9, '10': 'version'},
    {'1': 'description', '3': 6, '4': 1, '5': 9, '10': 'description'},
    {'1': 'external_key', '3': 7, '4': 1, '5': 9, '10': 'externalKey'},
    {'1': 'marketplace_name', '3': 8, '4': 1, '5': 9, '10': 'marketplaceName'},
    {'1': 'source_location', '3': 9, '4': 1, '5': 9, '10': 'sourceLocation'},
    {'1': 'source_revision', '3': 10, '4': 1, '5': 9, '10': 'sourceRevision'},
    {
      '1': 'compatibility',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ImportCompatibilityItem',
      '10': 'compatibility'
    },
    {
      '1': 'env_requirements',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ImportEnvRequirement',
      '10': 'envRequirements'
    },
    {
      '1': 'mcp_servers',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalMcpServerPreview',
      '10': 'mcpServers'
    },
    {
      '1': 'requires_execution_approval',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'requiresExecutionApproval'
    },
    {'1': 'approval_summary', '3': 15, '4': 1, '5': 9, '10': 'approvalSummary'},
    {
      '1': 'marketplace_entries',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalPluginCandidate',
      '10': 'marketplaceEntries'
    },
    {
      '1': 'bundle_components',
      '3': 17,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBundleComponent',
      '10': 'bundleComponents'
    },
    {'1': 'readme_markdown', '3': 18, '4': 1, '5': 9, '10': 'readmeMarkdown'},
  ],
};

/// Descriptor for `ExternalPluginInspection`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List externalPluginInspectionDescriptor = $convert.base64Decode(
    'ChhFeHRlcm5hbFBsdWdpbkluc3BlY3Rpb24SRQoJZWNvc3lzdGVtGAEgASgOMicudmVyZG9yLm'
    'NvcmUudjEuRXh0ZXJuYWxQbHVnaW5FY29zeXN0ZW1SCWVjb3N5c3RlbRJJCgtzb3VyY2Vfa2lu'
    'ZBgCIAEoDjIoLnZlcmRvci5jb3JlLnYxLkV4dGVybmFsUGx1Z2luU291cmNlS2luZFIKc291cm'
    'NlS2luZBIuChNzdWdnZXN0ZWRfcGx1Z2luX2lkGAMgASgJUhFzdWdnZXN0ZWRQbHVnaW5JZBIh'
    'CgxkaXNwbGF5X25hbWUYBCABKAlSC2Rpc3BsYXlOYW1lEhgKB3ZlcnNpb24YBSABKAlSB3Zlcn'
    'Npb24SIAoLZGVzY3JpcHRpb24YBiABKAlSC2Rlc2NyaXB0aW9uEiEKDGV4dGVybmFsX2tleRgH'
    'IAEoCVILZXh0ZXJuYWxLZXkSKQoQbWFya2V0cGxhY2VfbmFtZRgIIAEoCVIPbWFya2V0cGxhY2'
    'VOYW1lEicKD3NvdXJjZV9sb2NhdGlvbhgJIAEoCVIOc291cmNlTG9jYXRpb24SJwoPc291cmNl'
    'X3JldmlzaW9uGAogASgJUg5zb3VyY2VSZXZpc2lvbhJNCg1jb21wYXRpYmlsaXR5GAsgAygLMi'
    'cudmVyZG9yLmNvcmUudjEuSW1wb3J0Q29tcGF0aWJpbGl0eUl0ZW1SDWNvbXBhdGliaWxpdHkS'
    'TwoQZW52X3JlcXVpcmVtZW50cxgMIAMoCzIkLnZlcmRvci5jb3JlLnYxLkltcG9ydEVudlJlcX'
    'VpcmVtZW50Ug9lbnZSZXF1aXJlbWVudHMSSQoLbWNwX3NlcnZlcnMYDSADKAsyKC52ZXJkb3Iu'
    'Y29yZS52MS5FeHRlcm5hbE1jcFNlcnZlclByZXZpZXdSCm1jcFNlcnZlcnMSPgobcmVxdWlyZX'
    'NfZXhlY3V0aW9uX2FwcHJvdmFsGA4gASgIUhlyZXF1aXJlc0V4ZWN1dGlvbkFwcHJvdmFsEikK'
    'EGFwcHJvdmFsX3N1bW1hcnkYDyABKAlSD2FwcHJvdmFsU3VtbWFyeRJYChNtYXJrZXRwbGFjZV'
    '9lbnRyaWVzGBAgAygLMicudmVyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5DYW5kaWRhdGVS'
    'Em1hcmtldHBsYWNlRW50cmllcxJSChFidW5kbGVfY29tcG9uZW50cxgRIAMoCzIlLnZlcmRvci'
    '5jb3JlLnYxLlBsdWdpbkJ1bmRsZUNvbXBvbmVudFIQYnVuZGxlQ29tcG9uZW50cxInCg9yZWFk'
    'bWVfbWFya2Rvd24YEiABKAlSDnJlYWRtZU1hcmtkb3du');

@$core.Deprecated('Use scanLocalExternalPluginsRequestDescriptor instead')
const ScanLocalExternalPluginsRequest$json = {
  '1': 'ScanLocalExternalPluginsRequest',
  '2': [
    {'1': 'include_disabled', '3': 1, '4': 1, '5': 8, '10': 'includeDisabled'},
  ],
};

/// Descriptor for `ScanLocalExternalPluginsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scanLocalExternalPluginsRequestDescriptor =
    $convert.base64Decode(
        'Ch9TY2FuTG9jYWxFeHRlcm5hbFBsdWdpbnNSZXF1ZXN0EikKEGluY2x1ZGVfZGlzYWJsZWQYAS'
        'ABKAhSD2luY2x1ZGVEaXNhYmxlZA==');

@$core.Deprecated('Use scanLocalExternalPluginsResponseDescriptor instead')
const ScanLocalExternalPluginsResponse$json = {
  '1': 'ScanLocalExternalPluginsResponse',
  '2': [
    {
      '1': 'candidates',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalPluginCandidate',
      '10': 'candidates'
    },
    {'1': 'warnings', '3': 2, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `ScanLocalExternalPluginsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scanLocalExternalPluginsResponseDescriptor =
    $convert.base64Decode(
        'CiBTY2FuTG9jYWxFeHRlcm5hbFBsdWdpbnNSZXNwb25zZRJHCgpjYW5kaWRhdGVzGAEgAygLMi'
        'cudmVyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5DYW5kaWRhdGVSCmNhbmRpZGF0ZXMSGgoI'
        'd2FybmluZ3MYAiADKAlSCHdhcm5pbmdz');

@$core.Deprecated('Use inspectExternalPluginRequestDescriptor instead')
const InspectExternalPluginRequest$json = {
  '1': 'InspectExternalPluginRequest',
  '2': [
    {
      '1': 'source_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginSourceKind',
      '10': 'sourceKind'
    },
    {'1': 'location', '3': 2, '4': 1, '5': 9, '10': 'location'},
    {'1': 'plugin_selector', '3': 3, '4': 1, '5': 9, '10': 'pluginSelector'},
  ],
};

/// Descriptor for `InspectExternalPluginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectExternalPluginRequestDescriptor = $convert.base64Decode(
    'ChxJbnNwZWN0RXh0ZXJuYWxQbHVnaW5SZXF1ZXN0EkkKC3NvdXJjZV9raW5kGAEgASgOMigudm'
    'VyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5Tb3VyY2VLaW5kUgpzb3VyY2VLaW5kEhoKCGxv'
    'Y2F0aW9uGAIgASgJUghsb2NhdGlvbhInCg9wbHVnaW5fc2VsZWN0b3IYAyABKAlSDnBsdWdpbl'
    'NlbGVjdG9y');

@$core.Deprecated('Use inspectExternalPluginResponseDescriptor instead')
const InspectExternalPluginResponse$json = {
  '1': 'InspectExternalPluginResponse',
  '2': [
    {
      '1': 'inspection',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ExternalPluginInspection',
      '10': 'inspection'
    },
  ],
};

/// Descriptor for `InspectExternalPluginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectExternalPluginResponseDescriptor =
    $convert.base64Decode(
        'Ch1JbnNwZWN0RXh0ZXJuYWxQbHVnaW5SZXNwb25zZRJICgppbnNwZWN0aW9uGAEgASgLMigudm'
        'VyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5JbnNwZWN0aW9uUgppbnNwZWN0aW9u');

@$core.Deprecated('Use installExternalPluginRequestDescriptor instead')
const InstallExternalPluginRequest$json = {
  '1': 'InstallExternalPluginRequest',
  '2': [
    {
      '1': 'source_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPluginSourceKind',
      '10': 'sourceKind'
    },
    {'1': 'location', '3': 2, '4': 1, '5': 9, '10': 'location'},
    {'1': 'plugin_selector', '3': 3, '4': 1, '5': 9, '10': 'pluginSelector'},
    {'1': 'plugin_id', '3': 4, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'env_values',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.InstallExternalPluginRequest.EnvValuesEntry',
      '10': 'envValues'
    },
    {
      '1': 'approve_execution',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'approveExecution'
    },
    {
      '1': 'overwrite_existing',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'overwriteExisting'
    },
  ],
  '3': [InstallExternalPluginRequest_EnvValuesEntry$json],
};

@$core.Deprecated('Use installExternalPluginRequestDescriptor instead')
const InstallExternalPluginRequest_EnvValuesEntry$json = {
  '1': 'EnvValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `InstallExternalPluginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installExternalPluginRequestDescriptor = $convert.base64Decode(
    'ChxJbnN0YWxsRXh0ZXJuYWxQbHVnaW5SZXF1ZXN0EkkKC3NvdXJjZV9raW5kGAEgASgOMigudm'
    'VyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5Tb3VyY2VLaW5kUgpzb3VyY2VLaW5kEhoKCGxv'
    'Y2F0aW9uGAIgASgJUghsb2NhdGlvbhInCg9wbHVnaW5fc2VsZWN0b3IYAyABKAlSDnBsdWdpbl'
    'NlbGVjdG9yEhsKCXBsdWdpbl9pZBgEIAEoCVIIcGx1Z2luSWQSWgoKZW52X3ZhbHVlcxgFIAMo'
    'CzI7LnZlcmRvci5jb3JlLnYxLkluc3RhbGxFeHRlcm5hbFBsdWdpblJlcXVlc3QuRW52VmFsdW'
    'VzRW50cnlSCWVudlZhbHVlcxIrChFhcHByb3ZlX2V4ZWN1dGlvbhgGIAEoCFIQYXBwcm92ZUV4'
    'ZWN1dGlvbhItChJvdmVyd3JpdGVfZXhpc3RpbmcYByABKAhSEW92ZXJ3cml0ZUV4aXN0aW5nGj'
    'wKDkVudlZhbHVlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1'
    'ZToCOAE=');

@$core.Deprecated('Use installExternalPluginResponseDescriptor instead')
const InstallExternalPluginResponse$json = {
  '1': 'InstallExternalPluginResponse',
  '2': [
    {
      '1': 'plugin',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginInfo',
      '10': 'plugin'
    },
    {
      '1': 'inspection',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ExternalPluginInspection',
      '10': 'inspection'
    },
  ],
};

/// Descriptor for `InstallExternalPluginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installExternalPluginResponseDescriptor =
    $convert.base64Decode(
        'Ch1JbnN0YWxsRXh0ZXJuYWxQbHVnaW5SZXNwb25zZRIyCgZwbHVnaW4YASABKAsyGi52ZXJkb3'
        'IuY29yZS52MS5QbHVnaW5JbmZvUgZwbHVnaW4SSAoKaW5zcGVjdGlvbhgCIAEoCzIoLnZlcmRv'
        'ci5jb3JlLnYxLkV4dGVybmFsUGx1Z2luSW5zcGVjdGlvblIKaW5zcGVjdGlvbg==');

@$core.Deprecated('Use updateImportedPluginRequestDescriptor instead')
const UpdateImportedPluginRequest$json = {
  '1': 'UpdateImportedPluginRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'check_only', '3': 2, '4': 1, '5': 8, '10': 'checkOnly'},
    {
      '1': 'approve_execution',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'approveExecution'
    },
    {
      '1': 'env_values',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.UpdateImportedPluginRequest.EnvValuesEntry',
      '10': 'envValues'
    },
  ],
  '3': [UpdateImportedPluginRequest_EnvValuesEntry$json],
};

@$core.Deprecated('Use updateImportedPluginRequestDescriptor instead')
const UpdateImportedPluginRequest_EnvValuesEntry$json = {
  '1': 'EnvValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `UpdateImportedPluginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateImportedPluginRequestDescriptor = $convert.base64Decode(
    'ChtVcGRhdGVJbXBvcnRlZFBsdWdpblJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW'
    '5JZBIdCgpjaGVja19vbmx5GAIgASgIUgljaGVja09ubHkSKwoRYXBwcm92ZV9leGVjdXRpb24Y'
    'AyABKAhSEGFwcHJvdmVFeGVjdXRpb24SWQoKZW52X3ZhbHVlcxgEIAMoCzI6LnZlcmRvci5jb3'
    'JlLnYxLlVwZGF0ZUltcG9ydGVkUGx1Z2luUmVxdWVzdC5FbnZWYWx1ZXNFbnRyeVIJZW52VmFs'
    'dWVzGjwKDkVudlZhbHVlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUg'
    'V2YWx1ZToCOAE=');

@$core.Deprecated('Use updateImportedPluginResponseDescriptor instead')
const UpdateImportedPluginResponse$json = {
  '1': 'UpdateImportedPluginResponse',
  '2': [
    {'1': 'update_available', '3': 1, '4': 1, '5': 8, '10': 'updateAvailable'},
    {'1': 'updated', '3': 2, '4': 1, '5': 8, '10': 'updated'},
    {
      '1': 'plugin',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginInfo',
      '10': 'plugin'
    },
    {
      '1': 'inspection',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ExternalPluginInspection',
      '10': 'inspection'
    },
  ],
};

/// Descriptor for `UpdateImportedPluginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateImportedPluginResponseDescriptor = $convert.base64Decode(
    'ChxVcGRhdGVJbXBvcnRlZFBsdWdpblJlc3BvbnNlEikKEHVwZGF0ZV9hdmFpbGFibGUYASABKA'
    'hSD3VwZGF0ZUF2YWlsYWJsZRIYCgd1cGRhdGVkGAIgASgIUgd1cGRhdGVkEjIKBnBsdWdpbhgD'
    'IAEoCzIaLnZlcmRvci5jb3JlLnYxLlBsdWdpbkluZm9SBnBsdWdpbhJICgppbnNwZWN0aW9uGA'
    'QgASgLMigudmVyZG9yLmNvcmUudjEuRXh0ZXJuYWxQbHVnaW5JbnNwZWN0aW9uUgppbnNwZWN0'
    'aW9u');

@$core.Deprecated('Use uninstallPluginRequestDescriptor instead')
const UninstallPluginRequest$json = {
  '1': 'UninstallPluginRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'purge_data', '3': 2, '4': 1, '5': 8, '10': 'purgeData'},
  ],
};

/// Descriptor for `UninstallPluginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uninstallPluginRequestDescriptor =
    $convert.base64Decode(
        'ChZVbmluc3RhbGxQbHVnaW5SZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSHQ'
        'oKcHVyZ2VfZGF0YRgCIAEoCFIJcHVyZ2VEYXRh');

@$core.Deprecated('Use uninstallPluginResponseDescriptor instead')
const UninstallPluginResponse$json = {
  '1': 'UninstallPluginResponse',
  '2': [
    {'1': 'removed', '3': 1, '4': 1, '5': 8, '10': 'removed'},
    {'1': 'plugin_id', '3': 2, '4': 1, '5': 9, '10': 'pluginId'},
  ],
};

/// Descriptor for `UninstallPluginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uninstallPluginResponseDescriptor =
    $convert.base64Decode(
        'ChdVbmluc3RhbGxQbHVnaW5SZXNwb25zZRIYCgdyZW1vdmVkGAEgASgIUgdyZW1vdmVkEhsKCX'
        'BsdWdpbl9pZBgCIAEoCVIIcGx1Z2luSWQ=');

@$core.Deprecated('Use browserCookieEntryDescriptor instead')
const BrowserCookieEntry$json = {
  '1': 'BrowserCookieEntry',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
    {'1': 'domain', '3': 3, '4': 1, '5': 9, '10': 'domain'},
    {'1': 'path', '3': 4, '4': 1, '5': 9, '10': 'path'},
    {'1': 'secure', '3': 5, '4': 1, '5': 8, '10': 'secure'},
    {'1': 'http_only', '3': 6, '4': 1, '5': 8, '10': 'httpOnly'},
    {'1': 'same_site', '3': 7, '4': 1, '5': 9, '10': 'sameSite'},
    {
      '1': 'expiration_unix_sec',
      '3': 8,
      '4': 1,
      '5': 1,
      '10': 'expirationUnixSec'
    },
  ],
};

/// Descriptor for `BrowserCookieEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserCookieEntryDescriptor = $convert.base64Decode(
    'ChJCcm93c2VyQ29va2llRW50cnkSEgoEbmFtZRgBIAEoCVIEbmFtZRIUCgV2YWx1ZRgCIAEoCV'
    'IFdmFsdWUSFgoGZG9tYWluGAMgASgJUgZkb21haW4SEgoEcGF0aBgEIAEoCVIEcGF0aBIWCgZz'
    'ZWN1cmUYBSABKAhSBnNlY3VyZRIbCglodHRwX29ubHkYBiABKAhSCGh0dHBPbmx5EhsKCXNhbW'
    'Vfc2l0ZRgHIAEoCVIIc2FtZVNpdGUSLgoTZXhwaXJhdGlvbl91bml4X3NlYxgIIAEoAVIRZXhw'
    'aXJhdGlvblVuaXhTZWM=');

@$core.Deprecated('Use browserImportCookiesRequestDescriptor instead')
const BrowserImportCookiesRequest$json = {
  '1': 'BrowserImportCookiesRequest',
  '2': [
    {
      '1': 'cookies',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BrowserCookieEntry',
      '10': 'cookies'
    },
    {'1': 'source', '3': 2, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `BrowserImportCookiesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserImportCookiesRequestDescriptor =
    $convert.base64Decode(
        'ChtCcm93c2VySW1wb3J0Q29va2llc1JlcXVlc3QSPAoHY29va2llcxgBIAMoCzIiLnZlcmRvci'
        '5jb3JlLnYxLkJyb3dzZXJDb29raWVFbnRyeVIHY29va2llcxIWCgZzb3VyY2UYAiABKAlSBnNv'
        'dXJjZQ==');

@$core.Deprecated('Use browserImportCookiesResponseDescriptor instead')
const BrowserImportCookiesResponse$json = {
  '1': 'BrowserImportCookiesResponse',
  '2': [
    {'1': 'imported_count', '3': 1, '4': 1, '5': 13, '10': 'importedCount'},
    {'1': 'skipped_count', '3': 2, '4': 1, '5': 13, '10': 'skippedCount'},
  ],
};

/// Descriptor for `BrowserImportCookiesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserImportCookiesResponseDescriptor =
    $convert.base64Decode(
        'ChxCcm93c2VySW1wb3J0Q29va2llc1Jlc3BvbnNlEiUKDmltcG9ydGVkX2NvdW50GAEgASgNUg'
        '1pbXBvcnRlZENvdW50EiMKDXNraXBwZWRfY291bnQYAiABKA1SDHNraXBwZWRDb3VudA==');

@$core.Deprecated('Use marketPluginOriginDescriptor instead')
const MarketPluginOrigin$json = {
  '1': 'MarketPluginOrigin',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
    {'1': 'section', '3': 3, '4': 1, '5': 9, '10': 'section'},
    {'1': 'kind', '3': 4, '4': 1, '5': 9, '10': 'kind'},
    {
      '1': 'installed_version',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'installedVersion'
    },
    {'1': 'artifact_target', '3': 6, '4': 1, '5': 9, '10': 'artifactTarget'},
    {'1': 'artifact_sha256', '3': 7, '4': 1, '5': 9, '10': 'artifactSha256'},
    {'1': 'trust_tier', '3': 8, '4': 1, '5': 9, '10': 'trustTier'},
    {'1': 'installed_at', '3': 9, '4': 1, '5': 9, '10': 'installedAt'},
  ],
};

/// Descriptor for `MarketPluginOrigin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketPluginOriginDescriptor = $convert.base64Decode(
    'ChJNYXJrZXRQbHVnaW5PcmlnaW4SGwoJc291cmNlX2lkGAEgASgJUghzb3VyY2VJZBIdCgpsaX'
    'N0aW5nX2lkGAIgASgJUglsaXN0aW5nSWQSGAoHc2VjdGlvbhgDIAEoCVIHc2VjdGlvbhISCgRr'
    'aW5kGAQgASgJUgRraW5kEisKEWluc3RhbGxlZF92ZXJzaW9uGAUgASgJUhBpbnN0YWxsZWRWZX'
    'JzaW9uEicKD2FydGlmYWN0X3RhcmdldBgGIAEoCVIOYXJ0aWZhY3RUYXJnZXQSJwoPYXJ0aWZh'
    'Y3Rfc2hhMjU2GAcgASgJUg5hcnRpZmFjdFNoYTI1NhIdCgp0cnVzdF90aWVyGAggASgJUgl0cn'
    'VzdFRpZXISIQoMaW5zdGFsbGVkX2F0GAkgASgJUgtpbnN0YWxsZWRBdA==');

@$core.Deprecated('Use marketSourceInfoDescriptor instead')
const MarketSourceInfo$json = {
  '1': 'MarketSourceInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'url', '3': 4, '4': 1, '5': 9, '10': 'url'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'builtin', '3': 6, '4': 1, '5': 8, '10': 'builtin'},
    {'1': 'pinned_pubkeys', '3': 7, '4': 3, '5': 9, '10': 'pinnedPubkeys'},
    {'1': 'auth_configured', '3': 8, '4': 1, '5': 8, '10': 'authConfigured'},
    {'1': 'item_count', '3': 9, '4': 1, '5': 13, '10': 'itemCount'},
    {
      '1': 'last_synced_unix_ms',
      '3': 10,
      '4': 1,
      '5': 3,
      '10': 'lastSyncedUnixMs'
    },
    {'1': 'last_error', '3': 11, '4': 1, '5': 9, '10': 'lastError'},
    {'1': 'scope', '3': 12, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'ecosystem', '3': 13, '4': 1, '5': 9, '10': 'ecosystem'},
    {'1': 'auto_discovered', '3': 14, '4': 1, '5': 8, '10': 'autoDiscovered'},
  ],
};

/// Descriptor for `MarketSourceInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketSourceInfoDescriptor = $convert.base64Decode(
    'ChBNYXJrZXRTb3VyY2VJbmZvEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEh'
    'IKBGtpbmQYAyABKAlSBGtpbmQSEAoDdXJsGAQgASgJUgN1cmwSGAoHZW5hYmxlZBgFIAEoCFIH'
    'ZW5hYmxlZBIYCgdidWlsdGluGAYgASgIUgdidWlsdGluEiUKDnBpbm5lZF9wdWJrZXlzGAcgAy'
    'gJUg1waW5uZWRQdWJrZXlzEicKD2F1dGhfY29uZmlndXJlZBgIIAEoCFIOYXV0aENvbmZpZ3Vy'
    'ZWQSHQoKaXRlbV9jb3VudBgJIAEoDVIJaXRlbUNvdW50Ei0KE2xhc3Rfc3luY2VkX3VuaXhfbX'
    'MYCiABKANSEGxhc3RTeW5jZWRVbml4TXMSHQoKbGFzdF9lcnJvchgLIAEoCVIJbGFzdEVycm9y'
    'EhQKBXNjb3BlGAwgASgJUgVzY29wZRIcCgllY29zeXN0ZW0YDSABKAlSCWVjb3N5c3RlbRInCg'
    '9hdXRvX2Rpc2NvdmVyZWQYDiABKAhSDmF1dG9EaXNjb3ZlcmVk');

@$core.Deprecated('Use listMarketSourcesRequestDescriptor instead')
const ListMarketSourcesRequest$json = {
  '1': 'ListMarketSourcesRequest',
  '2': [
    {'1': 'refresh', '3': 1, '4': 1, '5': 8, '10': 'refresh'},
  ],
};

/// Descriptor for `ListMarketSourcesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMarketSourcesRequestDescriptor =
    $convert.base64Decode(
        'ChhMaXN0TWFya2V0U291cmNlc1JlcXVlc3QSGAoHcmVmcmVzaBgBIAEoCFIHcmVmcmVzaA==');

@$core.Deprecated('Use listMarketSourcesResponseDescriptor instead')
const ListMarketSourcesResponse$json = {
  '1': 'ListMarketSourcesResponse',
  '2': [
    {
      '1': 'sources',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MarketSourceInfo',
      '10': 'sources'
    },
  ],
};

/// Descriptor for `ListMarketSourcesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMarketSourcesResponseDescriptor =
    $convert.base64Decode(
        'ChlMaXN0TWFya2V0U291cmNlc1Jlc3BvbnNlEjoKB3NvdXJjZXMYASADKAsyIC52ZXJkb3IuY2'
        '9yZS52MS5NYXJrZXRTb3VyY2VJbmZvUgdzb3VyY2Vz');

@$core.Deprecated('Use upsertMarketSourceRequestDescriptor instead')
const UpsertMarketSourceRequest$json = {
  '1': 'UpsertMarketSourceRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'url', '3': 4, '4': 1, '5': 9, '10': 'url'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'pinned_pubkeys', '3': 6, '4': 3, '5': 9, '10': 'pinnedPubkeys'},
    {'1': 'auth_token', '3': 7, '4': 1, '5': 9, '10': 'authToken'},
    {'1': 'clear_auth', '3': 8, '4': 1, '5': 8, '10': 'clearAuth'},
    {'1': 'scope', '3': 9, '4': 1, '5': 9, '10': 'scope'},
  ],
};

/// Descriptor for `UpsertMarketSourceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertMarketSourceRequestDescriptor = $convert.base64Decode(
    'ChlVcHNlcnRNYXJrZXRTb3VyY2VSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgAS'
    'gJUgRuYW1lEhIKBGtpbmQYAyABKAlSBGtpbmQSEAoDdXJsGAQgASgJUgN1cmwSGAoHZW5hYmxl'
    'ZBgFIAEoCFIHZW5hYmxlZBIlCg5waW5uZWRfcHVia2V5cxgGIAMoCVINcGlubmVkUHVia2V5cx'
    'IdCgphdXRoX3Rva2VuGAcgASgJUglhdXRoVG9rZW4SHQoKY2xlYXJfYXV0aBgIIAEoCFIJY2xl'
    'YXJBdXRoEhQKBXNjb3BlGAkgASgJUgVzY29wZQ==');

@$core.Deprecated('Use upsertMarketSourceResponseDescriptor instead')
const UpsertMarketSourceResponse$json = {
  '1': 'UpsertMarketSourceResponse',
  '2': [
    {
      '1': 'source',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketSourceInfo',
      '10': 'source'
    },
  ],
};

/// Descriptor for `UpsertMarketSourceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertMarketSourceResponseDescriptor =
    $convert.base64Decode(
        'ChpVcHNlcnRNYXJrZXRTb3VyY2VSZXNwb25zZRI4CgZzb3VyY2UYASABKAsyIC52ZXJkb3IuY2'
        '9yZS52MS5NYXJrZXRTb3VyY2VJbmZvUgZzb3VyY2U=');

@$core.Deprecated('Use removeMarketSourceRequestDescriptor instead')
const RemoveMarketSourceRequest$json = {
  '1': 'RemoveMarketSourceRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `RemoveMarketSourceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMarketSourceRequestDescriptor =
    $convert.base64Decode(
        'ChlSZW1vdmVNYXJrZXRTb3VyY2VSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZA==');

@$core.Deprecated('Use removeMarketSourceResponseDescriptor instead')
const RemoveMarketSourceResponse$json = {
  '1': 'RemoveMarketSourceResponse',
  '2': [
    {'1': 'removed', '3': 1, '4': 1, '5': 8, '10': 'removed'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `RemoveMarketSourceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMarketSourceResponseDescriptor =
    $convert.base64Decode(
        'ChpSZW1vdmVNYXJrZXRTb3VyY2VSZXNwb25zZRIYCgdyZW1vdmVkGAEgASgIUgdyZW1vdmVkEg'
        '4KAmlkGAIgASgJUgJpZA==');

@$core.Deprecated('Use marketListingSummaryDescriptor instead')
const MarketListingSummary$json = {
  '1': 'MarketListingSummary',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
    {'1': 'section', '3': 3, '4': 1, '5': 9, '10': 'section'},
    {'1': 'kind', '3': 4, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'display_name', '3': 5, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'summary', '3': 6, '4': 1, '5': 9, '10': 'summary'},
    {'1': 'author', '3': 7, '4': 1, '5': 9, '10': 'author'},
    {'1': 'categories', '3': 8, '4': 3, '5': 9, '10': 'categories'},
    {'1': 'tags', '3': 9, '4': 3, '5': 9, '10': 'tags'},
    {'1': 'trust_tier', '3': 10, '4': 1, '5': 9, '10': 'trustTier'},
    {
      '1': 'verification_badge',
      '3': 11,
      '4': 1,
      '5': 9,
      '10': 'verificationBadge'
    },
    {'1': 'latest_version', '3': 12, '4': 1, '5': 9, '10': 'latestVersion'},
    {'1': 'icon_url', '3': 13, '4': 1, '5': 9, '10': 'iconUrl'},
    {'1': 'installed', '3': 14, '4': 1, '5': 8, '10': 'installed'},
    {
      '1': 'installed_plugin_id',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'installedPluginId'
    },
    {
      '1': 'installed_version',
      '3': 16,
      '4': 1,
      '5': 9,
      '10': 'installedVersion'
    },
    {'1': 'update_available', '3': 17, '4': 1, '5': 8, '10': 'updateAvailable'},
    {'1': 'yanked', '3': 18, '4': 1, '5': 8, '10': 'yanked'},
    {'1': 'compat_ok', '3': 19, '4': 1, '5': 8, '10': 'compatOk'},
    {'1': 'compat_note', '3': 20, '4': 1, '5': 9, '10': 'compatNote'},
    {'1': 'updated_at', '3': 21, '4': 1, '5': 9, '10': 'updatedAt'},
    {
      '1': 'quick_installable',
      '3': 22,
      '4': 1,
      '5': 8,
      '10': 'quickInstallable'
    },
    {'1': 'provides_summary', '3': 23, '4': 1, '5': 9, '10': 'providesSummary'},
    {'1': 'ecosystem', '3': 24, '4': 1, '5': 9, '10': 'ecosystem'},
    {'1': 'marketplace_name', '3': 25, '4': 1, '5': 9, '10': 'marketplaceName'},
    {'1': 'skill_count', '3': 26, '4': 1, '5': 13, '10': 'skillCount'},
    {'1': 'mcp_count', '3': 27, '4': 1, '5': 13, '10': 'mcpCount'},
    {'1': 'command_count', '3': 28, '4': 1, '5': 13, '10': 'commandCount'},
    {'1': 'agent_count', '3': 29, '4': 1, '5': 13, '10': 'agentCount'},
    {'1': 'hook_count', '3': 30, '4': 1, '5': 13, '10': 'hookCount'},
  ],
};

/// Descriptor for `MarketListingSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketListingSummaryDescriptor = $convert.base64Decode(
    'ChRNYXJrZXRMaXN0aW5nU3VtbWFyeRIbCglzb3VyY2VfaWQYASABKAlSCHNvdXJjZUlkEh0KCm'
    'xpc3RpbmdfaWQYAiABKAlSCWxpc3RpbmdJZBIYCgdzZWN0aW9uGAMgASgJUgdzZWN0aW9uEhIK'
    'BGtpbmQYBCABKAlSBGtpbmQSIQoMZGlzcGxheV9uYW1lGAUgASgJUgtkaXNwbGF5TmFtZRIYCg'
    'dzdW1tYXJ5GAYgASgJUgdzdW1tYXJ5EhYKBmF1dGhvchgHIAEoCVIGYXV0aG9yEh4KCmNhdGVn'
    'b3JpZXMYCCADKAlSCmNhdGVnb3JpZXMSEgoEdGFncxgJIAMoCVIEdGFncxIdCgp0cnVzdF90aW'
    'VyGAogASgJUgl0cnVzdFRpZXISLQoSdmVyaWZpY2F0aW9uX2JhZGdlGAsgASgJUhF2ZXJpZmlj'
    'YXRpb25CYWRnZRIlCg5sYXRlc3RfdmVyc2lvbhgMIAEoCVINbGF0ZXN0VmVyc2lvbhIZCghpY2'
    '9uX3VybBgNIAEoCVIHaWNvblVybBIcCglpbnN0YWxsZWQYDiABKAhSCWluc3RhbGxlZBIuChNp'
    'bnN0YWxsZWRfcGx1Z2luX2lkGA8gASgJUhFpbnN0YWxsZWRQbHVnaW5JZBIrChFpbnN0YWxsZW'
    'RfdmVyc2lvbhgQIAEoCVIQaW5zdGFsbGVkVmVyc2lvbhIpChB1cGRhdGVfYXZhaWxhYmxlGBEg'
    'ASgIUg91cGRhdGVBdmFpbGFibGUSFgoGeWFua2VkGBIgASgIUgZ5YW5rZWQSGwoJY29tcGF0X2'
    '9rGBMgASgIUghjb21wYXRPaxIfCgtjb21wYXRfbm90ZRgUIAEoCVIKY29tcGF0Tm90ZRIdCgp1'
    'cGRhdGVkX2F0GBUgASgJUgl1cGRhdGVkQXQSKwoRcXVpY2tfaW5zdGFsbGFibGUYFiABKAhSEH'
    'F1aWNrSW5zdGFsbGFibGUSKQoQcHJvdmlkZXNfc3VtbWFyeRgXIAEoCVIPcHJvdmlkZXNTdW1t'
    'YXJ5EhwKCWVjb3N5c3RlbRgYIAEoCVIJZWNvc3lzdGVtEikKEG1hcmtldHBsYWNlX25hbWUYGS'
    'ABKAlSD21hcmtldHBsYWNlTmFtZRIfCgtza2lsbF9jb3VudBgaIAEoDVIKc2tpbGxDb3VudBIb'
    'CgltY3BfY291bnQYGyABKA1SCG1jcENvdW50EiMKDWNvbW1hbmRfY291bnQYHCABKA1SDGNvbW'
    '1hbmRDb3VudBIfCgthZ2VudF9jb3VudBgdIAEoDVIKYWdlbnRDb3VudBIdCgpob29rX2NvdW50'
    'GB4gASgNUglob29rQ291bnQ=');

@$core.Deprecated('Use marketArtifactSpecDescriptor instead')
const MarketArtifactSpec$json = {
  '1': 'MarketArtifactSpec',
  '2': [
    {'1': 'target', '3': 1, '4': 1, '5': 9, '10': 'target'},
    {'1': 'format', '3': 2, '4': 1, '5': 9, '10': 'format'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
    {'1': 'sha256', '3': 4, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'size_bytes', '3': 5, '4': 1, '5': 4, '10': 'sizeBytes'},
    {'1': 'mirror_url', '3': 6, '4': 1, '5': 9, '10': 'mirrorUrl'},
  ],
};

/// Descriptor for `MarketArtifactSpec`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketArtifactSpecDescriptor = $convert.base64Decode(
    'ChJNYXJrZXRBcnRpZmFjdFNwZWMSFgoGdGFyZ2V0GAEgASgJUgZ0YXJnZXQSFgoGZm9ybWF0GA'
    'IgASgJUgZmb3JtYXQSEAoDdXJsGAMgASgJUgN1cmwSFgoGc2hhMjU2GAQgASgJUgZzaGEyNTYS'
    'HQoKc2l6ZV9ieXRlcxgFIAEoBFIJc2l6ZUJ5dGVzEh0KCm1pcnJvcl91cmwYBiABKAlSCW1pcn'
    'JvclVybA==');

@$core.Deprecated('Use marketVersionSpecDescriptor instead')
const MarketVersionSpec$json = {
  '1': 'MarketVersionSpec',
  '2': [
    {'1': 'version', '3': 1, '4': 1, '5': 9, '10': 'version'},
    {'1': 'published_at', '3': 2, '4': 1, '5': 9, '10': 'publishedAt'},
    {'1': 'release_notes', '3': 3, '4': 1, '5': 9, '10': 'releaseNotes'},
    {'1': 'status', '3': 4, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'min_daemon_version',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'minDaemonVersion'
    },
    {
      '1': 'min_plugin_protocol',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'minPluginProtocol'
    },
    {
      '1': 'artifacts',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MarketArtifactSpec',
      '10': 'artifacts'
    },
  ],
};

/// Descriptor for `MarketVersionSpec`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketVersionSpecDescriptor = $convert.base64Decode(
    'ChFNYXJrZXRWZXJzaW9uU3BlYxIYCgd2ZXJzaW9uGAEgASgJUgd2ZXJzaW9uEiEKDHB1Ymxpc2'
    'hlZF9hdBgCIAEoCVILcHVibGlzaGVkQXQSIwoNcmVsZWFzZV9ub3RlcxgDIAEoCVIMcmVsZWFz'
    'ZU5vdGVzEhYKBnN0YXR1cxgEIAEoCVIGc3RhdHVzEiwKEm1pbl9kYWVtb25fdmVyc2lvbhgFIA'
    'EoCVIQbWluRGFlbW9uVmVyc2lvbhIuChNtaW5fcGx1Z2luX3Byb3RvY29sGAYgASgNUhFtaW5Q'
    'bHVnaW5Qcm90b2NvbBJACglhcnRpZmFjdHMYByADKAsyIi52ZXJkb3IuY29yZS52MS5NYXJrZX'
    'RBcnRpZmFjdFNwZWNSCWFydGlmYWN0cw==');

@$core.Deprecated('Use marketListingDetailDescriptor instead')
const MarketListingDetail$json = {
  '1': 'MarketListingDetail',
  '2': [
    {
      '1': 'summary',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketListingSummary',
      '10': 'summary'
    },
    {
      '1': 'overview_markdown',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'overviewMarkdown'
    },
    {'1': 'license', '3': 3, '4': 1, '5': 9, '10': 'license'},
    {'1': 'homepage', '3': 4, '4': 1, '5': 9, '10': 'homepage'},
    {'1': 'repository', '3': 5, '4': 1, '5': 9, '10': 'repository'},
    {
      '1': 'abilities_provides',
      '3': 6,
      '4': 3,
      '5': 9,
      '10': 'abilitiesProvides'
    },
    {'1': 'abilities_uses', '3': 7, '4': 3, '5': 9, '10': 'abilitiesUses'},
    {'1': 'permissions', '3': 8, '4': 3, '5': 9, '10': 'permissions'},
    {
      '1': 'versions',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MarketVersionSpec',
      '10': 'versions'
    },
    {
      '1': 'mcp_servers',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalMcpServerPreview',
      '10': 'mcpServers'
    },
    {
      '1': 'env_requirements',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ImportEnvRequirement',
      '10': 'envRequirements'
    },
    {
      '1': 'advisory_severity',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'advisorySeverity'
    },
    {'1': 'advisory_reason', '3': 13, '4': 1, '5': 9, '10': 'advisoryReason'},
    {
      '1': 'bundle_components',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBundleComponent',
      '10': 'bundleComponents'
    },
    {'1': 'ecosystem', '3': 15, '4': 1, '5': 9, '10': 'ecosystem'},
    {'1': 'marketplace_name', '3': 16, '4': 1, '5': 9, '10': 'marketplaceName'},
  ],
};

/// Descriptor for `MarketListingDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketListingDetailDescriptor = $convert.base64Decode(
    'ChNNYXJrZXRMaXN0aW5nRGV0YWlsEj4KB3N1bW1hcnkYASABKAsyJC52ZXJkb3IuY29yZS52MS'
    '5NYXJrZXRMaXN0aW5nU3VtbWFyeVIHc3VtbWFyeRIrChFvdmVydmlld19tYXJrZG93bhgCIAEo'
    'CVIQb3ZlcnZpZXdNYXJrZG93bhIYCgdsaWNlbnNlGAMgASgJUgdsaWNlbnNlEhoKCGhvbWVwYW'
    'dlGAQgASgJUghob21lcGFnZRIeCgpyZXBvc2l0b3J5GAUgASgJUgpyZXBvc2l0b3J5Ei0KEmFi'
    'aWxpdGllc19wcm92aWRlcxgGIAMoCVIRYWJpbGl0aWVzUHJvdmlkZXMSJQoOYWJpbGl0aWVzX3'
    'VzZXMYByADKAlSDWFiaWxpdGllc1VzZXMSIAoLcGVybWlzc2lvbnMYCCADKAlSC3Blcm1pc3Np'
    'b25zEj0KCHZlcnNpb25zGAkgAygLMiEudmVyZG9yLmNvcmUudjEuTWFya2V0VmVyc2lvblNwZW'
    'NSCHZlcnNpb25zEkkKC21jcF9zZXJ2ZXJzGAogAygLMigudmVyZG9yLmNvcmUudjEuRXh0ZXJu'
    'YWxNY3BTZXJ2ZXJQcmV2aWV3UgptY3BTZXJ2ZXJzEk8KEGVudl9yZXF1aXJlbWVudHMYCyADKA'
    'syJC52ZXJkb3IuY29yZS52MS5JbXBvcnRFbnZSZXF1aXJlbWVudFIPZW52UmVxdWlyZW1lbnRz'
    'EisKEWFkdmlzb3J5X3NldmVyaXR5GAwgASgJUhBhZHZpc29yeVNldmVyaXR5EicKD2Fkdmlzb3'
    'J5X3JlYXNvbhgNIAEoCVIOYWR2aXNvcnlSZWFzb24SUgoRYnVuZGxlX2NvbXBvbmVudHMYDiAD'
    'KAsyJS52ZXJkb3IuY29yZS52MS5QbHVnaW5CdW5kbGVDb21wb25lbnRSEGJ1bmRsZUNvbXBvbm'
    'VudHMSHAoJZWNvc3lzdGVtGA8gASgJUgllY29zeXN0ZW0SKQoQbWFya2V0cGxhY2VfbmFtZRgQ'
    'IAEoCVIPbWFya2V0cGxhY2VOYW1l');

@$core.Deprecated('Use searchMarketRequestDescriptor instead')
const SearchMarketRequest$json = {
  '1': 'SearchMarketRequest',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'section', '3': 2, '4': 1, '5': 9, '10': 'section'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'trust_tier', '3': 4, '4': 1, '5': 9, '10': 'trustTier'},
    {
      '1': 'verification_badge',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'verificationBadge'
    },
    {'1': 'category', '3': 6, '4': 1, '5': 9, '10': 'category'},
    {'1': 'query', '3': 7, '4': 1, '5': 9, '10': 'query'},
    {'1': 'sort', '3': 8, '4': 1, '5': 9, '10': 'sort'},
    {'1': 'cursor', '3': 9, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'limit', '3': 10, '4': 1, '5': 13, '10': 'limit'},
  ],
};

/// Descriptor for `SearchMarketRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchMarketRequestDescriptor = $convert.base64Decode(
    'ChNTZWFyY2hNYXJrZXRSZXF1ZXN0EhsKCXNvdXJjZV9pZBgBIAEoCVIIc291cmNlSWQSGAoHc2'
    'VjdGlvbhgCIAEoCVIHc2VjdGlvbhISCgRraW5kGAMgASgJUgRraW5kEh0KCnRydXN0X3RpZXIY'
    'BCABKAlSCXRydXN0VGllchItChJ2ZXJpZmljYXRpb25fYmFkZ2UYBSABKAlSEXZlcmlmaWNhdG'
    'lvbkJhZGdlEhoKCGNhdGVnb3J5GAYgASgJUghjYXRlZ29yeRIUCgVxdWVyeRgHIAEoCVIFcXVl'
    'cnkSEgoEc29ydBgIIAEoCVIEc29ydBIWCgZjdXJzb3IYCSABKAlSBmN1cnNvchIUCgVsaW1pdB'
    'gKIAEoDVIFbGltaXQ=');

@$core.Deprecated('Use searchMarketResponseDescriptor instead')
const SearchMarketResponse$json = {
  '1': 'SearchMarketResponse',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MarketListingSummary',
      '10': 'items'
    },
    {'1': 'next_cursor', '3': 2, '4': 1, '5': 9, '10': 'nextCursor'},
    {'1': 'total_estimate', '3': 3, '4': 1, '5': 13, '10': 'totalEstimate'},
    {'1': 'warnings', '3': 4, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `SearchMarketResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchMarketResponseDescriptor = $convert.base64Decode(
    'ChRTZWFyY2hNYXJrZXRSZXNwb25zZRI6CgVpdGVtcxgBIAMoCzIkLnZlcmRvci5jb3JlLnYxLk'
    '1hcmtldExpc3RpbmdTdW1tYXJ5UgVpdGVtcxIfCgtuZXh0X2N1cnNvchgCIAEoCVIKbmV4dEN1'
    'cnNvchIlCg50b3RhbF9lc3RpbWF0ZRgDIAEoDVINdG90YWxFc3RpbWF0ZRIaCgh3YXJuaW5ncx'
    'gEIAMoCVIId2FybmluZ3M=');

@$core.Deprecated('Use getMarketItemRequestDescriptor instead')
const GetMarketItemRequest$json = {
  '1': 'GetMarketItemRequest',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
  ],
};

/// Descriptor for `GetMarketItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMarketItemRequestDescriptor = $convert.base64Decode(
    'ChRHZXRNYXJrZXRJdGVtUmVxdWVzdBIbCglzb3VyY2VfaWQYASABKAlSCHNvdXJjZUlkEh0KCm'
    'xpc3RpbmdfaWQYAiABKAlSCWxpc3RpbmdJZA==');

@$core.Deprecated('Use getMarketItemResponseDescriptor instead')
const GetMarketItemResponse$json = {
  '1': 'GetMarketItemResponse',
  '2': [
    {
      '1': 'item',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketListingDetail',
      '10': 'item'
    },
  ],
};

/// Descriptor for `GetMarketItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMarketItemResponseDescriptor = $convert.base64Decode(
    'ChVHZXRNYXJrZXRJdGVtUmVzcG9uc2USNwoEaXRlbRgBIAEoCzIjLnZlcmRvci5jb3JlLnYxLk'
    '1hcmtldExpc3RpbmdEZXRhaWxSBGl0ZW0=');

@$core.Deprecated('Use marketInspectionDescriptor instead')
const MarketInspection$json = {
  '1': 'MarketInspection',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
    {
      '1': 'suggested_plugin_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'suggestedPluginId'
    },
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'section', '3': 5, '4': 1, '5': 9, '10': 'section'},
    {'1': 'kind', '3': 6, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'version', '3': 7, '4': 1, '5': 9, '10': 'version'},
    {'1': 'trust_tier', '3': 8, '4': 1, '5': 9, '10': 'trustTier'},
    {
      '1': 'verification_badge',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'verificationBadge'
    },
    {
      '1': 'selected_artifact',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketArtifactSpec',
      '10': 'selectedArtifact'
    },
    {'1': 'permissions', '3': 11, '4': 3, '5': 9, '10': 'permissions'},
    {
      '1': 'abilities_provides',
      '3': 12,
      '4': 3,
      '5': 9,
      '10': 'abilitiesProvides'
    },
    {
      '1': 'env_requirements',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ImportEnvRequirement',
      '10': 'envRequirements'
    },
    {
      '1': 'mcp_servers',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalMcpServerPreview',
      '10': 'mcpServers'
    },
    {
      '1': 'requires_execution_approval',
      '3': 15,
      '4': 1,
      '5': 8,
      '10': 'requiresExecutionApproval'
    },
    {'1': 'compat_warnings', '3': 16, '4': 3, '5': 9, '10': 'compatWarnings'},
    {'1': 'id_conflict', '3': 17, '4': 1, '5': 8, '10': 'idConflict'},
    {
      '1': 'existing_plugin_id',
      '3': 18,
      '4': 1,
      '5': 9,
      '10': 'existingPluginId'
    },
    {
      '1': 'bundle_components',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginBundleComponent',
      '10': 'bundleComponents'
    },
    {'1': 'ecosystem', '3': 20, '4': 1, '5': 9, '10': 'ecosystem'},
  ],
};

/// Descriptor for `MarketInspection`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketInspectionDescriptor = $convert.base64Decode(
    'ChBNYXJrZXRJbnNwZWN0aW9uEhsKCXNvdXJjZV9pZBgBIAEoCVIIc291cmNlSWQSHQoKbGlzdG'
    'luZ19pZBgCIAEoCVIJbGlzdGluZ0lkEi4KE3N1Z2dlc3RlZF9wbHVnaW5faWQYAyABKAlSEXN1'
    'Z2dlc3RlZFBsdWdpbklkEiEKDGRpc3BsYXlfbmFtZRgEIAEoCVILZGlzcGxheU5hbWUSGAoHc2'
    'VjdGlvbhgFIAEoCVIHc2VjdGlvbhISCgRraW5kGAYgASgJUgRraW5kEhgKB3ZlcnNpb24YByAB'
    'KAlSB3ZlcnNpb24SHQoKdHJ1c3RfdGllchgIIAEoCVIJdHJ1c3RUaWVyEi0KEnZlcmlmaWNhdG'
    'lvbl9iYWRnZRgJIAEoCVIRdmVyaWZpY2F0aW9uQmFkZ2USTwoRc2VsZWN0ZWRfYXJ0aWZhY3QY'
    'CiABKAsyIi52ZXJkb3IuY29yZS52MS5NYXJrZXRBcnRpZmFjdFNwZWNSEHNlbGVjdGVkQXJ0aW'
    'ZhY3QSIAoLcGVybWlzc2lvbnMYCyADKAlSC3Blcm1pc3Npb25zEi0KEmFiaWxpdGllc19wcm92'
    'aWRlcxgMIAMoCVIRYWJpbGl0aWVzUHJvdmlkZXMSTwoQZW52X3JlcXVpcmVtZW50cxgNIAMoCz'
    'IkLnZlcmRvci5jb3JlLnYxLkltcG9ydEVudlJlcXVpcmVtZW50Ug9lbnZSZXF1aXJlbWVudHMS'
    'SQoLbWNwX3NlcnZlcnMYDiADKAsyKC52ZXJkb3IuY29yZS52MS5FeHRlcm5hbE1jcFNlcnZlcl'
    'ByZXZpZXdSCm1jcFNlcnZlcnMSPgobcmVxdWlyZXNfZXhlY3V0aW9uX2FwcHJvdmFsGA8gASgI'
    'UhlyZXF1aXJlc0V4ZWN1dGlvbkFwcHJvdmFsEicKD2NvbXBhdF93YXJuaW5ncxgQIAMoCVIOY2'
    '9tcGF0V2FybmluZ3MSHwoLaWRfY29uZmxpY3QYESABKAhSCmlkQ29uZmxpY3QSLAoSZXhpc3Rp'
    'bmdfcGx1Z2luX2lkGBIgASgJUhBleGlzdGluZ1BsdWdpbklkElIKEWJ1bmRsZV9jb21wb25lbn'
    'RzGBMgAygLMiUudmVyZG9yLmNvcmUudjEuUGx1Z2luQnVuZGxlQ29tcG9uZW50UhBidW5kbGVD'
    'b21wb25lbnRzEhwKCWVjb3N5c3RlbRgUIAEoCVIJZWNvc3lzdGVt');

@$core.Deprecated('Use inspectMarketItemRequestDescriptor instead')
const InspectMarketItemRequest$json = {
  '1': 'InspectMarketItemRequest',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
  ],
};

/// Descriptor for `InspectMarketItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectMarketItemRequestDescriptor = $convert.base64Decode(
    'ChhJbnNwZWN0TWFya2V0SXRlbVJlcXVlc3QSGwoJc291cmNlX2lkGAEgASgJUghzb3VyY2VJZB'
    'IdCgpsaXN0aW5nX2lkGAIgASgJUglsaXN0aW5nSWQSGAoHdmVyc2lvbhgDIAEoCVIHdmVyc2lv'
    'bg==');

@$core.Deprecated('Use inspectMarketItemResponseDescriptor instead')
const InspectMarketItemResponse$json = {
  '1': 'InspectMarketItemResponse',
  '2': [
    {
      '1': 'inspection',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketInspection',
      '10': 'inspection'
    },
  ],
};

/// Descriptor for `InspectMarketItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectMarketItemResponseDescriptor =
    $convert.base64Decode(
        'ChlJbnNwZWN0TWFya2V0SXRlbVJlc3BvbnNlEkAKCmluc3BlY3Rpb24YASABKAsyIC52ZXJkb3'
        'IuY29yZS52MS5NYXJrZXRJbnNwZWN0aW9uUgppbnNwZWN0aW9u');

@$core.Deprecated('Use installMarketItemRequestDescriptor instead')
const InstallMarketItemRequest$json = {
  '1': 'InstallMarketItemRequest',
  '2': [
    {'1': 'source_id', '3': 1, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 2, '4': 1, '5': 9, '10': 'listingId'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
    {'1': 'plugin_id', '3': 4, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'expected_sha256', '3': 5, '4': 1, '5': 9, '10': 'expectedSha256'},
    {
      '1': 'approved_permissions',
      '3': 6,
      '4': 3,
      '5': 9,
      '10': 'approvedPermissions'
    },
    {
      '1': 'approve_execution',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'approveExecution'
    },
    {
      '1': 'env_values',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.InstallMarketItemRequest.EnvValuesEntry',
      '10': 'envValues'
    },
    {
      '1': 'overwrite_existing',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'overwriteExisting'
    },
  ],
  '3': [InstallMarketItemRequest_EnvValuesEntry$json],
};

@$core.Deprecated('Use installMarketItemRequestDescriptor instead')
const InstallMarketItemRequest_EnvValuesEntry$json = {
  '1': 'EnvValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `InstallMarketItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installMarketItemRequestDescriptor = $convert.base64Decode(
    'ChhJbnN0YWxsTWFya2V0SXRlbVJlcXVlc3QSGwoJc291cmNlX2lkGAEgASgJUghzb3VyY2VJZB'
    'IdCgpsaXN0aW5nX2lkGAIgASgJUglsaXN0aW5nSWQSGAoHdmVyc2lvbhgDIAEoCVIHdmVyc2lv'
    'bhIbCglwbHVnaW5faWQYBCABKAlSCHBsdWdpbklkEicKD2V4cGVjdGVkX3NoYTI1NhgFIAEoCV'
    'IOZXhwZWN0ZWRTaGEyNTYSMQoUYXBwcm92ZWRfcGVybWlzc2lvbnMYBiADKAlSE2FwcHJvdmVk'
    'UGVybWlzc2lvbnMSKwoRYXBwcm92ZV9leGVjdXRpb24YByABKAhSEGFwcHJvdmVFeGVjdXRpb2'
    '4SVgoKZW52X3ZhbHVlcxgIIAMoCzI3LnZlcmRvci5jb3JlLnYxLkluc3RhbGxNYXJrZXRJdGVt'
    'UmVxdWVzdC5FbnZWYWx1ZXNFbnRyeVIJZW52VmFsdWVzEi0KEm92ZXJ3cml0ZV9leGlzdGluZx'
    'gJIAEoCFIRb3ZlcndyaXRlRXhpc3RpbmcaPAoORW52VmFsdWVzRW50cnkSEAoDa2V5GAEgASgJ'
    'UgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use installMarketItemResponseDescriptor instead')
const InstallMarketItemResponse$json = {
  '1': 'InstallMarketItemResponse',
  '2': [
    {
      '1': 'plugin',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginInfo',
      '10': 'plugin'
    },
    {
      '1': 'inspection',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketInspection',
      '10': 'inspection'
    },
  ],
};

/// Descriptor for `InstallMarketItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installMarketItemResponseDescriptor = $convert.base64Decode(
    'ChlJbnN0YWxsTWFya2V0SXRlbVJlc3BvbnNlEjIKBnBsdWdpbhgBIAEoCzIaLnZlcmRvci5jb3'
    'JlLnYxLlBsdWdpbkluZm9SBnBsdWdpbhJACgppbnNwZWN0aW9uGAIgASgLMiAudmVyZG9yLmNv'
    'cmUudjEuTWFya2V0SW5zcGVjdGlvblIKaW5zcGVjdGlvbg==');

@$core.Deprecated('Use marketUpdateEntryDescriptor instead')
const MarketUpdateEntry$json = {
  '1': 'MarketUpdateEntry',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'source_id', '3': 2, '4': 1, '5': 9, '10': 'sourceId'},
    {'1': 'listing_id', '3': 3, '4': 1, '5': 9, '10': 'listingId'},
    {
      '1': 'installed_version',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'installedVersion'
    },
    {'1': 'latest_version', '3': 5, '4': 1, '5': 9, '10': 'latestVersion'},
    {'1': 'update_available', '3': 6, '4': 1, '5': 8, '10': 'updateAvailable'},
    {'1': 'yanked', '3': 7, '4': 1, '5': 8, '10': 'yanked'},
    {
      '1': 'advisory_severity',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'advisorySeverity'
    },
    {'1': 'advisory_reason', '3': 9, '4': 1, '5': 9, '10': 'advisoryReason'},
  ],
};

/// Descriptor for `MarketUpdateEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketUpdateEntryDescriptor = $convert.base64Decode(
    'ChFNYXJrZXRVcGRhdGVFbnRyeRIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEhsKCXNvdX'
    'JjZV9pZBgCIAEoCVIIc291cmNlSWQSHQoKbGlzdGluZ19pZBgDIAEoCVIJbGlzdGluZ0lkEisK'
    'EWluc3RhbGxlZF92ZXJzaW9uGAQgASgJUhBpbnN0YWxsZWRWZXJzaW9uEiUKDmxhdGVzdF92ZX'
    'JzaW9uGAUgASgJUg1sYXRlc3RWZXJzaW9uEikKEHVwZGF0ZV9hdmFpbGFibGUYBiABKAhSD3Vw'
    'ZGF0ZUF2YWlsYWJsZRIWCgZ5YW5rZWQYByABKAhSBnlhbmtlZBIrChFhZHZpc29yeV9zZXZlcm'
    'l0eRgIIAEoCVIQYWR2aXNvcnlTZXZlcml0eRInCg9hZHZpc29yeV9yZWFzb24YCSABKAlSDmFk'
    'dmlzb3J5UmVhc29u');

@$core.Deprecated('Use checkMarketUpdatesRequestDescriptor instead')
const CheckMarketUpdatesRequest$json = {
  '1': 'CheckMarketUpdatesRequest',
  '2': [
    {'1': 'plugin_ids', '3': 1, '4': 3, '5': 9, '10': 'pluginIds'},
  ],
};

/// Descriptor for `CheckMarketUpdatesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkMarketUpdatesRequestDescriptor =
    $convert.base64Decode(
        'ChlDaGVja01hcmtldFVwZGF0ZXNSZXF1ZXN0Eh0KCnBsdWdpbl9pZHMYASADKAlSCXBsdWdpbk'
        'lkcw==');

@$core.Deprecated('Use checkMarketUpdatesResponseDescriptor instead')
const CheckMarketUpdatesResponse$json = {
  '1': 'CheckMarketUpdatesResponse',
  '2': [
    {
      '1': 'updates',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MarketUpdateEntry',
      '10': 'updates'
    },
    {'1': 'warnings', '3': 2, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `CheckMarketUpdatesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkMarketUpdatesResponseDescriptor =
    $convert.base64Decode(
        'ChpDaGVja01hcmtldFVwZGF0ZXNSZXNwb25zZRI7Cgd1cGRhdGVzGAEgAygLMiEudmVyZG9yLm'
        'NvcmUudjEuTWFya2V0VXBkYXRlRW50cnlSB3VwZGF0ZXMSGgoId2FybmluZ3MYAiADKAlSCHdh'
        'cm5pbmdz');

@$core.Deprecated('Use pluginActionApprovalInfoDescriptor instead')
const PluginActionApprovalInfo$json = {
  '1': 'PluginActionApprovalInfo',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'plugin_id', '3': 2, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'plugin_display_name',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'action_kind', '3': 4, '4': 1, '5': 9, '10': 'actionKind'},
    {'1': 'target_summary', '3': 5, '4': 1, '5': 9, '10': 'targetSummary'},
    {'1': 'preview_diff', '3': 6, '4': 1, '5': 9, '10': 'previewDiff'},
    {'1': 'content_sha256', '3': 7, '4': 1, '5': 9, '10': 'contentSha256'},
    {'1': 'reason', '3': 8, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'project_id', '3': 9, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 10, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'mount_id', '3': 11, '4': 1, '5': 9, '10': 'mountId'},
    {
      '1': 'state',
      '3': 12,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginActionApprovalState',
      '10': 'state'
    },
    {'1': 'created_unix_ms', '3': 13, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'expires_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'expiresUnixMs'},
    {'1': 'resolved_unix_ms', '3': 15, '4': 1, '5': 3, '10': 'resolvedUnixMs'},
  ],
};

/// Descriptor for `PluginActionApprovalInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginActionApprovalInfoDescriptor = $convert.base64Decode(
    'ChhQbHVnaW5BY3Rpb25BcHByb3ZhbEluZm8SHwoLYXBwcm92YWxfaWQYASABKAlSCmFwcHJvdm'
    'FsSWQSGwoJcGx1Z2luX2lkGAIgASgJUghwbHVnaW5JZBIuChNwbHVnaW5fZGlzcGxheV9uYW1l'
    'GAMgASgJUhFwbHVnaW5EaXNwbGF5TmFtZRIfCgthY3Rpb25fa2luZBgEIAEoCVIKYWN0aW9uS2'
    'luZBIlCg50YXJnZXRfc3VtbWFyeRgFIAEoCVINdGFyZ2V0U3VtbWFyeRIhCgxwcmV2aWV3X2Rp'
    'ZmYYBiABKAlSC3ByZXZpZXdEaWZmEiUKDmNvbnRlbnRfc2hhMjU2GAcgASgJUg1jb250ZW50U2'
    'hhMjU2EhYKBnJlYXNvbhgIIAEoCVIGcmVhc29uEh0KCnByb2plY3RfaWQYCSABKAlSCXByb2pl'
    'Y3RJZBIdCgpzZXNzaW9uX2lkGAogASgJUglzZXNzaW9uSWQSGQoIbW91bnRfaWQYCyABKAlSB2'
    '1vdW50SWQSPwoFc3RhdGUYDCABKA4yKS52ZXJkb3IuY29yZS52MS5QbHVnaW5BY3Rpb25BcHBy'
    'b3ZhbFN0YXRlUgVzdGF0ZRImCg9jcmVhdGVkX3VuaXhfbXMYDSABKANSDWNyZWF0ZWRVbml4TX'
    'MSJgoPZXhwaXJlc191bml4X21zGA4gASgDUg1leHBpcmVzVW5peE1zEigKEHJlc29sdmVkX3Vu'
    'aXhfbXMYDyABKANSDnJlc29sdmVkVW5peE1z');

@$core.Deprecated('Use listPendingPluginApprovalsRequestDescriptor instead')
const ListPendingPluginApprovalsRequest$json = {
  '1': 'ListPendingPluginApprovalsRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'plugin_id', '3': 2, '4': 1, '5': 9, '10': 'pluginId'},
  ],
};

/// Descriptor for `ListPendingPluginApprovalsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPendingPluginApprovalsRequestDescriptor =
    $convert.base64Decode(
        'CiFMaXN0UGVuZGluZ1BsdWdpbkFwcHJvdmFsc1JlcXVlc3QSHQoKcHJvamVjdF9pZBgBIAEoCV'
        'IJcHJvamVjdElkEhsKCXBsdWdpbl9pZBgCIAEoCVIIcGx1Z2luSWQ=');

@$core.Deprecated('Use listPendingPluginApprovalsResponseDescriptor instead')
const ListPendingPluginApprovalsResponse$json = {
  '1': 'ListPendingPluginApprovalsResponse',
  '2': [
    {
      '1': 'approvals',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginActionApprovalInfo',
      '10': 'approvals'
    },
  ],
};

/// Descriptor for `ListPendingPluginApprovalsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPendingPluginApprovalsResponseDescriptor =
    $convert.base64Decode(
        'CiJMaXN0UGVuZGluZ1BsdWdpbkFwcHJvdmFsc1Jlc3BvbnNlEkYKCWFwcHJvdmFscxgBIAMoCz'
        'IoLnZlcmRvci5jb3JlLnYxLlBsdWdpbkFjdGlvbkFwcHJvdmFsSW5mb1IJYXBwcm92YWxz');

@$core.Deprecated('Use resolvePluginApprovalRequestDescriptor instead')
const ResolvePluginApprovalRequest$json = {
  '1': 'ResolvePluginApprovalRequest',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'approve', '3': 2, '4': 1, '5': 8, '10': 'approve'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `ResolvePluginApprovalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvePluginApprovalRequestDescriptor =
    $convert.base64Decode(
        'ChxSZXNvbHZlUGx1Z2luQXBwcm92YWxSZXF1ZXN0Eh8KC2FwcHJvdmFsX2lkGAEgASgJUgphcH'
        'Byb3ZhbElkEhgKB2FwcHJvdmUYAiABKAhSB2FwcHJvdmUSFgoGcmVhc29uGAMgASgJUgZyZWFz'
        'b24=');

@$core.Deprecated('Use resolvePluginApprovalResponseDescriptor instead')
const ResolvePluginApprovalResponse$json = {
  '1': 'ResolvePluginApprovalResponse',
  '2': [
    {
      '1': 'approval',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginActionApprovalInfo',
      '10': 'approval'
    },
  ],
};

/// Descriptor for `ResolvePluginApprovalResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvePluginApprovalResponseDescriptor =
    $convert.base64Decode(
        'Ch1SZXNvbHZlUGx1Z2luQXBwcm92YWxSZXNwb25zZRJECghhcHByb3ZhbBgBIAEoCzIoLnZlcm'
        'Rvci5jb3JlLnYxLlBsdWdpbkFjdGlvbkFwcHJvdmFsSW5mb1IIYXBwcm92YWw=');

@$core.Deprecated('Use pluginSlashCommandDescriptorDescriptor instead')
const PluginSlashCommandDescriptor$json = {
  '1': 'PluginSlashCommandDescriptor',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'plugin_display_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'qualified_command',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'qualifiedCommand'
    },
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
    {'1': 'argument_hint', '3': 6, '4': 1, '5': 9, '10': 'argumentHint'},
  ],
};

/// Descriptor for `PluginSlashCommandDescriptor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginSlashCommandDescriptorDescriptor = $convert.base64Decode(
    'ChxQbHVnaW5TbGFzaENvbW1hbmREZXNjcmlwdG9yEhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2'
    'luSWQSLgoTcGx1Z2luX2Rpc3BsYXlfbmFtZRgCIAEoCVIRcGx1Z2luRGlzcGxheU5hbWUSEgoE'
    'bmFtZRgDIAEoCVIEbmFtZRIrChFxdWFsaWZpZWRfY29tbWFuZBgEIAEoCVIQcXVhbGlmaWVkQ2'
    '9tbWFuZBIgCgtkZXNjcmlwdGlvbhgFIAEoCVILZGVzY3JpcHRpb24SIwoNYXJndW1lbnRfaGlu'
    'dBgGIAEoCVIMYXJndW1lbnRIaW50');

@$core.Deprecated('Use listPluginSlashCommandsRequestDescriptor instead')
const ListPluginSlashCommandsRequest$json = {
  '1': 'ListPluginSlashCommandsRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `ListPluginSlashCommandsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginSlashCommandsRequestDescriptor =
    $convert.base64Decode(
        'Ch5MaXN0UGx1Z2luU2xhc2hDb21tYW5kc1JlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKA'
        'lSDXdvcmtzcGFjZVJvb3QSHQoKcHJvamVjdF9pZBgCIAEoCVIJcHJvamVjdElkEh0KCnNlc3Np'
        'b25faWQYAyABKAlSCXNlc3Npb25JZA==');

@$core.Deprecated('Use listPluginSlashCommandsResponseDescriptor instead')
const ListPluginSlashCommandsResponse$json = {
  '1': 'ListPluginSlashCommandsResponse',
  '2': [
    {
      '1': 'commands',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginSlashCommandDescriptor',
      '10': 'commands'
    },
  ],
};

/// Descriptor for `ListPluginSlashCommandsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginSlashCommandsResponseDescriptor =
    $convert.base64Decode(
        'Ch9MaXN0UGx1Z2luU2xhc2hDb21tYW5kc1Jlc3BvbnNlEkgKCGNvbW1hbmRzGAEgAygLMiwudm'
        'VyZG9yLmNvcmUudjEuUGx1Z2luU2xhc2hDb21tYW5kRGVzY3JpcHRvclIIY29tbWFuZHM=');

@$core.Deprecated('Use invokePluginSlashCommandRequestDescriptor instead')
const InvokePluginSlashCommandRequest$json = {
  '1': 'InvokePluginSlashCommandRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 4, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'command', '3': 5, '4': 1, '5': 9, '10': 'command'},
    {'1': 'arguments', '3': 6, '4': 1, '5': 9, '10': 'arguments'},
  ],
};

/// Descriptor for `InvokePluginSlashCommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invokePluginSlashCommandRequestDescriptor = $convert.base64Decode(
    'Ch9JbnZva2VQbHVnaW5TbGFzaENvbW1hbmRSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcG'
    'x1Z2luSWQSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKcHJvamVj'
    'dF9pZBgDIAEoCVIJcHJvamVjdElkEh0KCnNlc3Npb25faWQYBCABKAlSCXNlc3Npb25JZBIYCg'
    'djb21tYW5kGAUgASgJUgdjb21tYW5kEhwKCWFyZ3VtZW50cxgGIAEoCVIJYXJndW1lbnRz');

@$core.Deprecated('Use invokePluginSlashCommandResponseDescriptor instead')
const InvokePluginSlashCommandResponse$json = {
  '1': 'InvokePluginSlashCommandResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'output_markdown', '3': 2, '4': 1, '5': 9, '10': 'outputMarkdown'},
    {'1': 'compose_quote', '3': 3, '4': 1, '5': 9, '10': 'composeQuote'},
    {'1': 'error_message', '3': 4, '4': 1, '5': 9, '10': 'errorMessage'},
    {'1': 'error_reason', '3': 5, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 6,
      '4': 3,
      '5': 11,
      '6':
          '.verdor.core.v1.InvokePluginSlashCommandResponse.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [InvokePluginSlashCommandResponse_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use invokePluginSlashCommandResponseDescriptor instead')
const InvokePluginSlashCommandResponse_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `InvokePluginSlashCommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invokePluginSlashCommandResponseDescriptor = $convert.base64Decode(
    'CiBJbnZva2VQbHVnaW5TbGFzaENvbW1hbmRSZXNwb25zZRIOCgJvaxgBIAEoCFICb2sSJwoPb3'
    'V0cHV0X21hcmtkb3duGAIgASgJUg5vdXRwdXRNYXJrZG93bhIjCg1jb21wb3NlX3F1b3RlGAMg'
    'ASgJUgxjb21wb3NlUXVvdGUSIwoNZXJyb3JfbWVzc2FnZRgEIAEoCVIMZXJyb3JNZXNzYWdlEi'
    'EKDGVycm9yX3JlYXNvbhgFIAEoCVILZXJyb3JSZWFzb24SagoOZXJyb3JfbWV0YWRhdGEYBiAD'
    'KAsyQy52ZXJkb3IuY29yZS52MS5JbnZva2VQbHVnaW5TbGFzaENvbW1hbmRSZXNwb25zZS5Fcn'
    'Jvck1ldGFkYXRhRW50cnlSDWVycm9yTWV0YWRhdGEaQAoSRXJyb3JNZXRhZGF0YUVudHJ5EhAK'
    'A2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use pluginMentionCandidateItemDescriptor instead')
const PluginMentionCandidateItem$json = {
  '1': 'PluginMentionCandidateItem',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'plugin_display_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'id', '3': 3, '4': 1, '5': 9, '10': 'id'},
    {'1': 'label', '3': 4, '4': 1, '5': 9, '10': 'label'},
    {'1': 'subtitle', '3': 5, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'insert_token', '3': 6, '4': 1, '5': 9, '10': 'insertToken'},
    {'1': 'icon', '3': 7, '4': 1, '5': 9, '10': 'icon'},
  ],
};

/// Descriptor for `PluginMentionCandidateItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginMentionCandidateItemDescriptor = $convert.base64Decode(
    'ChpQbHVnaW5NZW50aW9uQ2FuZGlkYXRlSXRlbRIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbk'
    'lkEi4KE3BsdWdpbl9kaXNwbGF5X25hbWUYAiABKAlSEXBsdWdpbkRpc3BsYXlOYW1lEg4KAmlk'
    'GAMgASgJUgJpZBIUCgVsYWJlbBgEIAEoCVIFbGFiZWwSGgoIc3VidGl0bGUYBSABKAlSCHN1Yn'
    'RpdGxlEiEKDGluc2VydF90b2tlbhgGIAEoCVILaW5zZXJ0VG9rZW4SEgoEaWNvbhgHIAEoCVIE'
    'aWNvbg==');

@$core.Deprecated('Use completePluginMentionRequestDescriptor instead')
const CompletePluginMentionRequest$json = {
  '1': 'CompletePluginMentionRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'query', '3': 4, '4': 1, '5': 9, '10': 'query'},
    {'1': 'limit', '3': 5, '4': 1, '5': 13, '10': 'limit'},
  ],
};

/// Descriptor for `CompletePluginMentionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completePluginMentionRequestDescriptor = $convert.base64Decode(
    'ChxDb21wbGV0ZVBsdWdpbk1lbnRpb25SZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg'
    '13b3Jrc3BhY2VSb290Eh0KCnByb2plY3RfaWQYAiABKAlSCXByb2plY3RJZBIdCgpzZXNzaW9u'
    'X2lkGAMgASgJUglzZXNzaW9uSWQSFAoFcXVlcnkYBCABKAlSBXF1ZXJ5EhQKBWxpbWl0GAUgAS'
    'gNUgVsaW1pdA==');

@$core.Deprecated('Use completePluginMentionResponseDescriptor instead')
const CompletePluginMentionResponse$json = {
  '1': 'CompletePluginMentionResponse',
  '2': [
    {
      '1': 'candidates',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginMentionCandidateItem',
      '10': 'candidates'
    },
  ],
};

/// Descriptor for `CompletePluginMentionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completePluginMentionResponseDescriptor =
    $convert.base64Decode(
        'Ch1Db21wbGV0ZVBsdWdpbk1lbnRpb25SZXNwb25zZRJKCgpjYW5kaWRhdGVzGAEgAygLMioudm'
        'VyZG9yLmNvcmUudjEuUGx1Z2luTWVudGlvbkNhbmRpZGF0ZUl0ZW1SCmNhbmRpZGF0ZXM=');

@$core.Deprecated('Use resolvePluginMentionRequestDescriptor instead')
const ResolvePluginMentionRequest$json = {
  '1': 'ResolvePluginMentionRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 4, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'mention_id', '3': 5, '4': 1, '5': 9, '10': 'mentionId'},
    {'1': 'insert_token', '3': 6, '4': 1, '5': 9, '10': 'insertToken'},
  ],
};

/// Descriptor for `ResolvePluginMentionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvePluginMentionRequestDescriptor = $convert.base64Decode(
    'ChtSZXNvbHZlUGx1Z2luTWVudGlvblJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW'
    '5JZBIlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIdCgpwcm9qZWN0X2lk'
    'GAMgASgJUglwcm9qZWN0SWQSHQoKc2Vzc2lvbl9pZBgEIAEoCVIJc2Vzc2lvbklkEh0KCm1lbn'
    'Rpb25faWQYBSABKAlSCW1lbnRpb25JZBIhCgxpbnNlcnRfdG9rZW4YBiABKAlSC2luc2VydFRv'
    'a2Vu');

@$core.Deprecated('Use resolvePluginMentionResponseDescriptor instead')
const ResolvePluginMentionResponse$json = {
  '1': 'ResolvePluginMentionResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'preview_markdown', '3': 3, '4': 1, '5': 9, '10': 'previewMarkdown'},
    {'1': 'resolved_context', '3': 4, '4': 1, '5': 9, '10': 'resolvedContext'},
    {'1': 'error_message', '3': 5, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `ResolvePluginMentionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvePluginMentionResponseDescriptor = $convert.base64Decode(
    'ChxSZXNvbHZlUGx1Z2luTWVudGlvblJlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxIUCgV0aXRsZR'
    'gCIAEoCVIFdGl0bGUSKQoQcHJldmlld19tYXJrZG93bhgDIAEoCVIPcHJldmlld01hcmtkb3du'
    'EikKEHJlc29sdmVkX2NvbnRleHQYBCABKAlSD3Jlc29sdmVkQ29udGV4dBIjCg1lcnJvcl9tZX'
    'NzYWdlGAUgASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use suggestPluginCommitMessageRequestDescriptor instead')
const SuggestPluginCommitMessageRequest$json = {
  '1': 'SuggestPluginCommitMessageRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'mount_id', '3': 4, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'locale', '3': 5, '4': 1, '5': 9, '10': 'locale'},
  ],
};

/// Descriptor for `SuggestPluginCommitMessageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestPluginCommitMessageRequestDescriptor =
    $convert.base64Decode(
        'CiFTdWdnZXN0UGx1Z2luQ29tbWl0TWVzc2FnZVJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUg'
        'hwbHVnaW5JZBIlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIdCgpwcm9q'
        'ZWN0X2lkGAMgASgJUglwcm9qZWN0SWQSGQoIbW91bnRfaWQYBCABKAlSB21vdW50SWQSFgoGbG'
        '9jYWxlGAUgASgJUgZsb2NhbGU=');

@$core.Deprecated('Use suggestPluginCommitMessageResponseDescriptor instead')
const SuggestPluginCommitMessageResponse$json = {
  '1': 'SuggestPluginCommitMessageResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'plugin_id', '3': 2, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'subject', '3': 3, '4': 1, '5': 9, '10': 'subject'},
    {'1': 'body', '3': 4, '4': 1, '5': 9, '10': 'body'},
    {'1': 'error_message', '3': 5, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `SuggestPluginCommitMessageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestPluginCommitMessageResponseDescriptor =
    $convert.base64Decode(
        'CiJTdWdnZXN0UGx1Z2luQ29tbWl0TWVzc2FnZVJlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxIbCg'
        'lwbHVnaW5faWQYAiABKAlSCHBsdWdpbklkEhgKB3N1YmplY3QYAyABKAlSB3N1YmplY3QSEgoE'
        'Ym9keRgEIAEoCVIEYm9keRIjCg1lcnJvcl9tZXNzYWdlGAUgASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use getPluginSecretStatusRequestDescriptor instead')
const GetPluginSecretStatusRequest$json = {
  '1': 'GetPluginSecretStatusRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `GetPluginSecretStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPluginSecretStatusRequestDescriptor =
    $convert.base64Decode(
        'ChxHZXRQbHVnaW5TZWNyZXRTdGF0dXNSZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2'
        'luSWQSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3Q=');

@$core.Deprecated('Use pluginSecretKeyStatusDescriptor instead')
const PluginSecretKeyStatus$json = {
  '1': 'PluginSecretKeyStatus',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'configured', '3': 2, '4': 1, '5': 8, '10': 'configured'},
    {'1': 'updated_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'auth_method', '3': 4, '4': 1, '5': 9, '10': 'authMethod'},
    {'1': 'account_login', '3': 5, '4': 1, '5': 9, '10': 'accountLogin'},
    {'1': 'account_host', '3': 6, '4': 1, '5': 9, '10': 'accountHost'},
  ],
};

/// Descriptor for `PluginSecretKeyStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginSecretKeyStatusDescriptor = $convert.base64Decode(
    'ChVQbHVnaW5TZWNyZXRLZXlTdGF0dXMSEAoDa2V5GAEgASgJUgNrZXkSHgoKY29uZmlndXJlZB'
    'gCIAEoCFIKY29uZmlndXJlZBImCg91cGRhdGVkX3VuaXhfbXMYAyABKANSDXVwZGF0ZWRVbml4'
    'TXMSHwoLYXV0aF9tZXRob2QYBCABKAlSCmF1dGhNZXRob2QSIwoNYWNjb3VudF9sb2dpbhgFIA'
    'EoCVIMYWNjb3VudExvZ2luEiEKDGFjY291bnRfaG9zdBgGIAEoCVILYWNjb3VudEhvc3Q=');

@$core.Deprecated('Use getPluginSecretStatusResponseDescriptor instead')
const GetPluginSecretStatusResponse$json = {
  '1': 'GetPluginSecretStatusResponse',
  '2': [
    {
      '1': 'keys',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginSecretKeyStatus',
      '10': 'keys'
    },
  ],
};

/// Descriptor for `GetPluginSecretStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPluginSecretStatusResponseDescriptor =
    $convert.base64Decode(
        'Ch1HZXRQbHVnaW5TZWNyZXRTdGF0dXNSZXNwb25zZRI5CgRrZXlzGAEgAygLMiUudmVyZG9yLm'
        'NvcmUudjEuUGx1Z2luU2VjcmV0S2V5U3RhdHVzUgRrZXlz');

@$core.Deprecated('Use setPluginSecretsRequestDescriptor instead')
const SetPluginSecretsRequest$json = {
  '1': 'SetPluginSecretsRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'set_values',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SetPluginSecretsRequest.SetValuesEntry',
      '10': 'setValues'
    },
    {'1': 'delete_keys', '3': 4, '4': 3, '5': 9, '10': 'deleteKeys'},
  ],
  '3': [SetPluginSecretsRequest_SetValuesEntry$json],
};

@$core.Deprecated('Use setPluginSecretsRequestDescriptor instead')
const SetPluginSecretsRequest_SetValuesEntry$json = {
  '1': 'SetValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `SetPluginSecretsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPluginSecretsRequestDescriptor = $convert.base64Decode(
    'ChdTZXRQbHVnaW5TZWNyZXRzUmVxdWVzdBIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEi'
    'UKDndvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290ElUKCnNldF92YWx1ZXMYAyAD'
    'KAsyNi52ZXJkb3IuY29yZS52MS5TZXRQbHVnaW5TZWNyZXRzUmVxdWVzdC5TZXRWYWx1ZXNFbn'
    'RyeVIJc2V0VmFsdWVzEh8KC2RlbGV0ZV9rZXlzGAQgAygJUgpkZWxldGVLZXlzGjwKDlNldFZh'
    'bHVlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use setPluginSecretsResponseDescriptor instead')
const SetPluginSecretsResponse$json = {
  '1': 'SetPluginSecretsResponse',
  '2': [
    {
      '1': 'keys',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginSecretKeyStatus',
      '10': 'keys'
    },
  ],
};

/// Descriptor for `SetPluginSecretsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPluginSecretsResponseDescriptor =
    $convert.base64Decode(
        'ChhTZXRQbHVnaW5TZWNyZXRzUmVzcG9uc2USOQoEa2V5cxgBIAMoCzIlLnZlcmRvci5jb3JlLn'
        'YxLlBsdWdpblNlY3JldEtleVN0YXR1c1IEa2V5cw==');

@$core.Deprecated('Use rescanMarketplaceCapabilitiesRequestDescriptor instead')
const RescanMarketplaceCapabilitiesRequest$json = {
  '1': 'RescanMarketplaceCapabilitiesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'refresh_remote_markets',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'refreshRemoteMarkets'
    },
  ],
};

/// Descriptor for `RescanMarketplaceCapabilitiesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rescanMarketplaceCapabilitiesRequestDescriptor =
    $convert.base64Decode(
        'CiRSZXNjYW5NYXJrZXRwbGFjZUNhcGFiaWxpdGllc1JlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3'
        'QYASABKAlSDXdvcmtzcGFjZVJvb3QSNAoWcmVmcmVzaF9yZW1vdGVfbWFya2V0cxgCIAEoCFIU'
        'cmVmcmVzaFJlbW90ZU1hcmtldHM=');

@$core.Deprecated('Use rescanMarketplaceCapabilitiesResponseDescriptor instead')
const RescanMarketplaceCapabilitiesResponse$json = {
  '1': 'RescanMarketplaceCapabilitiesResponse',
  '2': [
    {
      '1': 'live_metrics',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.MarketplaceLiveMetrics',
      '10': 'liveMetrics'
    },
    {'1': 'warnings', '3': 2, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `RescanMarketplaceCapabilitiesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rescanMarketplaceCapabilitiesResponseDescriptor =
    $convert.base64Decode(
        'CiVSZXNjYW5NYXJrZXRwbGFjZUNhcGFiaWxpdGllc1Jlc3BvbnNlEkkKDGxpdmVfbWV0cmljcx'
        'gBIAEoCzImLnZlcmRvci5jb3JlLnYxLk1hcmtldHBsYWNlTGl2ZU1ldHJpY3NSC2xpdmVNZXRy'
        'aWNzEhoKCHdhcm5pbmdzGAIgAygJUgh3YXJuaW5ncw==');

@$core.Deprecated('Use setExternalCapabilityDecisionRequestDescriptor instead')
const SetExternalCapabilityDecisionRequest$json = {
  '1': 'SetExternalCapabilityDecisionRequest',
  '2': [
    {'1': 'origin_key', '3': 1, '4': 1, '5': 9, '10': 'originKey'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'capability_kind', '3': 3, '4': 1, '5': 9, '10': 'capabilityKind'},
    {'1': 'origin_ecosystem', '3': 4, '4': 1, '5': 9, '10': 'originEcosystem'},
    {
      '1': 'expected_source_sha256',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'expectedSourceSha256'
    },
    {
      '1': 'approved',
      '3': 6,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'approved',
      '17': true
    },
    {
      '1': 'enabled',
      '3': 7,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'enabled',
      '17': true
    },
  ],
  '8': [
    {'1': '_approved'},
    {'1': '_enabled'},
  ],
};

/// Descriptor for `SetExternalCapabilityDecisionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setExternalCapabilityDecisionRequestDescriptor = $convert.base64Decode(
    'CiRTZXRFeHRlcm5hbENhcGFiaWxpdHlEZWNpc2lvblJlcXVlc3QSHQoKb3JpZ2luX2tleRgBIA'
    'EoCVIJb3JpZ2luS2V5EiUKDndvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290EicK'
    'D2NhcGFiaWxpdHlfa2luZBgDIAEoCVIOY2FwYWJpbGl0eUtpbmQSKQoQb3JpZ2luX2Vjb3N5c3'
    'RlbRgEIAEoCVIPb3JpZ2luRWNvc3lzdGVtEjQKFmV4cGVjdGVkX3NvdXJjZV9zaGEyNTYYBSAB'
    'KAlSFGV4cGVjdGVkU291cmNlU2hhMjU2Eh8KCGFwcHJvdmVkGAYgASgISABSCGFwcHJvdmVkiA'
    'EBEh0KB2VuYWJsZWQYByABKAhIAVIHZW5hYmxlZIgBAUILCglfYXBwcm92ZWRCCgoIX2VuYWJs'
    'ZWQ=');

@$core.Deprecated('Use setExternalCapabilityDecisionResponseDescriptor instead')
const SetExternalCapabilityDecisionResponse$json = {
  '1': 'SetExternalCapabilityDecisionResponse',
  '2': [
    {'1': 'origin_key', '3': 1, '4': 1, '5': 9, '10': 'originKey'},
    {'1': 'approval_state', '3': 2, '4': 1, '5': 9, '10': 'approvalState'},
    {'1': 'approved', '3': 3, '4': 1, '5': 8, '10': 'approved'},
    {'1': 'enabled', '3': 4, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'decision_rev', '3': 5, '4': 1, '5': 4, '10': 'decisionRev'},
  ],
};

/// Descriptor for `SetExternalCapabilityDecisionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setExternalCapabilityDecisionResponseDescriptor =
    $convert.base64Decode(
        'CiVTZXRFeHRlcm5hbENhcGFiaWxpdHlEZWNpc2lvblJlc3BvbnNlEh0KCm9yaWdpbl9rZXkYAS'
        'ABKAlSCW9yaWdpbktleRIlCg5hcHByb3ZhbF9zdGF0ZRgCIAEoCVINYXBwcm92YWxTdGF0ZRIa'
        'CghhcHByb3ZlZBgDIAEoCFIIYXBwcm92ZWQSGAoHZW5hYmxlZBgEIAEoCFIHZW5hYmxlZBIhCg'
        'xkZWNpc2lvbl9yZXYYBSABKARSC2RlY2lzaW9uUmV2');

@$core.Deprecated('Use pluginWindowPopoverInfoDescriptor instead')
const PluginWindowPopoverInfo$json = {
  '1': 'PluginWindowPopoverInfo',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'view_id', '3': 2, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'max_width', '3': 3, '4': 1, '5': 13, '10': 'maxWidth'},
    {'1': 'max_height', '3': 4, '4': 1, '5': 13, '10': 'maxHeight'},
  ],
};

/// Descriptor for `PluginWindowPopoverInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginWindowPopoverInfoDescriptor = $convert.base64Decode(
    'ChdQbHVnaW5XaW5kb3dQb3BvdmVySW5mbxIYCgdlbmFibGVkGAEgASgIUgdlbmFibGVkEhcKB3'
    'ZpZXdfaWQYAiABKAlSBnZpZXdJZBIbCgltYXhfd2lkdGgYAyABKA1SCG1heFdpZHRoEh0KCm1h'
    'eF9oZWlnaHQYBCABKA1SCW1heEhlaWdodA==');

@$core.Deprecated('Use pluginWindowPlatformInfoDescriptor instead')
const PluginWindowPlatformInfo$json = {
  '1': 'PluginWindowPlatformInfo',
  '2': [
    {'1': 'mode', '3': 1, '4': 1, '5': 9, '10': 'mode'},
    {'1': 'view_id', '3': 2, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'static_view_path', '3': 3, '4': 1, '5': 9, '10': 'staticViewPath'},
    {'1': 'live_capsule_sync', '3': 4, '4': 1, '5': 8, '10': 'liveCapsuleSync'},
  ],
};

/// Descriptor for `PluginWindowPlatformInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginWindowPlatformInfoDescriptor = $convert.base64Decode(
    'ChhQbHVnaW5XaW5kb3dQbGF0Zm9ybUluZm8SEgoEbW9kZRgBIAEoCVIEbW9kZRIXCgd2aWV3X2'
    'lkGAIgASgJUgZ2aWV3SWQSKAoQc3RhdGljX3ZpZXdfcGF0aBgDIAEoCVIOc3RhdGljVmlld1Bh'
    'dGgSKgoRbGl2ZV9jYXBzdWxlX3N5bmMYBCABKAhSD2xpdmVDYXBzdWxlU3luYw==');

@$core.Deprecated('Use pluginWindowBlueprintInfoDescriptor instead')
const PluginWindowBlueprintInfo$json = {
  '1': 'PluginWindowBlueprintInfo',
  '2': [
    {'1': 'window_key', '3': 1, '4': 1, '5': 9, '10': 'windowKey'},
    {'1': 'preset', '3': 2, '4': 1, '5': 9, '10': 'preset'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'icon', '3': 4, '4': 1, '5': 9, '10': 'icon'},
    {
      '1': 'auto_open_on_enable',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'autoOpenOnEnable'
    },
    {
      '1': 'allow_pop_out_from_tab',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'allowPopOutFromTab'
    },
    {'1': 'ui_mode', '3': 7, '4': 1, '5': 9, '10': 'uiMode'},
    {'1': 'entry', '3': 8, '4': 1, '5': 9, '10': 'entry'},
    {'1': 'view_id', '3': 9, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'static_view_path', '3': 10, '4': 1, '5': 9, '10': 'staticViewPath'},
    {'1': 'chrome_mode', '3': 11, '4': 1, '5': 9, '10': 'chromeMode'},
    {'1': 'default_width', '3': 12, '4': 1, '5': 13, '10': 'defaultWidth'},
    {'1': 'default_height', '3': 13, '4': 1, '5': 13, '10': 'defaultHeight'},
    {'1': 'min_width', '3': 14, '4': 1, '5': 13, '10': 'minWidth'},
    {'1': 'min_height', '3': 15, '4': 1, '5': 13, '10': 'minHeight'},
    {'1': 'max_width', '3': 16, '4': 1, '5': 13, '10': 'maxWidth'},
    {'1': 'max_height', '3': 17, '4': 1, '5': 13, '10': 'maxHeight'},
    {'1': 'resizable', '3': 18, '4': 1, '5': 8, '10': 'resizable'},
    {'1': 'always_on_top', '3': 19, '4': 1, '5': 8, '10': 'alwaysOnTop'},
    {'1': 'transparent', '3': 20, '4': 1, '5': 8, '10': 'transparent'},
    {'1': 'click_through', '3': 21, '4': 1, '5': 9, '10': 'clickThrough'},
    {'1': 'snap_to_edge', '3': 22, '4': 1, '5': 8, '10': 'snapToEdge'},
    {
      '1': 'show_on_all_workspaces',
      '3': 23,
      '4': 1,
      '5': 8,
      '10': 'showOnAllWorkspaces'
    },
    {
      '1': 'popover',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowPopoverInfo',
      '10': 'popover'
    },
    {
      '1': 'mobile',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowPlatformInfo',
      '10': 'mobile'
    },
    {
      '1': 'web',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowPlatformInfo',
      '10': 'web'
    },
    {
      '1': 'tui',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowPlatformInfo',
      '10': 'tui'
    },
  ],
};

/// Descriptor for `PluginWindowBlueprintInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginWindowBlueprintInfoDescriptor = $convert.base64Decode(
    'ChlQbHVnaW5XaW5kb3dCbHVlcHJpbnRJbmZvEh0KCndpbmRvd19rZXkYASABKAlSCXdpbmRvd0'
    'tleRIWCgZwcmVzZXQYAiABKAlSBnByZXNldBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSEgoEaWNv'
    'bhgEIAEoCVIEaWNvbhItChNhdXRvX29wZW5fb25fZW5hYmxlGAUgASgIUhBhdXRvT3Blbk9uRW'
    '5hYmxlEjIKFmFsbG93X3BvcF9vdXRfZnJvbV90YWIYBiABKAhSEmFsbG93UG9wT3V0RnJvbVRh'
    'YhIXCgd1aV9tb2RlGAcgASgJUgZ1aU1vZGUSFAoFZW50cnkYCCABKAlSBWVudHJ5EhcKB3ZpZX'
    'dfaWQYCSABKAlSBnZpZXdJZBIoChBzdGF0aWNfdmlld19wYXRoGAogASgJUg5zdGF0aWNWaWV3'
    'UGF0aBIfCgtjaHJvbWVfbW9kZRgLIAEoCVIKY2hyb21lTW9kZRIjCg1kZWZhdWx0X3dpZHRoGA'
    'wgASgNUgxkZWZhdWx0V2lkdGgSJQoOZGVmYXVsdF9oZWlnaHQYDSABKA1SDWRlZmF1bHRIZWln'
    'aHQSGwoJbWluX3dpZHRoGA4gASgNUghtaW5XaWR0aBIdCgptaW5faGVpZ2h0GA8gASgNUgltaW'
    '5IZWlnaHQSGwoJbWF4X3dpZHRoGBAgASgNUghtYXhXaWR0aBIdCgptYXhfaGVpZ2h0GBEgASgN'
    'UgltYXhIZWlnaHQSHAoJcmVzaXphYmxlGBIgASgIUglyZXNpemFibGUSIgoNYWx3YXlzX29uX3'
    'RvcBgTIAEoCFILYWx3YXlzT25Ub3ASIAoLdHJhbnNwYXJlbnQYFCABKAhSC3RyYW5zcGFyZW50'
    'EiMKDWNsaWNrX3Rocm91Z2gYFSABKAlSDGNsaWNrVGhyb3VnaBIgCgxzbmFwX3RvX2VkZ2UYFi'
    'ABKAhSCnNuYXBUb0VkZ2USMwoWc2hvd19vbl9hbGxfd29ya3NwYWNlcxgXIAEoCFITc2hvd09u'
    'QWxsV29ya3NwYWNlcxJBCgdwb3BvdmVyGBggASgLMicudmVyZG9yLmNvcmUudjEuUGx1Z2luV2'
    'luZG93UG9wb3ZlckluZm9SB3BvcG92ZXISQAoGbW9iaWxlGBkgASgLMigudmVyZG9yLmNvcmUu'
    'djEuUGx1Z2luV2luZG93UGxhdGZvcm1JbmZvUgZtb2JpbGUSOgoDd2ViGBogASgLMigudmVyZG'
    '9yLmNvcmUudjEuUGx1Z2luV2luZG93UGxhdGZvcm1JbmZvUgN3ZWISOgoDdHVpGBsgASgLMigu'
    'dmVyZG9yLmNvcmUudjEuUGx1Z2luV2luZG93UGxhdGZvcm1JbmZvUgN0dWk=');

@$core.Deprecated('Use pluginWindowSummaryDescriptor instead')
const PluginWindowSummary$json = {
  '1': 'PluginWindowSummary',
  '2': [
    {'1': 'tone', '3': 1, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 3, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'badge_count', '3': 4, '4': 1, '5': 13, '10': 'badgeCount'},
    {'1': 'target_session_id', '3': 5, '4': 1, '5': 9, '10': 'targetSessionId'},
  ],
};

/// Descriptor for `PluginWindowSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginWindowSummaryDescriptor = $convert.base64Decode(
    'ChNQbHVnaW5XaW5kb3dTdW1tYXJ5EhIKBHRvbmUYASABKAlSBHRvbmUSFAoFdGl0bGUYAiABKA'
    'lSBXRpdGxlEhoKCHN1YnRpdGxlGAMgASgJUghzdWJ0aXRsZRIfCgtiYWRnZV9jb3VudBgEIAEo'
    'DVIKYmFkZ2VDb3VudBIqChF0YXJnZXRfc2Vzc2lvbl9pZBgFIAEoCVIPdGFyZ2V0U2Vzc2lvbk'
    'lk');

@$core.Deprecated('Use pluginOpenWindowInstanceDescriptor instead')
const PluginOpenWindowInstance$json = {
  '1': 'PluginOpenWindowInstance',
  '2': [
    {'1': 'window_key', '3': 1, '4': 1, '5': 9, '10': 'windowKey'},
    {'1': 'preset', '3': 2, '4': 1, '5': 9, '10': 'preset'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'visible', '3': 4, '4': 1, '5': 8, '10': 'visible'},
    {'1': 'focused', '3': 5, '4': 1, '5': 8, '10': 'focused'},
    {'1': 'always_on_top', '3': 6, '4': 1, '5': 8, '10': 'alwaysOnTop'},
    {'1': 'logical_width', '3': 7, '4': 1, '5': 13, '10': 'logicalWidth'},
    {'1': 'logical_height', '3': 8, '4': 1, '5': 13, '10': 'logicalHeight'},
  ],
};

/// Descriptor for `PluginOpenWindowInstance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginOpenWindowInstanceDescriptor = $convert.base64Decode(
    'ChhQbHVnaW5PcGVuV2luZG93SW5zdGFuY2USHQoKd2luZG93X2tleRgBIAEoCVIJd2luZG93S2'
    'V5EhYKBnByZXNldBgCIAEoCVIGcHJlc2V0EhQKBXRpdGxlGAMgASgJUgV0aXRsZRIYCgd2aXNp'
    'YmxlGAQgASgIUgd2aXNpYmxlEhgKB2ZvY3VzZWQYBSABKAhSB2ZvY3VzZWQSIgoNYWx3YXlzX2'
    '9uX3RvcBgGIAEoCFILYWx3YXlzT25Ub3ASIwoNbG9naWNhbF93aWR0aBgHIAEoDVIMbG9naWNh'
    'bFdpZHRoEiUKDmxvZ2ljYWxfaGVpZ2h0GAggASgNUg1sb2dpY2FsSGVpZ2h0');

@$core.Deprecated('Use readPluginAssetChunkRequestDescriptor instead')
const ReadPluginAssetChunkRequest$json = {
  '1': 'ReadPluginAssetChunkRequest',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'asset_path', '3': 3, '4': 1, '5': 9, '10': 'assetPath'},
    {'1': 'offset', '3': 4, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'max_bytes', '3': 5, '4': 1, '5': 13, '10': 'maxBytes'},
    {'1': 'if_none_match', '3': 6, '4': 1, '5': 9, '10': 'ifNoneMatch'},
  ],
};

/// Descriptor for `ReadPluginAssetChunkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginAssetChunkRequestDescriptor = $convert.base64Decode(
    'ChtSZWFkUGx1Z2luQXNzZXRDaHVua1JlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW'
    '5JZBIlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIdCgphc3NldF9wYXRo'
    'GAMgASgJUglhc3NldFBhdGgSFgoGb2Zmc2V0GAQgASgEUgZvZmZzZXQSGwoJbWF4X2J5dGVzGA'
    'UgASgNUghtYXhCeXRlcxIiCg1pZl9ub25lX21hdGNoGAYgASgJUgtpZk5vbmVNYXRjaA==');

@$core.Deprecated('Use readPluginAssetChunkResponseDescriptor instead')
const ReadPluginAssetChunkResponse$json = {
  '1': 'ReadPluginAssetChunkResponse',
  '2': [
    {'1': 'not_modified', '3': 1, '4': 1, '5': 8, '10': 'notModified'},
    {'1': 'content_type', '3': 2, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'etag', '3': 3, '4': 1, '5': 9, '10': 'etag'},
    {'1': 'file_sha256', '3': 4, '4': 1, '5': 9, '10': 'fileSha256'},
    {'1': 'total_bytes', '3': 5, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'chunk', '3': 6, '4': 1, '5': 12, '10': 'chunk'},
    {'1': 'eof', '3': 7, '4': 1, '5': 8, '10': 'eof'},
  ],
};

/// Descriptor for `ReadPluginAssetChunkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readPluginAssetChunkResponseDescriptor = $convert.base64Decode(
    'ChxSZWFkUGx1Z2luQXNzZXRDaHVua1Jlc3BvbnNlEiEKDG5vdF9tb2RpZmllZBgBIAEoCFILbm'
    '90TW9kaWZpZWQSIQoMY29udGVudF90eXBlGAIgASgJUgtjb250ZW50VHlwZRISCgRldGFnGAMg'
    'ASgJUgRldGFnEh8KC2ZpbGVfc2hhMjU2GAQgASgJUgpmaWxlU2hhMjU2Eh8KC3RvdGFsX2J5dG'
    'VzGAUgASgEUgp0b3RhbEJ5dGVzEhQKBWNodW5rGAYgASgMUgVjaHVuaxIQCgNlb2YYByABKAhS'
    'A2VvZg==');

@$core.Deprecated('Use reportPluginWindowStateRequestDescriptor instead')
const ReportPluginWindowStateRequest$json = {
  '1': 'ReportPluginWindowStateRequest',
  '2': [
    {'1': 'client_id', '3': 1, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'plugin_id', '3': 2, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'windows',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginOpenWindowInstance',
      '10': 'windows'
    },
  ],
};

/// Descriptor for `ReportPluginWindowStateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportPluginWindowStateRequestDescriptor =
    $convert.base64Decode(
        'Ch5SZXBvcnRQbHVnaW5XaW5kb3dTdGF0ZVJlcXVlc3QSGwoJY2xpZW50X2lkGAEgASgJUghjbG'
        'llbnRJZBIbCglwbHVnaW5faWQYAiABKAlSCHBsdWdpbklkEiUKDndvcmtzcGFjZV9yb290GAMg'
        'ASgJUg13b3Jrc3BhY2VSb290EkIKB3dpbmRvd3MYBCADKAsyKC52ZXJkb3IuY29yZS52MS5QbH'
        'VnaW5PcGVuV2luZG93SW5zdGFuY2VSB3dpbmRvd3M=');

@$core.Deprecated('Use reportPluginWindowStateResponseDescriptor instead')
const ReportPluginWindowStateResponse$json = {
  '1': 'ReportPluginWindowStateResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
  ],
};

/// Descriptor for `ReportPluginWindowStateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportPluginWindowStateResponseDescriptor =
    $convert.base64Decode(
        'Ch9SZXBvcnRQbHVnaW5XaW5kb3dTdGF0ZVJlc3BvbnNlEg4KAm9rGAEgASgIUgJvaw==');

@$core.Deprecated('Use pluginActivationContextDescriptor instead')
const PluginActivationContext$json = {
  '1': 'PluginActivationContext',
  '2': [
    {'1': 'surface', '3': 1, '4': 1, '5': 9, '10': 'surface'},
    {'1': 'context_kind', '3': 2, '4': 1, '5': 9, '10': 'contextKind'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'workspace_root', '3': 4, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'repo_ids', '3': 5, '4': 3, '5': 9, '10': 'repoIds'},
    {
      '1': 'is_archived_session',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'isArchivedSession'
    },
  ],
};

/// Descriptor for `PluginActivationContext`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginActivationContextDescriptor = $convert.base64Decode(
    'ChdQbHVnaW5BY3RpdmF0aW9uQ29udGV4dBIYCgdzdXJmYWNlGAEgASgJUgdzdXJmYWNlEiEKDG'
    'NvbnRleHRfa2luZBgCIAEoCVILY29udGV4dEtpbmQSHQoKc2Vzc2lvbl9pZBgDIAEoCVIJc2Vz'
    'c2lvbklkEiUKDndvcmtzcGFjZV9yb290GAQgASgJUg13b3Jrc3BhY2VSb290EhkKCHJlcG9faW'
    'RzGAUgAygJUgdyZXBvSWRzEi4KE2lzX2FyY2hpdmVkX3Nlc3Npb24YBiABKAhSEWlzQXJjaGl2'
    'ZWRTZXNzaW9u');

@$core.Deprecated('Use evaluatePluginActivationsRequestDescriptor instead')
const EvaluatePluginActivationsRequest$json = {
  '1': 'EvaluatePluginActivationsRequest',
  '2': [
    {
      '1': 'context',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginActivationContext',
      '10': 'context'
    },
    {'1': 'plugin_ids', '3': 2, '4': 3, '5': 9, '10': 'pluginIds'},
    {'1': 'locale', '3': 3, '4': 1, '5': 9, '10': 'locale'},
  ],
};

/// Descriptor for `EvaluatePluginActivationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List evaluatePluginActivationsRequestDescriptor =
    $convert.base64Decode(
        'CiBFdmFsdWF0ZVBsdWdpbkFjdGl2YXRpb25zUmVxdWVzdBJBCgdjb250ZXh0GAEgASgLMicudm'
        'VyZG9yLmNvcmUudjEuUGx1Z2luQWN0aXZhdGlvbkNvbnRleHRSB2NvbnRleHQSHQoKcGx1Z2lu'
        'X2lkcxgCIAMoCVIJcGx1Z2luSWRzEhYKBmxvY2FsZRgDIAEoCVIGbG9jYWxl');

@$core.Deprecated('Use pluginActivationResultDescriptor instead')
const PluginActivationResult$json = {
  '1': 'PluginActivationResult',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'active', '3': 2, '4': 1, '5': 8, '10': 'active'},
    {'1': 'reason_code', '3': 3, '4': 1, '5': 9, '10': 'reasonCode'},
    {'1': 'reason_message', '3': 4, '4': 1, '5': 9, '10': 'reasonMessage'},
    {'1': 'inactive_action', '3': 5, '4': 1, '5': 9, '10': 'inactiveAction'},
    {'1': 'ttl_ms', '3': 6, '4': 1, '5': 13, '10': 'ttlMs'},
    {'1': 'degraded', '3': 7, '4': 1, '5': 8, '10': 'degraded'},
  ],
};

/// Descriptor for `PluginActivationResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginActivationResultDescriptor = $convert.base64Decode(
    'ChZQbHVnaW5BY3RpdmF0aW9uUmVzdWx0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSFg'
    'oGYWN0aXZlGAIgASgIUgZhY3RpdmUSHwoLcmVhc29uX2NvZGUYAyABKAlSCnJlYXNvbkNvZGUS'
    'JQoOcmVhc29uX21lc3NhZ2UYBCABKAlSDXJlYXNvbk1lc3NhZ2USJwoPaW5hY3RpdmVfYWN0aW'
    '9uGAUgASgJUg5pbmFjdGl2ZUFjdGlvbhIVCgZ0dGxfbXMYBiABKA1SBXR0bE1zEhoKCGRlZ3Jh'
    'ZGVkGAcgASgIUghkZWdyYWRlZA==');

@$core.Deprecated('Use evaluatePluginActivationsResponseDescriptor instead')
const EvaluatePluginActivationsResponse$json = {
  '1': 'EvaluatePluginActivationsResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginActivationResult',
      '10': 'results'
    },
  ],
};

/// Descriptor for `EvaluatePluginActivationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List evaluatePluginActivationsResponseDescriptor =
    $convert.base64Decode(
        'CiFFdmFsdWF0ZVBsdWdpbkFjdGl2YXRpb25zUmVzcG9uc2USQAoHcmVzdWx0cxgBIAMoCzImLn'
        'ZlcmRvci5jb3JlLnYxLlBsdWdpbkFjdGl2YXRpb25SZXN1bHRSB3Jlc3VsdHM=');
