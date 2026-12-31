// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/native_tool.proto.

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

@$core.Deprecated('Use toolOriginDescriptor instead')
const ToolOrigin$json = {
  '1': 'ToolOrigin',
  '2': [
    {'1': 'TOOL_ORIGIN_UNSPECIFIED', '2': 0},
    {'1': 'TOOL_ORIGIN_HARNESS_BUILTIN', '2': 1},
    {'1': 'TOOL_ORIGIN_VERDOR_NATIVE', '2': 2},
    {'1': 'TOOL_ORIGIN_VERDOR_PLUGIN', '2': 3},
    {'1': 'TOOL_ORIGIN_EXTERNAL_MCP', '2': 4},
  ],
};

/// Descriptor for `ToolOrigin`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List toolOriginDescriptor = $convert.base64Decode(
    'CgpUb29sT3JpZ2luEhsKF1RPT0xfT1JJR0lOX1VOU1BFQ0lGSUVEEAASHwobVE9PTF9PUklHSU'
    '5fSEFSTkVTU19CVUlMVElOEAESHQoZVE9PTF9PUklHSU5fVkVSRE9SX05BVElWRRACEh0KGVRP'
    'T0xfT1JJR0lOX1ZFUkRPUl9QTFVHSU4QAxIcChhUT09MX09SSUdJTl9FWFRFUk5BTF9NQ1AQBA'
    '==');

@$core.Deprecated('Use nativeToolDomainDescriptor instead')
const NativeToolDomain$json = {
  '1': 'NativeToolDomain',
  '2': [
    {'1': 'NATIVE_TOOL_DOMAIN_UNSPECIFIED', '2': 0},
    {'1': 'NATIVE_TOOL_DOMAIN_BROWSER', '2': 1},
    {'1': 'NATIVE_TOOL_DOMAIN_ARTIFACT', '2': 2},
    {'1': 'NATIVE_TOOL_DOMAIN_COMMENT', '2': 3},
    {'1': 'NATIVE_TOOL_DOMAIN_COMPUTER', '2': 4},
    {'1': 'NATIVE_TOOL_DOMAIN_SUBSESSION', '2': 5},
    {'1': 'NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT', '2': 6},
    {'1': 'NATIVE_TOOL_DOMAIN_AUTOMATION', '2': 7},
    {'1': 'NATIVE_TOOL_DOMAIN_SKILL', '2': 8},
    {'1': 'NATIVE_TOOL_DOMAIN_SESSION_META', '2': 9},
    {'1': 'NATIVE_TOOL_DOMAIN_QUICK_SHELL', '2': 10},
  ],
};

/// Descriptor for `NativeToolDomain`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List nativeToolDomainDescriptor = $convert.base64Decode(
    'ChBOYXRpdmVUb29sRG9tYWluEiIKHk5BVElWRV9UT09MX0RPTUFJTl9VTlNQRUNJRklFRBAAEh'
    '4KGk5BVElWRV9UT09MX0RPTUFJTl9CUk9XU0VSEAESHwobTkFUSVZFX1RPT0xfRE9NQUlOX0FS'
    'VElGQUNUEAISHgoaTkFUSVZFX1RPT0xfRE9NQUlOX0NPTU1FTlQQAxIfChtOQVRJVkVfVE9PTF'
    '9ET01BSU5fQ09NUFVURVIQBBIhCh1OQVRJVkVfVE9PTF9ET01BSU5fU1VCU0VTU0lPThAFEiYK'
    'Ik5BVElWRV9UT09MX0RPTUFJTl9XT1JLU1BBQ0VfTU9VTlQQBhIhCh1OQVRJVkVfVE9PTF9ET0'
    '1BSU5fQVVUT01BVElPThAHEhwKGE5BVElWRV9UT09MX0RPTUFJTl9TS0lMTBAIEiMKH05BVElW'
    'RV9UT09MX0RPTUFJTl9TRVNTSU9OX01FVEEQCRIiCh5OQVRJVkVfVE9PTF9ET01BSU5fUVVJQ0'
    'tfU0hFTEwQCg==');

@$core.Deprecated('Use nativeToolPhaseDescriptor instead')
const NativeToolPhase$json = {
  '1': 'NativeToolPhase',
  '2': [
    {'1': 'NATIVE_TOOL_PHASE_UNSPECIFIED', '2': 0},
    {'1': 'NATIVE_TOOL_PHASE_PREPARING', '2': 1},
    {'1': 'NATIVE_TOOL_PHASE_RUNNING', '2': 2},
    {'1': 'NATIVE_TOOL_PHASE_WAITING_APPROVAL', '2': 3},
    {'1': 'NATIVE_TOOL_PHASE_WAITING_HUMAN', '2': 4},
    {'1': 'NATIVE_TOOL_PHASE_SUCCEEDED', '2': 5},
    {'1': 'NATIVE_TOOL_PHASE_FAILED', '2': 6},
    {'1': 'NATIVE_TOOL_PHASE_DENIED', '2': 7},
    {'1': 'NATIVE_TOOL_PHASE_CANCELLED', '2': 8},
  ],
};

/// Descriptor for `NativeToolPhase`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List nativeToolPhaseDescriptor = $convert.base64Decode(
    'Cg9OYXRpdmVUb29sUGhhc2USIQodTkFUSVZFX1RPT0xfUEhBU0VfVU5TUEVDSUZJRUQQABIfCh'
    'tOQVRJVkVfVE9PTF9QSEFTRV9QUkVQQVJJTkcQARIdChlOQVRJVkVfVE9PTF9QSEFTRV9SVU5O'
    'SU5HEAISJgoiTkFUSVZFX1RPT0xfUEhBU0VfV0FJVElOR19BUFBST1ZBTBADEiMKH05BVElWRV'
    '9UT09MX1BIQVNFX1dBSVRJTkdfSFVNQU4QBBIfChtOQVRJVkVfVE9PTF9QSEFTRV9TVUNDRUVE'
    'RUQQBRIcChhOQVRJVkVfVE9PTF9QSEFTRV9GQUlMRUQQBhIcChhOQVRJVkVfVE9PTF9QSEFTRV'
    '9ERU5JRUQQBxIfChtOQVRJVkVfVE9PTF9QSEFTRV9DQU5DRUxMRUQQCA==');

