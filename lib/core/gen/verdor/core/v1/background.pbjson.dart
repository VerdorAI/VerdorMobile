// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/background.proto.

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

@$core.Deprecated('Use backgroundTaskSummaryDescriptor instead')
const BackgroundTaskSummary$json = {
  '1': 'BackgroundTaskSummary',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'scope',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskScope',
      '10': 'scope'
    },
    {
      '1': 'status',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'title', '3': 6, '4': 1, '5': 9, '10': 'title'},
    {'1': 'kind', '3': 7, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'command', '3': 8, '4': 1, '5': 9, '10': 'command'},
    {'1': 'cols', '3': 9, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 10, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'exit_code', '3': 11, '4': 1, '5': 5, '10': 'exitCode'},
    {
      '1': 'viewport_owner_client_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'viewportOwnerClientId'
    },
    {'1': 'created_unix_ms', '3': 13, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `BackgroundTaskSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundTaskSummaryDescriptor = $convert.base64Decode(
    'ChVCYWNrZ3JvdW5kVGFza1N1bW1hcnkSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEh0KCnNlc3'
    'Npb25faWQYAiABKAlSCXNlc3Npb25JZBIlCg53b3Jrc3BhY2Vfcm9vdBgDIAEoCVINd29ya3Nw'
    'YWNlUm9vdBIvCgVzY29wZRgEIAEoDjIZLnZlcmRvci5jb3JlLnYxLlRhc2tTY29wZVIFc2NvcG'
    'USMgoGc3RhdHVzGAUgASgOMhoudmVyZG9yLmNvcmUudjEuVGFza1N0YXR1c1IGc3RhdHVzEhQK'
    'BXRpdGxlGAYgASgJUgV0aXRsZRISCgRraW5kGAcgASgJUgRraW5kEhgKB2NvbW1hbmQYCCABKA'
    'lSB2NvbW1hbmQSEgoEY29scxgJIAEoDVIEY29scxISCgRyb3dzGAogASgNUgRyb3dzEhsKCWV4'
    'aXRfY29kZRgLIAEoBVIIZXhpdENvZGUSNwoYdmlld3BvcnRfb3duZXJfY2xpZW50X2lkGAwgAS'
    'gJUhV2aWV3cG9ydE93bmVyQ2xpZW50SWQSJgoPY3JlYXRlZF91bml4X21zGA0gASgDUg1jcmVh'
    'dGVkVW5peE1zEiYKD3VwZGF0ZWRfdW5peF9tcxgOIAEoA1INdXBkYXRlZFVuaXhNcw==');

@$core.Deprecated('Use createUserTerminalRequestDescriptor instead')
const CreateUserTerminalRequest$json = {
  '1': 'CreateUserTerminalRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'shell', '3': 2, '4': 1, '5': 9, '10': 'shell'},
    {'1': 'cols', '3': 3, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 4, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `CreateUserTerminalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUserTerminalRequestDescriptor = $convert.base64Decode(
    'ChlDcmVhdGVVc2VyVGVybWluYWxSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3'
    'Jrc3BhY2VSb290EhQKBXNoZWxsGAIgASgJUgVzaGVsbBISCgRjb2xzGAMgASgNUgRjb2xzEhIK'
    'BHJvd3MYBCABKA1SBHJvd3MSFAoFdGl0bGUYBSABKAlSBXRpdGxl');

@$core.Deprecated('Use createUserTerminalResponseDescriptor instead')
const CreateUserTerminalResponse$json = {
  '1': 'CreateUserTerminalResponse',
  '2': [
    {
      '1': 'task',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
  ],
};

/// Descriptor for `CreateUserTerminalResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUserTerminalResponseDescriptor =
    $convert.base64Decode(
        'ChpDcmVhdGVVc2VyVGVybWluYWxSZXNwb25zZRI5CgR0YXNrGAEgASgLMiUudmVyZG9yLmNvcm'
        'UudjEuQmFja2dyb3VuZFRhc2tTdW1tYXJ5UgR0YXNr');

@$core.Deprecated('Use listBackgroundTasksRequestDescriptor instead')
const ListBackgroundTasksRequest$json = {
  '1': 'ListBackgroundTasksRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'scope',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ListBackgroundTasksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listBackgroundTasksRequestDescriptor =
    $convert.base64Decode(
        'ChpMaXN0QmFja2dyb3VuZFRhc2tzUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
        '9uSWQSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSLwoFc2NvcGUYAyAB'
        'KA4yGS52ZXJkb3IuY29yZS52MS5UYXNrU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use listBackgroundTasksResponseDescriptor instead')
const ListBackgroundTasksResponse$json = {
  '1': 'ListBackgroundTasksResponse',
  '2': [
    {
      '1': 'tasks',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'tasks'
    },
  ],
};

/// Descriptor for `ListBackgroundTasksResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listBackgroundTasksResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0QmFja2dyb3VuZFRhc2tzUmVzcG9uc2USOwoFdGFza3MYASADKAsyJS52ZXJkb3IuY2'
        '9yZS52MS5CYWNrZ3JvdW5kVGFza1N1bW1hcnlSBXRhc2tz');

@$core.Deprecated('Use watchBackgroundRequestDescriptor instead')
const WatchBackgroundRequest$json = {
  '1': 'WatchBackgroundRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'after_offset', '3': 2, '4': 1, '5': 4, '10': 'afterOffset'},
  ],
};

/// Descriptor for `WatchBackgroundRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchBackgroundRequestDescriptor =
    $convert.base64Decode(
        'ChZXYXRjaEJhY2tncm91bmRSZXF1ZXN0EhcKB3Rhc2tfaWQYASABKAlSBnRhc2tJZBIhCgxhZn'
        'Rlcl9vZmZzZXQYAiABKARSC2FmdGVyT2Zmc2V0');

@$core.Deprecated('Use backgroundServerFrameDescriptor instead')
const BackgroundServerFrame$json = {
  '1': 'BackgroundServerFrame',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'offset', '3': 2, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'timestamp_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {
      '1': 'pty_output',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PtyOutputEvent',
      '9': 0,
      '10': 'ptyOutput'
    },
    {
      '1': 'pty_resized',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PtyResizedEvent',
      '9': 0,
      '10': 'ptyResized'
    },
    {
      '1': 'task_state_changed',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TaskStateChangedEvent',
      '9': 0,
      '10': 'taskStateChanged'
    },
    {
      '1': 'viewport_owner_changed',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ViewportOwnerChangedEvent',
      '9': 0,
      '10': 'viewportOwnerChanged'
    },
    {
      '1': 'heartbeat',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundHeartbeatEvent',
      '9': 0,
      '10': 'heartbeat'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `BackgroundServerFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundServerFrameDescriptor = $convert.base64Decode(
    'ChVCYWNrZ3JvdW5kU2VydmVyRnJhbWUSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEhYKBm9mZn'
    'NldBgCIAEoBFIGb2Zmc2V0EioKEXRpbWVzdGFtcF91bml4X21zGAMgASgDUg90aW1lc3RhbXBV'
    'bml4TXMSPwoKcHR5X291dHB1dBgKIAEoCzIeLnZlcmRvci5jb3JlLnYxLlB0eU91dHB1dEV2ZW'
    '50SABSCXB0eU91dHB1dBJCCgtwdHlfcmVzaXplZBgLIAEoCzIfLnZlcmRvci5jb3JlLnYxLlB0'
    'eVJlc2l6ZWRFdmVudEgAUgpwdHlSZXNpemVkElUKEnRhc2tfc3RhdGVfY2hhbmdlZBgMIAEoCz'
    'IlLnZlcmRvci5jb3JlLnYxLlRhc2tTdGF0ZUNoYW5nZWRFdmVudEgAUhB0YXNrU3RhdGVDaGFu'
    'Z2VkEmEKFnZpZXdwb3J0X293bmVyX2NoYW5nZWQYDSABKAsyKS52ZXJkb3IuY29yZS52MS5WaW'
    'V3cG9ydE93bmVyQ2hhbmdlZEV2ZW50SABSFHZpZXdwb3J0T3duZXJDaGFuZ2VkEkgKCWhlYXJ0'
    'YmVhdBgOIAEoCzIoLnZlcmRvci5jb3JlLnYxLkJhY2tncm91bmRIZWFydGJlYXRFdmVudEgAUg'
    'loZWFydGJlYXRCBwoFZXZlbnQ=');

@$core.Deprecated('Use ptyOutputEventDescriptor instead')
const PtyOutputEvent$json = {
  '1': 'PtyOutputEvent',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `PtyOutputEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ptyOutputEventDescriptor =
    $convert.base64Decode('Cg5QdHlPdXRwdXRFdmVudBISCgRkYXRhGAEgASgMUgRkYXRh');

@$core.Deprecated('Use ptyResizedEventDescriptor instead')
const PtyResizedEvent$json = {
  '1': 'PtyResizedEvent',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'owner_client_id', '3': 3, '4': 1, '5': 9, '10': 'ownerClientId'},
  ],
};

