// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/browser.proto.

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

@$core.Deprecated('Use browserControlStateDescriptor instead')
const BrowserControlState$json = {
  '1': 'BrowserControlState',
  '2': [
    {'1': 'BROWSER_CONTROL_STATE_UNSPECIFIED', '2': 0},
    {'1': 'BROWSER_CONTROL_STATE_IDLE', '2': 1},
    {'1': 'BROWSER_CONTROL_STATE_AGENT_CONTROLLED', '2': 2},
    {'1': 'BROWSER_CONTROL_STATE_PAUSED_BY_HUMAN', '2': 3},
    {'1': 'BROWSER_CONTROL_STATE_PAUSED_BY_DEVTOOLS', '2': 4},
    {'1': 'BROWSER_CONTROL_STATE_AGENT_STANDBY', '2': 5},
  ],
};

/// Descriptor for `BrowserControlState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List browserControlStateDescriptor = $convert.base64Decode(
    'ChNCcm93c2VyQ29udHJvbFN0YXRlEiUKIUJST1dTRVJfQ09OVFJPTF9TVEFURV9VTlNQRUNJRk'
    'lFRBAAEh4KGkJST1dTRVJfQ09OVFJPTF9TVEFURV9JRExFEAESKgomQlJPV1NFUl9DT05UUk9M'
    'X1NUQVRFX0FHRU5UX0NPTlRST0xMRUQQAhIpCiVCUk9XU0VSX0NPTlRST0xfU1RBVEVfUEFVU0'
    'VEX0JZX0hVTUFOEAMSLAooQlJPV1NFUl9DT05UUk9MX1NUQVRFX1BBVVNFRF9CWV9ERVZUT09M'
    'UxAEEicKI0JST1dTRVJfQ09OVFJPTF9TVEFURV9BR0VOVF9TVEFOREJZEAU=');

@$core.Deprecated('Use browserClientHelloDescriptor instead')
const BrowserClientHello$json = {
  '1': 'BrowserClientHello',
  '2': [
    {'1': 'client_id', '3': 1, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'client_kind', '3': 2, '4': 1, '5': 9, '10': 'clientKind'},
    {'1': 'active_session_id', '3': 3, '4': 1, '5': 9, '10': 'activeSessionId'},
    {'1': 'capabilities', '3': 4, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'max_surfaces', '3': 5, '4': 1, '5': 13, '10': 'maxSurfaces'},
    {
      '1': 'connection_generation',
      '3': 6,
      '4': 1,
      '5': 4,
      '10': 'connectionGeneration'
    },
    {
      '1': 'initial_tabs',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BrowserTabBinding',
      '10': 'initialTabs'
    },
  ],
};

/// Descriptor for `BrowserClientHello`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserClientHelloDescriptor = $convert.base64Decode(
    'ChJCcm93c2VyQ2xpZW50SGVsbG8SGwoJY2xpZW50X2lkGAEgASgJUghjbGllbnRJZBIfCgtjbG'
    'llbnRfa2luZBgCIAEoCVIKY2xpZW50S2luZBIqChFhY3RpdmVfc2Vzc2lvbl9pZBgDIAEoCVIP'
    'YWN0aXZlU2Vzc2lvbklkEiIKDGNhcGFiaWxpdGllcxgEIAMoCVIMY2FwYWJpbGl0aWVzEiEKDG'
    '1heF9zdXJmYWNlcxgFIAEoDVILbWF4U3VyZmFjZXMSMwoVY29ubmVjdGlvbl9nZW5lcmF0aW9u'
    'GAYgASgEUhRjb25uZWN0aW9uR2VuZXJhdGlvbhJECgxpbml0aWFsX3RhYnMYByADKAsyIS52ZX'
    'Jkb3IuY29yZS52MS5Ccm93c2VyVGFiQmluZGluZ1ILaW5pdGlhbFRhYnM=');

@$core.Deprecated('Use browserClientHeartbeatDescriptor instead')
const BrowserClientHeartbeat$json = {
  '1': 'BrowserClientHeartbeat',
  '2': [
    {'1': 'active_session_id', '3': 1, '4': 1, '5': 9, '10': 'activeSessionId'},
    {
      '1': 'tabs',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BrowserTabBinding',
      '10': 'tabs'
    },
    {
      '1': 'connection_generation',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'connectionGeneration'
    },
  ],
};