@$core.Deprecated('Use browserToolActionDescriptor instead')
const BrowserToolAction$json = {
  '1': 'BrowserToolAction',
  '2': [
    {'1': 'BROWSER_TOOL_ACTION_UNSPECIFIED', '2': 0},
    {'1': 'BROWSER_TOOL_ACTION_LIST_TABS', '2': 1},
    {'1': 'BROWSER_TOOL_ACTION_OPEN', '2': 2},
    {'1': 'BROWSER_TOOL_ACTION_NAVIGATE', '2': 3},
    {'1': 'BROWSER_TOOL_ACTION_SNAPSHOT', '2': 4},
    {'1': 'BROWSER_TOOL_ACTION_CLICK', '2': 5},
    {'1': 'BROWSER_TOOL_ACTION_HOVER', '2': 6},
    {'1': 'BROWSER_TOOL_ACTION_DRAG', '2': 7},
    {'1': 'BROWSER_TOOL_ACTION_FILL', '2': 8},
    {'1': 'BROWSER_TOOL_ACTION_SELECT', '2': 9},
    {'1': 'BROWSER_TOOL_ACTION_UPLOAD_FILE', '2': 10},
    {'1': 'BROWSER_TOOL_ACTION_PRESS', '2': 11},
    {'1': 'BROWSER_TOOL_ACTION_SCROLL', '2': 12},
    {'1': 'BROWSER_TOOL_ACTION_HANDLE_DIALOG', '2': 13},
    {'1': 'BROWSER_TOOL_ACTION_TEMPORARY_RELEASE', '2': 14},
    {'1': 'BROWSER_TOOL_ACTION_WAIT', '2': 15},
    {'1': 'BROWSER_TOOL_ACTION_SCREENSHOT', '2': 16},
    {'1': 'BROWSER_TOOL_ACTION_CONSOLE', '2': 17},
    {'1': 'BROWSER_TOOL_ACTION_NETWORK', '2': 18},
    {'1': 'BROWSER_TOOL_ACTION_CLOSE_TAB', '2': 19},
    {'1': 'BROWSER_TOOL_ACTION_EVALUATE', '2': 20},
    {'1': 'BROWSER_TOOL_ACTION_CDP_COMMAND', '2': 21},
  ],
};

/// Descriptor for `BrowserToolAction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List browserToolActionDescriptor = $convert.base64Decode(
    'ChFCcm93c2VyVG9vbEFjdGlvbhIjCh9CUk9XU0VSX1RPT0xfQUNUSU9OX1VOU1BFQ0lGSUVEEA'
    'ASIQodQlJPV1NFUl9UT09MX0FDVElPTl9MSVNUX1RBQlMQARIcChhCUk9XU0VSX1RPT0xfQUNU'
    'SU9OX09QRU4QAhIgChxCUk9XU0VSX1RPT0xfQUNUSU9OX05BVklHQVRFEAMSIAocQlJPV1NFUl'
    '9UT09MX0FDVElPTl9TTkFQU0hPVBAEEh0KGUJST1dTRVJfVE9PTF9BQ1RJT05fQ0xJQ0sQBRId'
    'ChlCUk9XU0VSX1RPT0xfQUNUSU9OX0hPVkVSEAYSHAoYQlJPV1NFUl9UT09MX0FDVElPTl9EUk'
    'FHEAcSHAoYQlJPV1NFUl9UT09MX0FDVElPTl9GSUxMEAgSHgoaQlJPV1NFUl9UT09MX0FDVElP'
    'Tl9TRUxFQ1QQCRIjCh9CUk9XU0VSX1RPT0xfQUNUSU9OX1VQTE9BRF9GSUxFEAoSHQoZQlJPV1'
    'NFUl9UT09MX0FDVElPTl9QUkVTUxALEh4KGkJST1dTRVJfVE9PTF9BQ1RJT05fU0NST0xMEAwS'
    'JQohQlJPV1NFUl9UT09MX0FDVElPTl9IQU5ETEVfRElBTE9HEA0SKQolQlJPV1NFUl9UT09MX0'
    'FDVElPTl9URU1QT1JBUllfUkVMRUFTRRAOEhwKGEJST1dTRVJfVE9PTF9BQ1RJT05fV0FJVBAP'
    'EiIKHkJST1dTRVJfVE9PTF9BQ1RJT05fU0NSRUVOU0hPVBAQEh8KG0JST1dTRVJfVE9PTF9BQ1'
    'RJT05fQ09OU09MRRAREh8KG0JST1dTRVJfVE9PTF9BQ1RJT05fTkVUV09SSxASEiEKHUJST1dT'
    'RVJfVE9PTF9BQ1RJT05fQ0xPU0VfVEFCEBMSIAocQlJPV1NFUl9UT09MX0FDVElPTl9FVkFMVU'
    'FURRAUEiMKH0JST1dTRVJfVE9PTF9BQ1RJT05fQ0RQX0NPTU1BTkQQFQ==');

@$core.Deprecated('Use artifactToolActionDescriptor instead')
const ArtifactToolAction$json = {
  '1': 'ArtifactToolAction',
  '2': [
    {'1': 'ARTIFACT_TOOL_ACTION_UNSPECIFIED', '2': 0},
    {'1': 'ARTIFACT_TOOL_ACTION_CREATE', '2': 1},
    {'1': 'ARTIFACT_TOOL_ACTION_UPDATE', '2': 2},
    {'1': 'ARTIFACT_TOOL_ACTION_IMPORT', '2': 3},
    {'1': 'ARTIFACT_TOOL_ACTION_READ', '2': 4},
    {'1': 'ARTIFACT_TOOL_ACTION_LIST', '2': 5},
    {'1': 'ARTIFACT_TOOL_ACTION_DELETE', '2': 6},
    {'1': 'ARTIFACT_TOOL_ACTION_VERSIONS', '2': 7},
    {'1': 'ARTIFACT_TOOL_ACTION_RESTORE', '2': 8},
    {'1': 'ARTIFACT_TOOL_ACTION_LIST_TYPES', '2': 9},
    {'1': 'ARTIFACT_TOOL_ACTION_READ_TYPE', '2': 10},
  ],
};