/// Descriptor for `PtyResizedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ptyResizedEventDescriptor = $convert.base64Decode(
    'Cg9QdHlSZXNpemVkRXZlbnQSEgoEY29scxgBIAEoDVIEY29scxISCgRyb3dzGAIgASgNUgRyb3'
    'dzEiYKD293bmVyX2NsaWVudF9pZBgDIAEoCVINb3duZXJDbGllbnRJZA==');

@$core.Deprecated('Use taskStateChangedEventDescriptor instead')
const TaskStateChangedEvent$json = {
  '1': 'TaskStateChangedEvent',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'exit_code', '3': 2, '4': 1, '5': 5, '10': 'exitCode'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `TaskStateChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskStateChangedEventDescriptor = $convert.base64Decode(
    'ChVUYXNrU3RhdGVDaGFuZ2VkRXZlbnQSMgoGc3RhdHVzGAEgASgOMhoudmVyZG9yLmNvcmUudj'
    'EuVGFza1N0YXR1c1IGc3RhdHVzEhsKCWV4aXRfY29kZRgCIAEoBVIIZXhpdENvZGUSGAoHbWVz'
    'c2FnZRgDIAEoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use viewportOwnerChangedEventDescriptor instead')
const ViewportOwnerChangedEvent$json = {
  '1': 'ViewportOwnerChangedEvent',
  '2': [
    {'1': 'owner_client_id', '3': 1, '4': 1, '5': 9, '10': 'ownerClientId'},
    {'1': 'cols', '3': 2, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 3, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ViewportOwnerChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List viewportOwnerChangedEventDescriptor =
    $convert.base64Decode(
        'ChlWaWV3cG9ydE93bmVyQ2hhbmdlZEV2ZW50EiYKD293bmVyX2NsaWVudF9pZBgBIAEoCVINb3'
        'duZXJDbGllbnRJZBISCgRjb2xzGAIgASgNUgRjb2xzEhIKBHJvd3MYAyABKA1SBHJvd3M=');

@$core.Deprecated('Use backgroundHeartbeatEventDescriptor instead')
const BackgroundHeartbeatEvent$json = {
  '1': 'BackgroundHeartbeatEvent',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'latest_offset', '3': 2, '4': 1, '5': 4, '10': 'latestOffset'},
  ],
};

/// Descriptor for `BackgroundHeartbeatEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundHeartbeatEventDescriptor =
    $convert.base64Decode(
        'ChhCYWNrZ3JvdW5kSGVhcnRiZWF0RXZlbnQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb2'
        '5FcG9jaBIjCg1sYXRlc3Rfb2Zmc2V0GAIgASgEUgxsYXRlc3RPZmZzZXQ=');

@$core.Deprecated('Use controlBackgroundRequestDescriptor instead')
const ControlBackgroundRequest$json = {
  '1': 'ControlBackgroundRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {
      '1': 'write_pty_input',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WritePtyInputAction',
      '9': 0,
      '10': 'writePtyInput'
    },
    {
      '1': 'resize_pty',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ResizePtyAction',
      '9': 0,
      '10': 'resizePty'
    },
    {
      '1': 'claim_viewport',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ClaimViewportAction',
      '9': 0,
      '10': 'claimViewport'
    },
    {
      '1': 'kill_task',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.KillTaskAction',
      '9': 0,
      '10': 'killTask'
    },
  ],
  '8': [
    {'1': 'action'},
  ],
};