/// Descriptor for `BrowserClientHeartbeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserClientHeartbeatDescriptor = $convert.base64Decode(
    'ChZCcm93c2VyQ2xpZW50SGVhcnRiZWF0EioKEWFjdGl2ZV9zZXNzaW9uX2lkGAEgASgJUg9hY3'
    'RpdmVTZXNzaW9uSWQSNQoEdGFicxgCIAMoCzIhLnZlcmRvci5jb3JlLnYxLkJyb3dzZXJUYWJC'
    'aW5kaW5nUgR0YWJzEjMKFWNvbm5lY3Rpb25fZ2VuZXJhdGlvbhgDIAEoBFIUY29ubmVjdGlvbk'
    'dlbmVyYXRpb24=');

@$core.Deprecated('Use browserTabBindingDescriptor instead')
const BrowserTabBinding$json = {
  '1': 'BrowserTabBinding',
  '2': [
    {'1': 'tab_id', '3': 1, '4': 1, '5': 9, '10': 'tabId'},
    {'1': 'owner_session_id', '3': 2, '4': 1, '5': 9, '10': 'ownerSessionId'},
    {
      '1': 'handed_off_from_user',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'handedOffFromUser'
    },
    {
      '1': 'control_state',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.BrowserControlState',
      '10': 'controlState'
    },
    {'1': 'control_epoch', '3': 5, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'display_host', '3': 6, '4': 1, '5': 9, '10': 'displayHost'},
    {'1': 'title', '3': 7, '4': 1, '5': 9, '10': 'title'},
    {'1': 'pause_reason', '3': 8, '4': 1, '5': 9, '10': 'pauseReason'},
  ],
};

/// Descriptor for `BrowserTabBinding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserTabBindingDescriptor = $convert.base64Decode(
    'ChFCcm93c2VyVGFiQmluZGluZxIVCgZ0YWJfaWQYASABKAlSBXRhYklkEigKEG93bmVyX3Nlc3'
    'Npb25faWQYAiABKAlSDm93bmVyU2Vzc2lvbklkEi8KFGhhbmRlZF9vZmZfZnJvbV91c2VyGAMg'
    'ASgIUhFoYW5kZWRPZmZGcm9tVXNlchJICg1jb250cm9sX3N0YXRlGAQgASgOMiMudmVyZG9yLm'
    'NvcmUudjEuQnJvd3NlckNvbnRyb2xTdGF0ZVIMY29udHJvbFN0YXRlEiMKDWNvbnRyb2xfZXBv'
    'Y2gYBSABKARSDGNvbnRyb2xFcG9jaBIhCgxkaXNwbGF5X2hvc3QYBiABKAlSC2Rpc3BsYXlIb3'
    'N0EhQKBXRpdGxlGAcgASgJUgV0aXRsZRIhCgxwYXVzZV9yZWFzb24YCCABKAlSC3BhdXNlUmVh'
    'c29u');

@$core.Deprecated('Use browserCommandRequestDescriptor instead')
const BrowserCommandRequest$json = {
  '1': 'BrowserCommandRequest',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'tab_id', '3': 3, '4': 1, '5': 9, '10': 'tabId'},
    {'1': 'action', '3': 4, '4': 1, '5': 9, '10': 'action'},
    {'1': 'payload_json', '3': 5, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'timeout_ms', '3': 6, '4': 1, '5': 13, '10': 'timeoutMs'},
    {
      '1': 'expected_control_epoch',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'expectedControlEpoch'
    },
  ],
};

/// Descriptor for `BrowserCommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserCommandRequestDescriptor = $convert.base64Decode(
    'ChVCcm93c2VyQ29tbWFuZFJlcXVlc3QSHQoKcmVxdWVzdF9pZBgBIAEoCVIJcmVxdWVzdElkEh'
    '0KCnNlc3Npb25faWQYAiABKAlSCXNlc3Npb25JZBIVCgZ0YWJfaWQYAyABKAlSBXRhYklkEhYK'
    'BmFjdGlvbhgEIAEoCVIGYWN0aW9uEiEKDHBheWxvYWRfanNvbhgFIAEoCVILcGF5bG9hZEpzb2'
    '4SHQoKdGltZW91dF9tcxgGIAEoDVIJdGltZW91dE1zEjQKFmV4cGVjdGVkX2NvbnRyb2xfZXBv'
    'Y2gYByABKARSFGV4cGVjdGVkQ29udHJvbEVwb2No');