/// Descriptor for `ArtifactToolAction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List artifactToolActionDescriptor = $convert.base64Decode(
    'ChJBcnRpZmFjdFRvb2xBY3Rpb24SJAogQVJUSUZBQ1RfVE9PTF9BQ1RJT05fVU5TUEVDSUZJRU'
    'QQABIfChtBUlRJRkFDVF9UT09MX0FDVElPTl9DUkVBVEUQARIfChtBUlRJRkFDVF9UT09MX0FD'
    'VElPTl9VUERBVEUQAhIfChtBUlRJRkFDVF9UT09MX0FDVElPTl9JTVBPUlQQAxIdChlBUlRJRk'
    'FDVF9UT09MX0FDVElPTl9SRUFEEAQSHQoZQVJUSUZBQ1RfVE9PTF9BQ1RJT05fTElTVBAFEh8K'
    'G0FSVElGQUNUX1RPT0xfQUNUSU9OX0RFTEVURRAGEiEKHUFSVElGQUNUX1RPT0xfQUNUSU9OX1'
    'ZFUlNJT05TEAcSIAocQVJUSUZBQ1RfVE9PTF9BQ1RJT05fUkVTVE9SRRAIEiMKH0FSVElGQUNU'
    'X1RPT0xfQUNUSU9OX0xJU1RfVFlQRVMQCRIiCh5BUlRJRkFDVF9UT09MX0FDVElPTl9SRUFEX1'
    'RZUEUQCg==');

@$core.Deprecated('Use commentToolActionDescriptor instead')
const CommentToolAction$json = {
  '1': 'CommentToolAction',
  '2': [
    {'1': 'COMMENT_TOOL_ACTION_UNSPECIFIED', '2': 0},
    {'1': 'COMMENT_TOOL_ACTION_READ', '2': 1},
    {'1': 'COMMENT_TOOL_ACTION_REPLY', '2': 2},
    {'1': 'COMMENT_TOOL_ACTION_RESOLVE', '2': 3},
  ],
};

/// Descriptor for `CommentToolAction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commentToolActionDescriptor = $convert.base64Decode(
    'ChFDb21tZW50VG9vbEFjdGlvbhIjCh9DT01NRU5UX1RPT0xfQUNUSU9OX1VOU1BFQ0lGSUVEEA'
    'ASHAoYQ09NTUVOVF9UT09MX0FDVElPTl9SRUFEEAESHQoZQ09NTUVOVF9UT09MX0FDVElPTl9S'
    'RVBMWRACEh8KG0NPTU1FTlRfVE9PTF9BQ1RJT05fUkVTT0xWRRAD');

@$core.Deprecated('Use computerToolActionDescriptor instead')
const ComputerToolAction$json = {
  '1': 'ComputerToolAction',
  '2': [
    {'1': 'COMPUTER_TOOL_ACTION_UNSPECIFIED', '2': 0},
    {'1': 'COMPUTER_TOOL_ACTION_STATUS', '2': 1},
    {'1': 'COMPUTER_TOOL_ACTION_LIST_WINDOWS', '2': 2},
    {'1': 'COMPUTER_TOOL_ACTION_SELECT_WINDOW', '2': 3},
    {'1': 'COMPUTER_TOOL_ACTION_OPEN_APP', '2': 4},
    {'1': 'COMPUTER_TOOL_ACTION_OBSERVE', '2': 5},
    {'1': 'COMPUTER_TOOL_ACTION_ACT', '2': 6},
    {'1': 'COMPUTER_TOOL_ACTION_RELEASE', '2': 7},
  ],
};

/// Descriptor for `ComputerToolAction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List computerToolActionDescriptor = $convert.base64Decode(
    'ChJDb21wdXRlclRvb2xBY3Rpb24SJAogQ09NUFVURVJfVE9PTF9BQ1RJT05fVU5TUEVDSUZJRU'
    'QQABIfChtDT01QVVRFUl9UT09MX0FDVElPTl9TVEFUVVMQARIlCiFDT01QVVRFUl9UT09MX0FD'
    'VElPTl9MSVNUX1dJTkRPV1MQAhImCiJDT01QVVRFUl9UT09MX0FDVElPTl9TRUxFQ1RfV0lORE'
    '9XEAMSIQodQ09NUFVURVJfVE9PTF9BQ1RJT05fT1BFTl9BUFAQBBIgChxDT01QVVRFUl9UT09M'
    'X0FDVElPTl9PQlNFUlZFEAUSHAoYQ09NUFVURVJfVE9PTF9BQ1RJT05fQUNUEAYSIAocQ09NUF'
    'VURVJfVE9PTF9BQ1RJT05fUkVMRUFTRRAH');

@$core.Deprecated('Use pluginToolActionKindDescriptor instead')
const PluginToolActionKind$json = {
  '1': 'PluginToolActionKind',
  '2': [
    {'1': 'PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW', '2': 1},
    {'1': 'PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW', '2': 2},
    {'1': 'PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION', '2': 3},
    {'1': 'PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET', '2': 4},
  ],
};

/// Descriptor for `PluginToolActionKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginToolActionKindDescriptor = $convert.base64Decode(
    'ChRQbHVnaW5Ub29sQWN0aW9uS2luZBInCiNQTFVHSU5fVE9PTF9BQ1RJT05fS0lORF9VTlNQRU'
    'NJRklFRBAAEiUKIVBMVUdJTl9UT09MX0FDVElPTl9LSU5EX09QRU5fVklFVxABEicKI1BMVUdJ'
    'Tl9UT09MX0FDVElPTl9LSU5EX09QRU5fV0lORE9XEAISKQolUExVR0lOX1RPT0xfQUNUSU9OX0'
    'tJTkRfSU5WT0tFX0FDVElPThADEisKJ1BMVUdJTl9UT09MX0FDVElPTl9LSU5EX05BVklHQVRF'
    'X1RBUkdFVBAE');

@$core.Deprecated('Use browserToolDetailDescriptor instead')
const BrowserToolDetail$json = {
  '1': 'BrowserToolDetail',
  '2': [
    {
      '1': 'action',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.BrowserToolAction',
      '10': 'action'
    },
    {'1': 'tab_id', '3': 2, '4': 1, '5': 9, '10': 'tabId'},
    {'1': 'display_host', '3': 3, '4': 1, '5': 9, '10': 'displayHost'},
    {'1': 'page_title', '3': 4, '4': 1, '5': 9, '10': 'pageTitle'},
    {'1': 'url_summary', '3': 5, '4': 1, '5': 9, '10': 'urlSummary'},
    {'1': 'target_label', '3': 6, '4': 1, '5': 9, '10': 'targetLabel'},
    {
      '1': 'control_state',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.BrowserControlState',
      '10': 'controlState'
    },
    {'1': 'release_reason', '3': 8, '4': 1, '5': 9, '10': 'releaseReason'},
    {'1': 'error_code', '3': 9, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'has_screenshot', '3': 10, '4': 1, '5': 8, '10': 'hasScreenshot'},
    {'1': 'tab_count', '3': 11, '4': 1, '5': 13, '10': 'tabCount'},
    {'1': 'control_epoch', '3': 12, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'sub_action', '3': 13, '4': 1, '5': 9, '10': 'subAction'},
    {'1': 'preview_only', '3': 14, '4': 1, '5': 8, '10': 'previewOnly'},
  ],
};