/// Descriptor for `ControlBackgroundRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlBackgroundRequestDescriptor = $convert.base64Decode(
    'ChhDb250cm9sQmFja2dyb3VuZFJlcXVlc3QSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEk0KD3'
    'dyaXRlX3B0eV9pbnB1dBgKIAEoCzIjLnZlcmRvci5jb3JlLnYxLldyaXRlUHR5SW5wdXRBY3Rp'
    'b25IAFINd3JpdGVQdHlJbnB1dBJACgpyZXNpemVfcHR5GAsgASgLMh8udmVyZG9yLmNvcmUudj'
    'EuUmVzaXplUHR5QWN0aW9uSABSCXJlc2l6ZVB0eRJMCg5jbGFpbV92aWV3cG9ydBgMIAEoCzIj'
    'LnZlcmRvci5jb3JlLnYxLkNsYWltVmlld3BvcnRBY3Rpb25IAFINY2xhaW1WaWV3cG9ydBI9Cg'
    'lraWxsX3Rhc2sYDSABKAsyHi52ZXJkb3IuY29yZS52MS5LaWxsVGFza0FjdGlvbkgAUghraWxs'
    'VGFza0IICgZhY3Rpb24=');

@$core.Deprecated('Use writePtyInputActionDescriptor instead')
const WritePtyInputAction$json = {
  '1': 'WritePtyInputAction',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `WritePtyInputAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List writePtyInputActionDescriptor = $convert
    .base64Decode('ChNXcml0ZVB0eUlucHV0QWN0aW9uEhIKBGRhdGEYASABKAxSBGRhdGE=');

@$core.Deprecated('Use resizePtyActionDescriptor instead')
const ResizePtyAction$json = {
  '1': 'ResizePtyAction',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ResizePtyAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resizePtyActionDescriptor = $convert.base64Decode(
    'Cg9SZXNpemVQdHlBY3Rpb24SEgoEY29scxgBIAEoDVIEY29scxISCgRyb3dzGAIgASgNUgRyb3'
    'dz');

@$core.Deprecated('Use claimViewportActionDescriptor instead')
const ClaimViewportAction$json = {
  '1': 'ClaimViewportAction',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ClaimViewportAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List claimViewportActionDescriptor = $convert.base64Decode(
    'ChNDbGFpbVZpZXdwb3J0QWN0aW9uEhIKBGNvbHMYASABKA1SBGNvbHMSEgoEcm93cxgCIAEoDV'
    'IEcm93cw==');

@$core.Deprecated('Use killTaskActionDescriptor instead')
const KillTaskAction$json = {
  '1': 'KillTaskAction',
  '2': [
    {'1': 'force', '3': 1, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `KillTaskAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List killTaskActionDescriptor = $convert
    .base64Decode('Cg5LaWxsVGFza0FjdGlvbhIUCgVmb3JjZRgBIAEoCFIFZm9yY2U=');

@$core.Deprecated('Use controlBackgroundResponseDescriptor instead')
const ControlBackgroundResponse$json = {
  '1': 'ControlBackgroundResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'task',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
  ],
};

/// Descriptor for `ControlBackgroundResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlBackgroundResponseDescriptor = $convert.base64Decode(
    'ChlDb250cm9sQmFja2dyb3VuZFJlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxIYCgdtZXNzYWdlGA'
    'IgASgJUgdtZXNzYWdlEjkKBHRhc2sYAyABKAsyJS52ZXJkb3IuY29yZS52MS5CYWNrZ3JvdW5k'
    'VGFza1N1bW1hcnlSBHRhc2s=');