@$core.Deprecated('Use cancelBrowserCommandDescriptor instead')
const CancelBrowserCommand$json = {
  '1': 'CancelBrowserCommand',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `CancelBrowserCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelBrowserCommandDescriptor = $convert.base64Decode(
    'ChRDYW5jZWxCcm93c2VyQ29tbWFuZBIdCgpyZXF1ZXN0X2lkGAEgASgJUglyZXF1ZXN0SWQSFg'
    'oGcmVhc29uGAIgASgJUgZyZWFzb24=');

@$core.Deprecated('Use browserCommandResponseDescriptor instead')
const BrowserCommandResponse$json = {
  '1': 'BrowserCommandResponse',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'ok', '3': 2, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'error_code', '3': 3, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'error_message', '3': 4, '4': 1, '5': 9, '10': 'errorMessage'},
    {'1': 'result_json', '3': 5, '4': 1, '5': 9, '10': 'resultJson'},
    {'1': 'image_png', '3': 6, '4': 1, '5': 12, '10': 'imagePng'},
  ],
};

/// Descriptor for `BrowserCommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserCommandResponseDescriptor = $convert.base64Decode(
    'ChZCcm93c2VyQ29tbWFuZFJlc3BvbnNlEh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZB'
    'IOCgJvaxgCIAEoCFICb2sSHQoKZXJyb3JfY29kZRgDIAEoCVIJZXJyb3JDb2RlEiMKDWVycm9y'
    'X21lc3NhZ2UYBCABKAlSDGVycm9yTWVzc2FnZRIfCgtyZXN1bHRfanNvbhgFIAEoCVIKcmVzdW'
    'x0SnNvbhIbCglpbWFnZV9wbmcYBiABKAxSCGltYWdlUG5n');

@$core.Deprecated('Use browserClientFrameDescriptor instead')
const BrowserClientFrame$json = {
  '1': 'BrowserClientFrame',
  '2': [
    {
      '1': 'hello',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserClientHello',
      '9': 0,
      '10': 'hello'
    },
    {
      '1': 'heartbeat',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserClientHeartbeat',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'command_response',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserCommandResponse',
      '9': 0,
      '10': 'commandResponse'
    },
    {
      '1': 'tab_state_changed',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserTabBinding',
      '9': 0,
      '10': 'tabStateChanged'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `BrowserClientFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserClientFrameDescriptor = $convert.base64Decode(
    'ChJCcm93c2VyQ2xpZW50RnJhbWUSOgoFaGVsbG8YASABKAsyIi52ZXJkb3IuY29yZS52MS5Ccm'
    '93c2VyQ2xpZW50SGVsbG9IAFIFaGVsbG8SRgoJaGVhcnRiZWF0GAIgASgLMiYudmVyZG9yLmNv'
    'cmUudjEuQnJvd3NlckNsaWVudEhlYXJ0YmVhdEgAUgloZWFydGJlYXQSUwoQY29tbWFuZF9yZX'
    'Nwb25zZRgDIAEoCzImLnZlcmRvci5jb3JlLnYxLkJyb3dzZXJDb21tYW5kUmVzcG9uc2VIAFIP'
    'Y29tbWFuZFJlc3BvbnNlEk8KEXRhYl9zdGF0ZV9jaGFuZ2VkGAQgASgLMiEudmVyZG9yLmNvcm'
    'UudjEuQnJvd3NlclRhYkJpbmRpbmdIAFIPdGFiU3RhdGVDaGFuZ2VkQgkKB3BheWxvYWQ=');

@$core.Deprecated('Use browserDaemonFrameDescriptor instead')
const BrowserDaemonFrame$json = {
  '1': 'BrowserDaemonFrame',
  '2': [
    {
      '1': 'command_request',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserCommandRequest',
      '9': 0,
      '10': 'commandRequest'
    },
    {
      '1': 'control_directive',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UpdateBrowserTabControlRequest',
      '9': 0,
      '10': 'controlDirective'
    },
    {
      '1': 'cancel_command',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CancelBrowserCommand',
      '9': 0,
      '10': 'cancelCommand'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `BrowserDaemonFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserDaemonFrameDescriptor = $convert.base64Decode(
    'ChJCcm93c2VyRGFlbW9uRnJhbWUSUAoPY29tbWFuZF9yZXF1ZXN0GAEgASgLMiUudmVyZG9yLm'
    'NvcmUudjEuQnJvd3NlckNvbW1hbmRSZXF1ZXN0SABSDmNvbW1hbmRSZXF1ZXN0El0KEWNvbnRy'
    'b2xfZGlyZWN0aXZlGAIgASgLMi4udmVyZG9yLmNvcmUudjEuVXBkYXRlQnJvd3NlclRhYkNvbn'
    'Ryb2xSZXF1ZXN0SABSEGNvbnRyb2xEaXJlY3RpdmUSTQoOY2FuY2VsX2NvbW1hbmQYAyABKAsy'
    'JC52ZXJkb3IuY29yZS52MS5DYW5jZWxCcm93c2VyQ29tbWFuZEgAUg1jYW5jZWxDb21tYW5kQg'
    'kKB3BheWxvYWQ=');

@$core.Deprecated('Use getBrowserControlStatusRequestDescriptor instead')
const GetBrowserControlStatusRequest$json = {
  '1': 'GetBrowserControlStatusRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `GetBrowserControlStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBrowserControlStatusRequestDescriptor =
    $convert.base64Decode(
        'Ch5HZXRCcm93c2VyQ29udHJvbFN0YXR1c1JlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2'
        'Vzc2lvbklk');

@$core.Deprecated('Use getBrowserControlStatusResponseDescriptor instead')
const GetBrowserControlStatusResponse$json = {
  '1': 'GetBrowserControlStatusResponse',
  '2': [
    {
      '1': 'desktop_client_available',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'desktopClientAvailable'
    },
    {
      '1': 'browser_use_enabled',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'browserUseEnabled'
    },
    {'1': 'full_cdp_enabled', '3': 3, '4': 1, '5': 8, '10': 'fullCdpEnabled'},
    {
      '1': 'session_tabs',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BrowserTabBinding',
      '10': 'sessionTabs'
    },
  ],
};

/// Descriptor for `GetBrowserControlStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBrowserControlStatusResponseDescriptor = $convert.base64Decode(
    'Ch9HZXRCcm93c2VyQ29udHJvbFN0YXR1c1Jlc3BvbnNlEjgKGGRlc2t0b3BfY2xpZW50X2F2YW'
    'lsYWJsZRgBIAEoCFIWZGVza3RvcENsaWVudEF2YWlsYWJsZRIuChNicm93c2VyX3VzZV9lbmFi'
    'bGVkGAIgASgIUhFicm93c2VyVXNlRW5hYmxlZBIoChBmdWxsX2NkcF9lbmFibGVkGAMgASgIUg'
    '5mdWxsQ2RwRW5hYmxlZBJECgxzZXNzaW9uX3RhYnMYBCADKAsyIS52ZXJkb3IuY29yZS52MS5C'
    'cm93c2VyVGFiQmluZGluZ1ILc2Vzc2lvblRhYnM=');

@$core.Deprecated('Use updateBrowserTabControlRequestDescriptor instead')
const UpdateBrowserTabControlRequest$json = {
  '1': 'UpdateBrowserTabControlRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'tab_id', '3': 2, '4': 1, '5': 9, '10': 'tabId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
  ],
};

/// Descriptor for `UpdateBrowserTabControlRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateBrowserTabControlRequestDescriptor =
    $convert.base64Decode(
        'Ch5VcGRhdGVCcm93c2VyVGFiQ29udHJvbFJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2'
        'Vzc2lvbklkEhUKBnRhYl9pZBgCIAEoCVIFdGFiSWQSFgoGYWN0aW9uGAMgASgJUgZhY3Rpb24=');

@$core.Deprecated('Use updateBrowserTabControlResponseDescriptor instead')
const UpdateBrowserTabControlResponse$json = {
  '1': 'UpdateBrowserTabControlResponse',
  '2': [
    {
      '1': 'tab',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserTabBinding',
      '10': 'tab'
    },
  ],
};

/// Descriptor for `UpdateBrowserTabControlResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateBrowserTabControlResponseDescriptor =
    $convert.base64Decode(
        'Ch9VcGRhdGVCcm93c2VyVGFiQ29udHJvbFJlc3BvbnNlEjMKA3RhYhgBIAEoCzIhLnZlcmRvci'
        '5jb3JlLnYxLkJyb3dzZXJUYWJCaW5kaW5nUgN0YWI=');