/// Descriptor for `BrowserToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserToolDetailDescriptor = $convert.base64Decode(
    'ChFCcm93c2VyVG9vbERldGFpbBI5CgZhY3Rpb24YASABKA4yIS52ZXJkb3IuY29yZS52MS5Ccm'
    '93c2VyVG9vbEFjdGlvblIGYWN0aW9uEhUKBnRhYl9pZBgCIAEoCVIFdGFiSWQSIQoMZGlzcGxh'
    'eV9ob3N0GAMgASgJUgtkaXNwbGF5SG9zdBIdCgpwYWdlX3RpdGxlGAQgASgJUglwYWdlVGl0bG'
    'USHwoLdXJsX3N1bW1hcnkYBSABKAlSCnVybFN1bW1hcnkSIQoMdGFyZ2V0X2xhYmVsGAYgASgJ'
    'Ugt0YXJnZXRMYWJlbBJICg1jb250cm9sX3N0YXRlGAcgASgOMiMudmVyZG9yLmNvcmUudjEuQn'
    'Jvd3NlckNvbnRyb2xTdGF0ZVIMY29udHJvbFN0YXRlEiUKDnJlbGVhc2VfcmVhc29uGAggASgJ'
    'Ug1yZWxlYXNlUmVhc29uEh0KCmVycm9yX2NvZGUYCSABKAlSCWVycm9yQ29kZRIlCg5oYXNfc2'
    'NyZWVuc2hvdBgKIAEoCFINaGFzU2NyZWVuc2hvdBIbCgl0YWJfY291bnQYCyABKA1SCHRhYkNv'
    'dW50EiMKDWNvbnRyb2xfZXBvY2gYDCABKARSDGNvbnRyb2xFcG9jaBIdCgpzdWJfYWN0aW9uGA'
    '0gASgJUglzdWJBY3Rpb24SIQoMcHJldmlld19vbmx5GA4gASgIUgtwcmV2aWV3T25seQ==');

@$core.Deprecated('Use artifactToolDetailDescriptor instead')
const ArtifactToolDetail$json = {
  '1': 'ArtifactToolDetail',
  '2': [
    {
      '1': 'action',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArtifactToolAction',
      '10': 'action'
    },
    {'1': 'artifact_id', '3': 2, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'type_name', '3': 4, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'version', '3': 5, '4': 1, '5': 4, '10': 'version'},
    {'1': 'base_version', '3': 6, '4': 1, '5': 4, '10': 'baseVersion'},
    {'1': 'file_count', '3': 7, '4': 1, '5': 13, '10': 'fileCount'},
    {
      '1': 'changed_paths_count',
      '3': 8,
      '4': 1,
      '5': 13,
      '10': 'changedPathsCount'
    },
    {'1': 'conflict', '3': 9, '4': 1, '5': 8, '10': 'conflict'},
    {'1': 'latest_version', '3': 10, '4': 1, '5': 4, '10': 'latestVersion'},
    {'1': 'note', '3': 11, '4': 1, '5': 9, '10': 'note'},
    {'1': 'linked_mount_id', '3': 12, '4': 1, '5': 9, '10': 'linkedMountId'},
    {
      '1': 'linked_relative_path',
      '3': 13,
      '4': 1,
      '5': 9,
      '10': 'linkedRelativePath'
    },
    {
      '1': 'restored_from_version',
      '3': 14,
      '4': 1,
      '5': 4,
      '10': 'restoredFromVersion'
    },
    {'1': 'deleted', '3': 15, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'is_new_artifact', '3': 16, '4': 1, '5': 8, '10': 'isNewArtifact'},
  ],
};

/// Descriptor for `ArtifactToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactToolDetailDescriptor = $convert.base64Decode(
    'ChJBcnRpZmFjdFRvb2xEZXRhaWwSOgoGYWN0aW9uGAEgASgOMiIudmVyZG9yLmNvcmUudjEuQX'
    'J0aWZhY3RUb29sQWN0aW9uUgZhY3Rpb24SHwoLYXJ0aWZhY3RfaWQYAiABKAlSCmFydGlmYWN0'
    'SWQSFAoFdGl0bGUYAyABKAlSBXRpdGxlEhsKCXR5cGVfbmFtZRgEIAEoCVIIdHlwZU5hbWUSGA'
    'oHdmVyc2lvbhgFIAEoBFIHdmVyc2lvbhIhCgxiYXNlX3ZlcnNpb24YBiABKARSC2Jhc2VWZXJz'
    'aW9uEh0KCmZpbGVfY291bnQYByABKA1SCWZpbGVDb3VudBIuChNjaGFuZ2VkX3BhdGhzX2NvdW'
    '50GAggASgNUhFjaGFuZ2VkUGF0aHNDb3VudBIaCghjb25mbGljdBgJIAEoCFIIY29uZmxpY3QS'
    'JQoObGF0ZXN0X3ZlcnNpb24YCiABKARSDWxhdGVzdFZlcnNpb24SEgoEbm90ZRgLIAEoCVIEbm'
    '90ZRImCg9saW5rZWRfbW91bnRfaWQYDCABKAlSDWxpbmtlZE1vdW50SWQSMAoUbGlua2VkX3Jl'
    'bGF0aXZlX3BhdGgYDSABKAlSEmxpbmtlZFJlbGF0aXZlUGF0aBIyChVyZXN0b3JlZF9mcm9tX3'
    'ZlcnNpb24YDiABKARSE3Jlc3RvcmVkRnJvbVZlcnNpb24SGAoHZGVsZXRlZBgPIAEoCFIHZGVs'
    'ZXRlZBImCg9pc19uZXdfYXJ0aWZhY3QYECABKAhSDWlzTmV3QXJ0aWZhY3Q=');

@$core.Deprecated('Use commentToolDetailDescriptor instead')
const CommentToolDetail$json = {
  '1': 'CommentToolDetail',
  '2': [
    {
      '1': 'action',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentToolAction',
      '10': 'action'
    },
    {'1': 'artifact_id', '3': 2, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'file_path', '3': 3, '4': 1, '5': 9, '10': 'filePath'},
    {'1': 'thread_id', '3': 4, '4': 1, '5': 9, '10': 'threadId'},
    {'1': 'resolved', '3': 5, '4': 1, '5': 8, '10': 'resolved'},
    {'1': 'comment_count', '3': 6, '4': 1, '5': 13, '10': 'commentCount'},
    {'1': 'target_kind', '3': 7, '4': 1, '5': 9, '10': 'targetKind'},
    {'1': 'target_id', '3': 8, '4': 1, '5': 9, '10': 'targetId'},
    {'1': 'line_number', '3': 9, '4': 1, '5': 13, '10': 'lineNumber'},
  ],
};

