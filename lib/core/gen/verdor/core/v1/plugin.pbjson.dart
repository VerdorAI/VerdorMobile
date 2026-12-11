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
  ],
};

/// Descriptor for `PluginRuntimeKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginRuntimeKindDescriptor = $convert.base64Decode(
    'ChFQbHVnaW5SdW50aW1lS2luZBIjCh9QTFVHSU5fUlVOVElNRV9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASHAoYUExVR0lOX1JVTlRJTUVfS0lORF9HUlBDEAESHAoYUExVR0lOX1JVTlRJTUVfS0lORF9X'
    'QVNNEAISGwoXUExVR0lOX1JVTlRJTUVfS0lORF9NQ1AQAxIeChpQTFVHSU5fUlVOVElNRV9LSU'
    '5EX0FTU0VUUxAE');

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
    'ZG9yLmNvcmUudjEuTGlua0NhcmRDYW52YXNTbG90UgpjYW52YXNTbG90');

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
  ],
};

/// Descriptor for `PreviewLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewLinkResponseDescriptor = $convert.base64Decode(
    'ChNQcmV2aWV3TGlua1Jlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxI5CgZzb3VyY2UYAiABKA4yIS'
    '52ZXJkb3IuY29yZS52MS5QcmV2aWV3TGlua1NvdXJjZVIGc291cmNlEhsKCXBsdWdpbl9pZBgD'
    'IAEoCVIIcGx1Z2luSWQSLAoEY2FyZBgEIAEoCzIYLnZlcmRvci5jb3JlLnYxLkxpbmtDYXJkUg'
    'RjYXJkEiUKDmZhaWx1cmVfcmVhc29uGAUgASgJUg1mYWlsdXJlUmVhc29u');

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
    'aw==');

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
  ],
};

/// Descriptor for `PluginLinkRuleInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginLinkRuleInfoDescriptor = $convert.base64Decode(
    'ChJQbHVnaW5MaW5rUnVsZUluZm8SDgoCaWQYASABKAlSAmlkEhoKCHBhdHRlcm5zGAIgAygJUg'
    'hwYXR0ZXJucxISCgRpY29uGAMgASgJUgRpY29u');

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
    'MiQudmVyZG9yLmNvcmUudjEuSW1wb3J0ZWRQbHVnaW5PcmlnaW5SBm9yaWdpbg==');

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
  ],
};

/// Descriptor for `SetPluginTrustRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPluginTrustRequestDescriptor = $convert.base64Decode(
    'ChVTZXRQbHVnaW5UcnVzdFJlcXVlc3QSGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZBIlCg'
    '53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBIjCg1tYW5pZmVzdF9oYXNoGAMg'
    'ASgJUgxtYW5pZmVzdEhhc2gSGAoHdHJ1c3RlZBgEIAEoCFIHdHJ1c3RlZBIYCgdlbmFibGVkGA'
    'UgASgIUgdlbmFibGVkEi8KE2dyYW50ZWRfcGVybWlzc2lvbnMYBiADKAlSEmdyYW50ZWRQZXJt'
    'aXNzaW9ucw==');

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
    'lsZHJlbhgOIAMoCzIeLnZlcmRvci5jb3JlLnYxLlBsdWdpblZpZXdOb2RlUghjaGlsZHJlbg==');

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
  ],
};

/// Descriptor for `PluginViewDocument`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginViewDocumentDescriptor = $convert.base64Decode(
    'ChJQbHVnaW5WaWV3RG9jdW1lbnQSFwoHdmlld19pZBgBIAEoCVIGdmlld0lkEh8KC2xheW91dF'
    '9oYXNoGAIgASgJUgpsYXlvdXRIYXNoEhkKCGRhdGFfcmV2GAMgASgEUgdkYXRhUmV2EhQKBXRp'
    'dGxlGAQgASgJUgV0aXRsZRIaCghzdWJ0aXRsZRgFIAEoCVIIc3VidGl0bGUSHQoKc3RhdGVfan'
    'NvbhgGIAEoCVIJc3RhdGVKc29uEjIKBHJvb3QYByABKAsyHi52ZXJkb3IuY29yZS52MS5QbHVn'
    'aW5WaWV3Tm9kZVIEcm9vdBJFCg5mb290ZXJfYWN0aW9ucxgIIAMoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlBsdWdpblZpZXdOb2RlUg1mb290ZXJBY3Rpb25z');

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
  ],
};

/// Descriptor for `GetPluginViewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPluginViewRequestDescriptor = $convert.base64Decode(
    'ChRHZXRQbHVnaW5WaWV3UmVxdWVzdBIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEiUKDn'
    'dvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290Eh0KCnNlc3Npb25faWQYAyABKAlS'
    'CXNlc3Npb25JZBIXCgd2aWV3X2lkGAQgASgJUgZ2aWV3SWQSKgoRa25vd25fbGF5b3V0X2hhc2'
    'gYBSABKAlSD2tub3duTGF5b3V0SGFzaBIkCg5rbm93bl9kYXRhX3JldhgGIAEoBFIMa25vd25E'
    'YXRhUmV2EhIKBHNsb3QYByABKAlSBHNsb3QSFgoGY3Vyc29yGAggASgJUgZjdXJzb3ISGwoJcG'
    'FnZV9zaXplGAkgASgNUghwYWdlU2l6ZQ==');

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
  ],
};

/// Descriptor for `InvokePluginActionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invokePluginActionRequestDescriptor = $convert.base64Decode(
    'ChlJbnZva2VQbHVnaW5BY3Rpb25SZXF1ZXN0EhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSW'
    'QSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKc2Vzc2lvbl9pZBgD'
    'IAEoCVIJc2Vzc2lvbklkEhcKB3ZpZXdfaWQYBCABKAlSBnZpZXdJZBIbCglhY3Rpb25faWQYBS'
    'ABKAlSCGFjdGlvbklkEiEKDHBheWxvYWRfanNvbhgGIAEoCVILcGF5bG9hZEpzb24SHQoKc3Rh'
    'dGVfanNvbhgHIAEoCVIJc3RhdGVKc29uEhYKBmN1cnNvchgIIAEoCVIGY3Vyc29yEhsKCXBhZ2'
    'Vfc2l6ZRgJIAEoDVIIcGFnZVNpemU=');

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
  ],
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
    'Q=');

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
  ],
};

/// Descriptor for `PluginBoardStatusItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginBoardStatusItemDescriptor = $convert.base64Decode(
    'ChVQbHVnaW5Cb2FyZFN0YXR1c0l0ZW0SGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZBIOCg'
    'JpZBgCIAEoCVICaWQSFAoFbGFiZWwYAyABKAlSBWxhYmVsEhQKBXZhbHVlGAQgASgJUgV2YWx1'
    'ZRISCgR0b25lGAUgASgJUgR0b25lEhYKBmRldGFpbBgGIAEoCVIGZGV0YWlsEhsKCWFjdGlvbl'
    '9pZBgHIAEoCVIIYWN0aW9uSWQ=');

@$core.Deprecated('Use listPluginBoardStatusRequestDescriptor instead')
const ListPluginBoardStatusRequest$json = {
  '1': 'ListPluginBoardStatusRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `ListPluginBoardStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPluginBoardStatusRequestDescriptor =
    $convert.base64Decode(
        'ChxMaXN0UGx1Z2luQm9hcmRTdGF0dXNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg'
        '13b3Jrc3BhY2VSb290');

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
    'Em1hcmtldHBsYWNlRW50cmllcw==');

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