/// Descriptor for `CommentToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentToolDetailDescriptor = $convert.base64Decode(
    'ChFDb21tZW50VG9vbERldGFpbBI5CgZhY3Rpb24YASABKA4yIS52ZXJkb3IuY29yZS52MS5Db2'
    '1tZW50VG9vbEFjdGlvblIGYWN0aW9uEh8KC2FydGlmYWN0X2lkGAIgASgJUgphcnRpZmFjdElk'
    'EhsKCWZpbGVfcGF0aBgDIAEoCVIIZmlsZVBhdGgSGwoJdGhyZWFkX2lkGAQgASgJUgh0aHJlYW'
    'RJZBIaCghyZXNvbHZlZBgFIAEoCFIIcmVzb2x2ZWQSIwoNY29tbWVudF9jb3VudBgGIAEoDVIM'
    'Y29tbWVudENvdW50Eh8KC3RhcmdldF9raW5kGAcgASgJUgp0YXJnZXRLaW5kEhsKCXRhcmdldF'
    '9pZBgIIAEoCVIIdGFyZ2V0SWQSHwoLbGluZV9udW1iZXIYCSABKA1SCmxpbmVOdW1iZXI=');

@$core.Deprecated('Use computerToolDetailDescriptor instead')
const ComputerToolDetail$json = {
  '1': 'ComputerToolDetail',
  '2': [
    {
      '1': 'action',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerToolAction',
      '10': 'action'
    },
    {'1': 'act_category', '3': 2, '4': 1, '5': 9, '10': 'actCategory'},
    {'1': 'app_display_name', '3': 3, '4': 1, '5': 9, '10': 'appDisplayName'},
    {'1': 'delivery', '3': 4, '4': 1, '5': 9, '10': 'delivery'},
    {'1': 'redacted', '3': 5, '4': 1, '5': 8, '10': 'redacted'},
  ],
};

/// Descriptor for `ComputerToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerToolDetailDescriptor = $convert.base64Decode(
    'ChJDb21wdXRlclRvb2xEZXRhaWwSOgoGYWN0aW9uGAEgASgOMiIudmVyZG9yLmNvcmUudjEuQ2'
    '9tcHV0ZXJUb29sQWN0aW9uUgZhY3Rpb24SIQoMYWN0X2NhdGVnb3J5GAIgASgJUgthY3RDYXRl'
    'Z29yeRIoChBhcHBfZGlzcGxheV9uYW1lGAMgASgJUg5hcHBEaXNwbGF5TmFtZRIaCghkZWxpdm'
    'VyeRgEIAEoCVIIZGVsaXZlcnkSGgoIcmVkYWN0ZWQYBSABKAhSCHJlZGFjdGVk');

@$core.Deprecated('Use subsessionToolDetailDescriptor instead')
const SubsessionToolDetail$json = {
  '1': 'SubsessionToolDetail',
  '2': [
    {'1': 'action', '3': 1, '4': 1, '5': 9, '10': 'action'},
    {'1': 'target_session_id', '3': 2, '4': 1, '5': 9, '10': 'targetSessionId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'provider_id', '3': 4, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_id', '3': 5, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'isolated_worktree',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'isolatedWorktree'
    },
    {'1': 'subsession_state', '3': 7, '4': 1, '5': 9, '10': 'subsessionState'},
    {'1': 'handover_to_user', '3': 8, '4': 1, '5': 8, '10': 'handoverToUser'},
    {'1': 'item_count', '3': 9, '4': 1, '5': 13, '10': 'itemCount'},
  ],
};

/// Descriptor for `SubsessionToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subsessionToolDetailDescriptor = $convert.base64Decode(
    'ChRTdWJzZXNzaW9uVG9vbERldGFpbBIWCgZhY3Rpb24YASABKAlSBmFjdGlvbhIqChF0YXJnZX'
    'Rfc2Vzc2lvbl9pZBgCIAEoCVIPdGFyZ2V0U2Vzc2lvbklkEhQKBXRpdGxlGAMgASgJUgV0aXRs'
    'ZRIfCgtwcm92aWRlcl9pZBgEIAEoCVIKcHJvdmlkZXJJZBIZCghtb2RlbF9pZBgFIAEoCVIHbW'
    '9kZWxJZBIrChFpc29sYXRlZF93b3JrdHJlZRgGIAEoCFIQaXNvbGF0ZWRXb3JrdHJlZRIpChBz'
    'dWJzZXNzaW9uX3N0YXRlGAcgASgJUg9zdWJzZXNzaW9uU3RhdGUSKAoQaGFuZG92ZXJfdG9fdX'
    'NlchgIIAEoCFIOaGFuZG92ZXJUb1VzZXISHQoKaXRlbV9jb3VudBgJIAEoDVIJaXRlbUNvdW50');

@$core.Deprecated('Use workspaceMountToolDetailDescriptor instead')
const WorkspaceMountToolDetail$json = {
  '1': 'WorkspaceMountToolDetail',
  '2': [
    {'1': 'action', '3': 1, '4': 1, '5': 9, '10': 'action'},
    {'1': 'workspace_name', '3': 2, '4': 1, '5': 9, '10': 'workspaceName'},
    {
      '1': 'repo_display_names',
      '3': 3,
      '4': 3,
      '5': 9,
      '10': 'repoDisplayNames'
    },
    {'1': 'total_item_count', '3': 4, '4': 1, '5': 13, '10': 'totalItemCount'},
    {'1': 'branch_summary', '3': 5, '4': 1, '5': 9, '10': 'branchSummary'},
  ],
};

/// Descriptor for `WorkspaceMountToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workspaceMountToolDetailDescriptor = $convert.base64Decode(
    'ChhXb3Jrc3BhY2VNb3VudFRvb2xEZXRhaWwSFgoGYWN0aW9uGAEgASgJUgZhY3Rpb24SJQoOd2'
    '9ya3NwYWNlX25hbWUYAiABKAlSDXdvcmtzcGFjZU5hbWUSLAoScmVwb19kaXNwbGF5X25hbWVz'
    'GAMgAygJUhByZXBvRGlzcGxheU5hbWVzEigKEHRvdGFsX2l0ZW1fY291bnQYBCABKA1SDnRvdG'
    'FsSXRlbUNvdW50EiUKDmJyYW5jaF9zdW1tYXJ5GAUgASgJUg1icmFuY2hTdW1tYXJ5');

@$core.Deprecated('Use automationToolDetailDescriptor instead')
const AutomationToolDetail$json = {
  '1': 'AutomationToolDetail',
  '2': [
    {'1': 'action', '3': 1, '4': 1, '5': 9, '10': 'action'},
    {'1': 'schedule_id', '3': 2, '4': 1, '5': 9, '10': 'scheduleId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'run_id', '3': 4, '4': 1, '5': 9, '10': 'runId'},
    {'1': 'status', '3': 5, '4': 1, '5': 9, '10': 'status'},
    {'1': 'trigger_kind', '3': 6, '4': 1, '5': 9, '10': 'triggerKind'},
  ],
};

/// Descriptor for `AutomationToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationToolDetailDescriptor = $convert.base64Decode(
    'ChRBdXRvbWF0aW9uVG9vbERldGFpbBIWCgZhY3Rpb24YASABKAlSBmFjdGlvbhIfCgtzY2hlZH'
    'VsZV9pZBgCIAEoCVIKc2NoZWR1bGVJZBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSFQoGcnVuX2lk'
    'GAQgASgJUgVydW5JZBIWCgZzdGF0dXMYBSABKAlSBnN0YXR1cxIhCgx0cmlnZ2VyX2tpbmQYBi'
    'ABKAlSC3RyaWdnZXJLaW5k');

@$core.Deprecated('Use skillToolDetailDescriptor instead')
const SkillToolDetail$json = {
  '1': 'SkillToolDetail',
  '2': [
    {'1': 'action', '3': 1, '4': 1, '5': 9, '10': 'action'},
    {'1': 'skill_name', '3': 2, '4': 1, '5': 9, '10': 'skillName'},
    {'1': 'skill_count', '3': 3, '4': 1, '5': 13, '10': 'skillCount'},
    {'1': 'content_bytes', '3': 4, '4': 1, '5': 4, '10': 'contentBytes'},
  ],
};

/// Descriptor for `SkillToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List skillToolDetailDescriptor = $convert.base64Decode(
    'Cg9Ta2lsbFRvb2xEZXRhaWwSFgoGYWN0aW9uGAEgASgJUgZhY3Rpb24SHQoKc2tpbGxfbmFtZR'
    'gCIAEoCVIJc2tpbGxOYW1lEh8KC3NraWxsX2NvdW50GAMgASgNUgpza2lsbENvdW50EiMKDWNv'
    'bnRlbnRfYnl0ZXMYBCABKARSDGNvbnRlbnRCeXRlcw==');

@$core.Deprecated('Use sessionMetaToolDetailDescriptor instead')
const SessionMetaToolDetail$json = {
  '1': 'SessionMetaToolDetail',
  '2': [
    {'1': 'action', '3': 1, '4': 1, '5': 9, '10': 'action'},
    {'1': 'tag_names', '3': 2, '4': 3, '5': 9, '10': 'tagNames'},
    {'1': 'proposed_name', '3': 3, '4': 1, '5': 9, '10': 'proposedName'},
    {'1': 'worktree_action', '3': 4, '4': 1, '5': 9, '10': 'worktreeAction'},
    {'1': 'sub_action', '3': 5, '4': 1, '5': 9, '10': 'subAction'},
  ],
};

/// Descriptor for `SessionMetaToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionMetaToolDetailDescriptor = $convert.base64Decode(
    'ChVTZXNzaW9uTWV0YVRvb2xEZXRhaWwSFgoGYWN0aW9uGAEgASgJUgZhY3Rpb24SGwoJdGFnX2'
    '5hbWVzGAIgAygJUgh0YWdOYW1lcxIjCg1wcm9wb3NlZF9uYW1lGAMgASgJUgxwcm9wb3NlZE5h'
    'bWUSJwoPd29ya3RyZWVfYWN0aW9uGAQgASgJUg53b3JrdHJlZUFjdGlvbhIdCgpzdWJfYWN0aW'
    '9uGAUgASgJUglzdWJBY3Rpb24=');

@$core.Deprecated('Use pluginToolBadgeDescriptor instead')
const PluginToolBadge$json = {
  '1': 'PluginToolBadge',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'tone', '3': 2, '4': 1, '5': 9, '10': 'tone'},
  ],
};

/// Descriptor for `PluginToolBadge`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolBadgeDescriptor = $convert.base64Decode(
    'Cg9QbHVnaW5Ub29sQmFkZ2USFAoFbGFiZWwYASABKAlSBWxhYmVsEhIKBHRvbmUYAiABKAlSBH'
    'RvbmU=');

@$core.Deprecated('Use pluginToolFieldDescriptor instead')
const PluginToolField$json = {
  '1': 'PluginToolField',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
    {'1': 'tone', '3': 3, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'monospace', '3': 4, '4': 1, '5': 8, '10': 'monospace'},
  ],
};

/// Descriptor for `PluginToolField`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolFieldDescriptor = $convert.base64Decode(
    'Cg9QbHVnaW5Ub29sRmllbGQSFAoFbGFiZWwYASABKAlSBWxhYmVsEhQKBXZhbHVlGAIgASgJUg'
    'V2YWx1ZRISCgR0b25lGAMgASgJUgR0b25lEhwKCW1vbm9zcGFjZRgEIAEoCFIJbW9ub3NwYWNl');

@$core.Deprecated('Use pluginToolActionDescriptor instead')
const PluginToolAction$json = {
  '1': 'PluginToolAction',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'tone', '3': 4, '4': 1, '5': 9, '10': 'tone'},
    {
      '1': 'kind',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginToolActionKind',
      '10': 'kind'
    },
    {'1': 'target_id', '3': 6, '4': 1, '5': 9, '10': 'targetId'},
    {'1': 'payload_json', '3': 7, '4': 1, '5': 9, '10': 'payloadJson'},
    {
      '1': 'requires_confirmation',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'requiresConfirmation'
    },
  ],
};

/// Descriptor for `PluginToolAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolActionDescriptor = $convert.base64Decode(
    'ChBQbHVnaW5Ub29sQWN0aW9uEg4KAmlkGAEgASgJUgJpZBIUCgVsYWJlbBgCIAEoCVIFbGFiZW'
    'wSEgoEaWNvbhgDIAEoCVIEaWNvbhISCgR0b25lGAQgASgJUgR0b25lEjgKBGtpbmQYBSABKA4y'
    'JC52ZXJkb3IuY29yZS52MS5QbHVnaW5Ub29sQWN0aW9uS2luZFIEa2luZBIbCgl0YXJnZXRfaW'
    'QYBiABKAlSCHRhcmdldElkEiEKDHBheWxvYWRfanNvbhgHIAEoCVILcGF5bG9hZEpzb24SMwoV'
    'cmVxdWlyZXNfY29uZmlybWF0aW9uGAggASgIUhRyZXF1aXJlc0NvbmZpcm1hdGlvbg==');

@$core.Deprecated('Use pluginToolDetailDescriptor instead')
const PluginToolDetail$json = {
  '1': 'PluginToolDetail',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'plugin_display_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'tool_name', '3': 3, '4': 1, '5': 9, '10': 'toolName'},
    {
      '1': 'requires_approval',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'requiresApproval'
    },
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 6, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'icon', '3': 7, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'tone', '3': 8, '4': 1, '5': 9, '10': 'tone'},
    {
      '1': 'badges',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolBadge',
      '10': 'badges'
    },
    {
      '1': 'fields',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolField',
      '10': 'fields'
    },
    {
      '1': 'actions',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolAction',
      '10': 'actions'
    },
    {
      '1': 'compact_sdui_title',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'compactSduiTitle'
    },
    {
      '1': 'compact_sdui_json',
      '3': 13,
      '4': 1,
      '5': 9,
      '10': 'compactSduiJson'
    },
    {
      '1': 'has_live_progress',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'hasLiveProgress'
    },
    {
      '1': 'card_schema_version',
      '3': 15,
      '4': 1,
      '5': 13,
      '10': 'cardSchemaVersion'
    },
  ],
};

/// Descriptor for `PluginToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolDetailDescriptor = $convert.base64Decode(
    'ChBQbHVnaW5Ub29sRGV0YWlsEhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSWQSLgoTcGx1Z2'
    'luX2Rpc3BsYXlfbmFtZRgCIAEoCVIRcGx1Z2luRGlzcGxheU5hbWUSGwoJdG9vbF9uYW1lGAMg'
    'ASgJUgh0b29sTmFtZRIrChFyZXF1aXJlc19hcHByb3ZhbBgEIAEoCFIQcmVxdWlyZXNBcHByb3'
    'ZhbBIUCgV0aXRsZRgFIAEoCVIFdGl0bGUSGgoIc3VidGl0bGUYBiABKAlSCHN1YnRpdGxlEhIK'
    'BGljb24YByABKAlSBGljb24SEgoEdG9uZRgIIAEoCVIEdG9uZRI3CgZiYWRnZXMYCSADKAsyHy'
    '52ZXJkb3IuY29yZS52MS5QbHVnaW5Ub29sQmFkZ2VSBmJhZGdlcxI3CgZmaWVsZHMYCiADKAsy'
    'Hy52ZXJkb3IuY29yZS52MS5QbHVnaW5Ub29sRmllbGRSBmZpZWxkcxI6CgdhY3Rpb25zGAsgAy'
    'gLMiAudmVyZG9yLmNvcmUudjEuUGx1Z2luVG9vbEFjdGlvblIHYWN0aW9ucxIsChJjb21wYWN0'
    'X3NkdWlfdGl0bGUYDCABKAlSEGNvbXBhY3RTZHVpVGl0bGUSKgoRY29tcGFjdF9zZHVpX2pzb2'
    '4YDSABKAlSD2NvbXBhY3RTZHVpSnNvbhIqChFoYXNfbGl2ZV9wcm9ncmVzcxgOIAEoCFIPaGFz'
    'TGl2ZVByb2dyZXNzEi4KE2NhcmRfc2NoZW1hX3ZlcnNpb24YDyABKA1SEWNhcmRTY2hlbWFWZX'
    'JzaW9u');

@$core.Deprecated('Use quickShellReadToolDetailDescriptor instead')
const QuickShellReadToolDetail$json = {
  '1': 'QuickShellReadToolDetail',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'command_summary', '3': 2, '4': 1, '5': 9, '10': 'commandSummary'},
    {'1': 'start_line', '3': 3, '4': 1, '5': 13, '10': 'startLine'},
    {'1': 'end_line', '3': 4, '4': 1, '5': 13, '10': 'endLine'},
    {'1': 'total_lines', '3': 5, '4': 1, '5': 13, '10': 'totalLines'},
    {'1': 'grep_query', '3': 6, '4': 1, '5': 9, '10': 'grepQuery'},
    {'1': 'returned_bytes', '3': 7, '4': 1, '5': 13, '10': 'returnedBytes'},
    {'1': 'truncated', '3': 8, '4': 1, '5': 8, '10': 'truncated'},
  ],
};

/// Descriptor for `QuickShellReadToolDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quickShellReadToolDetailDescriptor = $convert.base64Decode(
    'ChhRdWlja1NoZWxsUmVhZFRvb2xEZXRhaWwSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEicKD2'
    'NvbW1hbmRfc3VtbWFyeRgCIAEoCVIOY29tbWFuZFN1bW1hcnkSHQoKc3RhcnRfbGluZRgDIAEo'
    'DVIJc3RhcnRMaW5lEhkKCGVuZF9saW5lGAQgASgNUgdlbmRMaW5lEh8KC3RvdGFsX2xpbmVzGA'
    'UgASgNUgp0b3RhbExpbmVzEh0KCmdyZXBfcXVlcnkYBiABKAlSCWdyZXBRdWVyeRIlCg5yZXR1'
    'cm5lZF9ieXRlcxgHIAEoDVINcmV0dXJuZWRCeXRlcxIcCgl0cnVuY2F0ZWQYCCABKAhSCXRydW'
    '5jYXRlZA==');

@$core.Deprecated('Use toolInvocationMetaDescriptor instead')
const ToolInvocationMeta$json = {
  '1': 'ToolInvocationMeta',
  '2': [
    {
      '1': 'origin',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ToolOrigin',
      '10': 'origin'
    },
    {'1': 'canonical_name', '3': 2, '4': 1, '5': 9, '10': 'canonicalName'},
    {'1': 'server_id', '3': 3, '4': 1, '5': 9, '10': 'serverId'},
    {
      '1': 'native_domain',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.NativeToolDomain',
      '10': 'nativeDomain'
    },
    {'1': 'native_action', '3': 5, '4': 1, '5': 9, '10': 'nativeAction'},
    {
      '1': 'native_execution_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'nativeExecutionId'
    },
    {
      '1': 'phase',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.NativeToolPhase',
      '10': 'phase'
    },
    {'1': 'synthetic', '3': 8, '4': 1, '5': 8, '10': 'synthetic'},
    {
      '1': 'browser',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserToolDetail',
      '9': 0,
      '10': 'browser'
    },
    {
      '1': 'artifact',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactToolDetail',
      '9': 0,
      '10': 'artifact'
    },
    {
      '1': 'comment',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentToolDetail',
      '9': 0,
      '10': 'comment'
    },
    {
      '1': 'computer',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerToolDetail',
      '9': 0,
      '10': 'computer'
    },
    {
      '1': 'subsession',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubsessionToolDetail',
      '9': 0,
      '10': 'subsession'
    },
    {
      '1': 'workspace_mount',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WorkspaceMountToolDetail',
      '9': 0,
      '10': 'workspaceMount'
    },
    {
      '1': 'automation',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationToolDetail',
      '9': 0,
      '10': 'automation'
    },
    {
      '1': 'skill',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SkillToolDetail',
      '9': 0,
      '10': 'skill'
    },
    {
      '1': 'session_meta',
      '3': 28,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionMetaToolDetail',
      '9': 0,
      '10': 'sessionMeta'
    },
    {
      '1': 'plugin',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolDetail',
      '9': 0,
      '10': 'plugin'
    },
    {
      '1': 'quick_shell_read',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QuickShellReadToolDetail',
      '9': 0,
      '10': 'quickShellRead'
    },
  ],
  '8': [
    {'1': 'detail'},
  ],
};

/// Descriptor for `ToolInvocationMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolInvocationMetaDescriptor = $convert.base64Decode(
    'ChJUb29sSW52b2NhdGlvbk1ldGESMgoGb3JpZ2luGAEgASgOMhoudmVyZG9yLmNvcmUudjEuVG'
    '9vbE9yaWdpblIGb3JpZ2luEiUKDmNhbm9uaWNhbF9uYW1lGAIgASgJUg1jYW5vbmljYWxOYW1l'
    'EhsKCXNlcnZlcl9pZBgDIAEoCVIIc2VydmVySWQSRQoNbmF0aXZlX2RvbWFpbhgEIAEoDjIgLn'
    'ZlcmRvci5jb3JlLnYxLk5hdGl2ZVRvb2xEb21haW5SDG5hdGl2ZURvbWFpbhIjCg1uYXRpdmVf'
    'YWN0aW9uGAUgASgJUgxuYXRpdmVBY3Rpb24SLgoTbmF0aXZlX2V4ZWN1dGlvbl9pZBgGIAEoCV'
    'IRbmF0aXZlRXhlY3V0aW9uSWQSNQoFcGhhc2UYByABKA4yHy52ZXJkb3IuY29yZS52MS5OYXRp'
    'dmVUb29sUGhhc2VSBXBoYXNlEhwKCXN5bnRoZXRpYxgIIAEoCFIJc3ludGhldGljEj0KB2Jyb3'
    'dzZXIYFCABKAsyIS52ZXJkb3IuY29yZS52MS5Ccm93c2VyVG9vbERldGFpbEgAUgdicm93c2Vy'
    'EkAKCGFydGlmYWN0GBUgASgLMiIudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3RUb29sRGV0YWlsSA'
    'BSCGFydGlmYWN0Ej0KB2NvbW1lbnQYFiABKAsyIS52ZXJkb3IuY29yZS52MS5Db21tZW50VG9v'
    'bERldGFpbEgAUgdjb21tZW50EkAKCGNvbXB1dGVyGBcgASgLMiIudmVyZG9yLmNvcmUudjEuQ2'
    '9tcHV0ZXJUb29sRGV0YWlsSABSCGNvbXB1dGVyEkYKCnN1YnNlc3Npb24YGCABKAsyJC52ZXJk'
    'b3IuY29yZS52MS5TdWJzZXNzaW9uVG9vbERldGFpbEgAUgpzdWJzZXNzaW9uElMKD3dvcmtzcG'
    'FjZV9tb3VudBgZIAEoCzIoLnZlcmRvci5jb3JlLnYxLldvcmtzcGFjZU1vdW50VG9vbERldGFp'
    'bEgAUg53b3Jrc3BhY2VNb3VudBJGCgphdXRvbWF0aW9uGBogASgLMiQudmVyZG9yLmNvcmUudj'
    'EuQXV0b21hdGlvblRvb2xEZXRhaWxIAFIKYXV0b21hdGlvbhI3CgVza2lsbBgbIAEoCzIfLnZl'
    'cmRvci5jb3JlLnYxLlNraWxsVG9vbERldGFpbEgAUgVza2lsbBJKCgxzZXNzaW9uX21ldGEYHC'
    'ABKAsyJS52ZXJkb3IuY29yZS52MS5TZXNzaW9uTWV0YVRvb2xEZXRhaWxIAFILc2Vzc2lvbk1l'
    'dGESOgoGcGx1Z2luGB0gASgLMiAudmVyZG9yLmNvcmUudjEuUGx1Z2luVG9vbERldGFpbEgAUg'
    'ZwbHVnaW4SVAoQcXVpY2tfc2hlbGxfcmVhZBgeIAEoCzIoLnZlcmRvci5jb3JlLnYxLlF1aWNr'
    'U2hlbGxSZWFkVG9vbERldGFpbEgAUg5xdWlja1NoZWxsUmVhZEIICgZkZXRhaWw=');

@$core.Deprecated('Use nativeToolUpdatedEventDescriptor instead')
const NativeToolUpdatedEvent$json = {
  '1': 'NativeToolUpdatedEvent',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {
      '1': 'native_execution_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'nativeExecutionId'
    },
    {'1': 'subagent_id', '3': 3, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'tool_meta',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
  ],
};

/// Descriptor for `NativeToolUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List nativeToolUpdatedEventDescriptor = $convert.base64Decode(
    'ChZOYXRpdmVUb29sVXBkYXRlZEV2ZW50EiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbG'
    'xJZBIuChNuYXRpdmVfZXhlY3V0aW9uX2lkGAIgASgJUhFuYXRpdmVFeGVjdXRpb25JZBIfCgtz'
    'dWJhZ2VudF9pZBgDIAEoCVIKc3ViYWdlbnRJZBI/Cgl0b29sX21ldGEYBCABKAsyIi52ZXJkb3'
    'IuY29yZS52MS5Ub29sSW52b2NhdGlvbk1ldGFSCHRvb2xNZXRh');
