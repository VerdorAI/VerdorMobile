// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/notice.proto.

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

@$core.Deprecated('Use watchNoticesRequestDescriptor instead')
const WatchNoticesRequest$json = {
  '1': 'WatchNoticesRequest',
  '2': [
    {'1': 'after_notice_id', '3': 1, '4': 1, '5': 4, '10': 'afterNoticeId'},
  ],
};

/// Descriptor for `WatchNoticesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchNoticesRequestDescriptor = $convert.base64Decode(
    'ChNXYXRjaE5vdGljZXNSZXF1ZXN0EiYKD2FmdGVyX25vdGljZV9pZBgBIAEoBFINYWZ0ZXJOb3'
    'RpY2VJZA==');

@$core.Deprecated('Use noticeFrameDescriptor instead')
const NoticeFrame$json = {
  '1': 'NoticeFrame',
  '2': [
    {'1': 'notice_id', '3': 1, '4': 1, '5': 4, '10': 'noticeId'},
    {'1': 'timestamp_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {
      '1': 'heartbeat',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NoticeHeartbeat',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'session_changed',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionChangedNotice',
      '9': 0,
      '10': 'sessionChanged'
    },
    {
      '1': 'approval_pending',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalPendingNotice',
      '9': 0,
      '10': 'approvalPending'
    },
    {
      '1': 'approval_resolved',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalResolvedNotice',
      '9': 0,
      '10': 'approvalResolved'
    },
    {
      '1': 'background_task',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskNotice',
      '9': 0,
      '10': 'backgroundTask'
    },
    {
      '1': 'daemon_status',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DaemonStatusNotice',
      '9': 0,
      '10': 'daemonStatus'
    },
    {
      '1': 'plugin_state_changed',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginStateChangedNotice',
      '9': 0,
      '10': 'pluginStateChanged'
    },
    {
      '1': 'plugin_ui_effect',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginUiEffectNotice',
      '9': 0,
      '10': 'pluginUiEffect'
    },
    {
      '1': 'plugin_view_patched',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginViewPatchedNotice',
      '9': 0,
      '10': 'pluginViewPatched'
    },
    {
      '1': 'workspace_fs_changed',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WorkspaceFsChangedNotice',
      '9': 0,
      '10': 'workspaceFsChanged'
    },
    {
      '1': 'project_topology_changed',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectTopologyChangedNotice',
      '9': 0,
      '10': 'projectTopologyChanged'
    },
    {
      '1': 'sub_session_changed',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubSessionChangedNotice',
      '9': 0,
      '10': 'subSessionChanged'
    },
    {
      '1': 'daemon_update',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DaemonUpdateNotice',
      '9': 0,
      '10': 'daemonUpdate'
    },
    {
      '1': 'repo_description',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RepoDescriptionNotice',
      '9': 0,
      '10': 'repoDescription'
    },
    {
      '1': 'repo_rename_proposal',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RepoRenameProposalNotice',
      '9': 0,
      '10': 'repoRenameProposal'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `NoticeFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noticeFrameDescriptor = $convert.base64Decode(
    'CgtOb3RpY2VGcmFtZRIbCglub3RpY2VfaWQYASABKARSCG5vdGljZUlkEioKEXRpbWVzdGFtcF'
    '91bml4X21zGAIgASgDUg90aW1lc3RhbXBVbml4TXMSPwoJaGVhcnRiZWF0GAogASgLMh8udmVy'
    'ZG9yLmNvcmUudjEuTm90aWNlSGVhcnRiZWF0SABSCWhlYXJ0YmVhdBJPCg9zZXNzaW9uX2NoYW'
    '5nZWQYCyABKAsyJC52ZXJkb3IuY29yZS52MS5TZXNzaW9uQ2hhbmdlZE5vdGljZUgAUg5zZXNz'
    'aW9uQ2hhbmdlZBJSChBhcHByb3ZhbF9wZW5kaW5nGAwgASgLMiUudmVyZG9yLmNvcmUudjEuQX'
    'Bwcm92YWxQZW5kaW5nTm90aWNlSABSD2FwcHJvdmFsUGVuZGluZxJVChFhcHByb3ZhbF9yZXNv'
    'bHZlZBgNIAEoCzImLnZlcmRvci5jb3JlLnYxLkFwcHJvdmFsUmVzb2x2ZWROb3RpY2VIAFIQYX'
    'Bwcm92YWxSZXNvbHZlZBJPCg9iYWNrZ3JvdW5kX3Rhc2sYDiABKAsyJC52ZXJkb3IuY29yZS52'
    'MS5CYWNrZ3JvdW5kVGFza05vdGljZUgAUg5iYWNrZ3JvdW5kVGFzaxJJCg1kYWVtb25fc3RhdH'
    'VzGA8gASgLMiIudmVyZG9yLmNvcmUudjEuRGFlbW9uU3RhdHVzTm90aWNlSABSDGRhZW1vblN0'
    'YXR1cxJcChRwbHVnaW5fc3RhdGVfY2hhbmdlZBgQIAEoCzIoLnZlcmRvci5jb3JlLnYxLlBsdW'
    'dpblN0YXRlQ2hhbmdlZE5vdGljZUgAUhJwbHVnaW5TdGF0ZUNoYW5nZWQSUAoQcGx1Z2luX3Vp'
    'X2VmZmVjdBgRIAEoCzIkLnZlcmRvci5jb3JlLnYxLlBsdWdpblVpRWZmZWN0Tm90aWNlSABSDn'
    'BsdWdpblVpRWZmZWN0ElkKE3BsdWdpbl92aWV3X3BhdGNoZWQYEiABKAsyJy52ZXJkb3IuY29y'
    'ZS52MS5QbHVnaW5WaWV3UGF0Y2hlZE5vdGljZUgAUhFwbHVnaW5WaWV3UGF0Y2hlZBJcChR3b3'
    'Jrc3BhY2VfZnNfY2hhbmdlZBgTIAEoCzIoLnZlcmRvci5jb3JlLnYxLldvcmtzcGFjZUZzQ2hh'
    'bmdlZE5vdGljZUgAUhJ3b3Jrc3BhY2VGc0NoYW5nZWQSaAoYcHJvamVjdF90b3BvbG9neV9jaG'
    'FuZ2VkGBQgASgLMiwudmVyZG9yLmNvcmUudjEuUHJvamVjdFRvcG9sb2d5Q2hhbmdlZE5vdGlj'
    'ZUgAUhZwcm9qZWN0VG9wb2xvZ3lDaGFuZ2VkElkKE3N1Yl9zZXNzaW9uX2NoYW5nZWQYFSABKA'
    'syJy52ZXJkb3IuY29yZS52MS5TdWJTZXNzaW9uQ2hhbmdlZE5vdGljZUgAUhFzdWJTZXNzaW9u'
    'Q2hhbmdlZBJJCg1kYWVtb25fdXBkYXRlGBYgASgLMiIudmVyZG9yLmNvcmUudjEuRGFlbW9uVX'
    'BkYXRlTm90aWNlSABSDGRhZW1vblVwZGF0ZRJSChByZXBvX2Rlc2NyaXB0aW9uGBcgASgLMiUu'
    'dmVyZG9yLmNvcmUudjEuUmVwb0Rlc2NyaXB0aW9uTm90aWNlSABSD3JlcG9EZXNjcmlwdGlvbh'
    'JcChRyZXBvX3JlbmFtZV9wcm9wb3NhbBgYIAEoCzIoLnZlcmRvci5jb3JlLnYxLlJlcG9SZW5h'
    'bWVQcm9wb3NhbE5vdGljZUgAUhJyZXBvUmVuYW1lUHJvcG9zYWxCCQoHcGF5bG9hZA==');

@$core.Deprecated('Use repoRenameProposalNoticeDescriptor instead')
const RepoRenameProposalNotice$json = {
  '1': 'RepoRenameProposalNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'proposal_id', '3': 3, '4': 1, '5': 9, '10': 'proposalId'},
    {'1': 'revision', '3': 4, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'current_name', '3': 5, '4': 1, '5': 9, '10': 'currentName'},
    {'1': 'suggested_name', '3': 6, '4': 1, '5': 9, '10': 'suggestedName'},
    {'1': 'expires_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'expiresUnixMs'},
  ],
};

/// Descriptor for `RepoRenameProposalNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoRenameProposalNoticeDescriptor = $convert.base64Decode(
    'ChhSZXBvUmVuYW1lUHJvcG9zYWxOb3RpY2USHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbk'
    'lkEhcKB3JlcG9faWQYAiABKAlSBnJlcG9JZBIfCgtwcm9wb3NhbF9pZBgDIAEoCVIKcHJvcG9z'
    'YWxJZBIaCghyZXZpc2lvbhgEIAEoBFIIcmV2aXNpb24SIQoMY3VycmVudF9uYW1lGAUgASgJUg'
    'tjdXJyZW50TmFtZRIlCg5zdWdnZXN0ZWRfbmFtZRgGIAEoCVINc3VnZ2VzdGVkTmFtZRImCg9l'
    'eHBpcmVzX3VuaXhfbXMYByABKANSDWV4cGlyZXNVbml4TXM=');

@$core.Deprecated('Use repoDescriptionNoticeDescriptor instead')
const RepoDescriptionNotice$json = {
  '1': 'RepoDescriptionNotice',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'updated', '3': 2, '4': 1, '5': 8, '10': 'updated'},
  ],
};

/// Descriptor for `RepoDescriptionNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoDescriptionNoticeDescriptor = $convert.base64Decode(
    'ChVSZXBvRGVzY3JpcHRpb25Ob3RpY2USFwoHcmVwb19pZBgBIAEoCVIGcmVwb0lkEhgKB3VwZG'
    'F0ZWQYAiABKAhSB3VwZGF0ZWQ=');

@$core.Deprecated('Use noticeHeartbeatDescriptor instead')
const NoticeHeartbeat$json = {
  '1': 'NoticeHeartbeat',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
  ],
};

/// Descriptor for `NoticeHeartbeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noticeHeartbeatDescriptor = $convert.base64Decode(
    'Cg9Ob3RpY2VIZWFydGJlYXQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaA==');

@$core.Deprecated('Use sessionChangedNoticeDescriptor instead')
const SessionChangedNotice$json = {
  '1': 'SessionChangedNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'action', '3': 2, '4': 1, '5': 9, '10': 'action'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'turn_status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TurnStatus',
      '10': 'turnStatus'
    },
    {'1': 'latest_seq', '3': 5, '4': 1, '5': 4, '10': 'latestSeq'},
  ],
};

/// Descriptor for `SessionChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionChangedNoticeDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uQ2hhbmdlZE5vdGljZRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSWQSFg'
    'oGYWN0aW9uGAIgASgJUgZhY3Rpb24SFAoFdGl0bGUYAyABKAlSBXRpdGxlEjsKC3R1cm5fc3Rh'
    'dHVzGAQgASgOMhoudmVyZG9yLmNvcmUudjEuVHVyblN0YXR1c1IKdHVyblN0YXR1cxIdCgpsYX'
    'Rlc3Rfc2VxGAUgASgEUglsYXRlc3RTZXE=');

@$core.Deprecated('Use approvalPendingNoticeDescriptor instead')
const ApprovalPendingNotice$json = {
  '1': 'ApprovalPendingNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'approval_id', '3': 2, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'tool_call_id', '3': 3, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 4, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'summary', '3': 5, '4': 1, '5': 9, '10': 'summary'},
    {'1': 'origin_session_id', '3': 6, '4': 1, '5': 9, '10': 'originSessionId'},
    {'1': 'parent_session_id', '3': 7, '4': 1, '5': 9, '10': 'parentSessionId'},
    {
      '1': 'expands_parent_scope',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'expandsParentScope'
    },
    {'1': 'subagent_id', '3': 9, '4': 1, '5': 9, '10': 'subagentId'},
    {'1': 'subagent_title', '3': 10, '4': 1, '5': 9, '10': 'subagentTitle'},
    {'1': 'interaction_kind', '3': 11, '4': 1, '5': 9, '10': 'interactionKind'},
  ],
};

/// Descriptor for `ApprovalPendingNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalPendingNoticeDescriptor = $convert.base64Decode(
    'ChVBcHByb3ZhbFBlbmRpbmdOb3RpY2USHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEh'
    '8KC2FwcHJvdmFsX2lkGAIgASgJUgphcHByb3ZhbElkEiAKDHRvb2xfY2FsbF9pZBgDIAEoCVIK'
    'dG9vbENhbGxJZBIbCgl0b29sX25hbWUYBCABKAlSCHRvb2xOYW1lEhgKB3N1bW1hcnkYBSABKA'
    'lSB3N1bW1hcnkSKgoRb3JpZ2luX3Nlc3Npb25faWQYBiABKAlSD29yaWdpblNlc3Npb25JZBIq'
    'ChFwYXJlbnRfc2Vzc2lvbl9pZBgHIAEoCVIPcGFyZW50U2Vzc2lvbklkEjAKFGV4cGFuZHNfcG'
    'FyZW50X3Njb3BlGAggASgIUhJleHBhbmRzUGFyZW50U2NvcGUSHwoLc3ViYWdlbnRfaWQYCSAB'
    'KAlSCnN1YmFnZW50SWQSJQoOc3ViYWdlbnRfdGl0bGUYCiABKAlSDXN1YmFnZW50VGl0bGUSKQ'
    'oQaW50ZXJhY3Rpb25fa2luZBgLIAEoCVIPaW50ZXJhY3Rpb25LaW5k');

@$core.Deprecated('Use approvalResolvedNoticeDescriptor instead')
const ApprovalResolvedNotice$json = {
  '1': 'ApprovalResolvedNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'approval_id', '3': 2, '4': 1, '5': 9, '10': 'approvalId'},
    {
      '1': 'decision',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ApprovalDecisionKind',
      '10': 'decision'
    },
    {
      '1': 'resolved_by_client_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'resolvedByClientId'
    },
  ],
};

/// Descriptor for `ApprovalResolvedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalResolvedNoticeDescriptor = $convert.base64Decode(
    'ChZBcHByb3ZhbFJlc29sdmVkTm90aWNlEh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZB'
    'IfCgthcHByb3ZhbF9pZBgCIAEoCVIKYXBwcm92YWxJZBJACghkZWNpc2lvbhgDIAEoDjIkLnZl'
    'cmRvci5jb3JlLnYxLkFwcHJvdmFsRGVjaXNpb25LaW5kUghkZWNpc2lvbhIxChVyZXNvbHZlZF'
    '9ieV9jbGllbnRfaWQYBCABKAlSEnJlc29sdmVkQnlDbGllbnRJZA==');

@$core.Deprecated('Use backgroundTaskNoticeDescriptor instead')
const BackgroundTaskNotice$json = {
  '1': 'BackgroundTaskNotice',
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
  ],
};

/// Descriptor for `BackgroundTaskNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundTaskNoticeDescriptor = $convert.base64Decode(
    'ChRCYWNrZ3JvdW5kVGFza05vdGljZRIXCgd0YXNrX2lkGAEgASgJUgZ0YXNrSWQSHQoKc2Vzc2'
    'lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEiUKDndvcmtzcGFjZV9yb290GAMgASgJUg13b3Jrc3Bh'
    'Y2VSb290Ei8KBXNjb3BlGAQgASgOMhkudmVyZG9yLmNvcmUudjEuVGFza1Njb3BlUgVzY29wZR'
    'IyCgZzdGF0dXMYBSABKA4yGi52ZXJkb3IuY29yZS52MS5UYXNrU3RhdHVzUgZzdGF0dXMSFAoF'
    'dGl0bGUYBiABKAlSBXRpdGxl');

@$core.Deprecated('Use daemonStatusNoticeDescriptor instead')
const DaemonStatusNotice$json = {
  '1': 'DaemonStatusNotice',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'level', '3': 2, '4': 1, '5': 9, '10': 'level'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `DaemonStatusNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List daemonStatusNoticeDescriptor = $convert.base64Decode(
    'ChJEYWVtb25TdGF0dXNOb3RpY2USIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaB'
    'IUCgVsZXZlbBgCIAEoCVIFbGV2ZWwSGAoHbWVzc2FnZRgDIAEoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use pluginStateChangedNoticeDescriptor instead')
const PluginStateChangedNotice$json = {
  '1': 'PluginStateChangedNotice',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginLifecycleState',
      '10': 'state'
    },
    {'1': 'trusted', '3': 4, '4': 1, '5': 8, '10': 'trusted'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'reason', '3': 6, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'manifest_hash', '3': 7, '4': 1, '5': 9, '10': 'manifestHash'},
  ],
};

/// Descriptor for `PluginStateChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginStateChangedNoticeDescriptor = $convert.base64Decode(
    'ChhQbHVnaW5TdGF0ZUNoYW5nZWROb3RpY2USGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZB'
    'IlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBI6CgVzdGF0ZRgDIAEoDjIk'
    'LnZlcmRvci5jb3JlLnYxLlBsdWdpbkxpZmVjeWNsZVN0YXRlUgVzdGF0ZRIYCgd0cnVzdGVkGA'
    'QgASgIUgd0cnVzdGVkEhgKB2VuYWJsZWQYBSABKAhSB2VuYWJsZWQSFgoGcmVhc29uGAYgASgJ'
    'UgZyZWFzb24SIwoNbWFuaWZlc3RfaGFzaBgHIAEoCVIMbWFuaWZlc3RIYXNo');

@$core.Deprecated('Use pluginUiEffectNoticeDescriptor instead')
const PluginUiEffectNotice$json = {
  '1': 'PluginUiEffectNotice',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'view_id', '3': 3, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'open_tab', '3': 4, '4': 1, '5': 8, '10': 'openTab'},
    {'1': 'open_sheet', '3': 5, '4': 1, '5': 8, '10': 'openSheet'},
    {'1': 'close_sheet', '3': 6, '4': 1, '5': 8, '10': 'closeSheet'},
    {'1': 'refresh_view', '3': 7, '4': 1, '5': 8, '10': 'refreshView'},
    {'1': 'focus_item_id', '3': 8, '4': 1, '5': 9, '10': 'focusItemId'},
    {'1': 'toast_message', '3': 9, '4': 1, '5': 9, '10': 'toastMessage'},
    {'1': 'toast_level', '3': 10, '4': 1, '5': 9, '10': 'toastLevel'},
  ],
};

/// Descriptor for `PluginUiEffectNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginUiEffectNoticeDescriptor = $convert.base64Decode(
    'ChRQbHVnaW5VaUVmZmVjdE5vdGljZRIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEiUKDn'
    'dvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290EhcKB3ZpZXdfaWQYAyABKAlSBnZp'
    'ZXdJZBIZCghvcGVuX3RhYhgEIAEoCFIHb3BlblRhYhIdCgpvcGVuX3NoZWV0GAUgASgIUglvcG'
    'VuU2hlZXQSHwoLY2xvc2Vfc2hlZXQYBiABKAhSCmNsb3NlU2hlZXQSIQoMcmVmcmVzaF92aWV3'
    'GAcgASgIUgtyZWZyZXNoVmlldxIiCg1mb2N1c19pdGVtX2lkGAggASgJUgtmb2N1c0l0ZW1JZB'
    'IjCg10b2FzdF9tZXNzYWdlGAkgASgJUgx0b2FzdE1lc3NhZ2USHwoLdG9hc3RfbGV2ZWwYCiAB'
    'KAlSCnRvYXN0TGV2ZWw=');

@$core.Deprecated('Use pluginViewPatchedNoticeDescriptor instead')
const PluginViewPatchedNotice$json = {
  '1': 'PluginViewPatchedNotice',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'view_id', '3': 3, '4': 1, '5': 9, '10': 'viewId'},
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

/// Descriptor for `PluginViewPatchedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginViewPatchedNoticeDescriptor = $convert.base64Decode(
    'ChdQbHVnaW5WaWV3UGF0Y2hlZE5vdGljZRIbCglwbHVnaW5faWQYASABKAlSCHBsdWdpbklkEi'
    'UKDndvcmtzcGFjZV9yb290GAIgASgJUg13b3Jrc3BhY2VSb290EhcKB3ZpZXdfaWQYAyABKAlS'
    'BnZpZXdJZBI5CgdwYXRjaGVzGAQgAygLMh8udmVyZG9yLmNvcmUudjEuUGx1Z2luVmlld1BhdG'
    'NoUgdwYXRjaGVz');

@$core.Deprecated('Use workspaceFsChangedNoticeDescriptor instead')
const WorkspaceFsChangedNotice$json = {
  '1': 'WorkspaceFsChangedNotice',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'changed_dirs', '3': 2, '4': 3, '5': 9, '10': 'changedDirs'},
    {'1': 'git_changed', '3': 3, '4': 1, '5': 8, '10': 'gitChanged'},
  ],
};

/// Descriptor for `WorkspaceFsChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workspaceFsChangedNoticeDescriptor = $convert.base64Decode(
    'ChhXb3Jrc3BhY2VGc0NoYW5nZWROb3RpY2USJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcm'
    'tzcGFjZVJvb3QSIQoMY2hhbmdlZF9kaXJzGAIgAygJUgtjaGFuZ2VkRGlycxIfCgtnaXRfY2hh'
    'bmdlZBgDIAEoCFIKZ2l0Q2hhbmdlZA==');

@$core.Deprecated('Use projectTopologyChangedNoticeDescriptor instead')
const ProjectTopologyChangedNotice$json = {
  '1': 'ProjectTopologyChangedNotice',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'action', '3': 2, '4': 1, '5': 9, '10': 'action'},
    {'1': 'mount_id', '3': 3, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'mount_alias', '3': 4, '4': 1, '5': 9, '10': 'mountAlias'},
    {
      '1': 'active_target_path',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'activeTargetPath'
    },
    {
      '1': 'active_worktree_branch',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'activeWorktreeBranch'
    },
    {'1': 'layout_mode', '3': 7, '4': 1, '5': 9, '10': 'layoutMode'},
  ],
};

/// Descriptor for `ProjectTopologyChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectTopologyChangedNoticeDescriptor = $convert.base64Decode(
    'ChxQcm9qZWN0VG9wb2xvZ3lDaGFuZ2VkTm90aWNlEh0KCnByb2plY3RfaWQYASABKAlSCXByb2'
    'plY3RJZBIWCgZhY3Rpb24YAiABKAlSBmFjdGlvbhIZCghtb3VudF9pZBgDIAEoCVIHbW91bnRJ'
    'ZBIfCgttb3VudF9hbGlhcxgEIAEoCVIKbW91bnRBbGlhcxIsChJhY3RpdmVfdGFyZ2V0X3BhdG'
    'gYBSABKAlSEGFjdGl2ZVRhcmdldFBhdGgSNAoWYWN0aXZlX3dvcmt0cmVlX2JyYW5jaBgGIAEo'
    'CVIUYWN0aXZlV29ya3RyZWVCcmFuY2gSHwoLbGF5b3V0X21vZGUYByABKAlSCmxheW91dE1vZG'
    'U=');

@$core.Deprecated('Use subSessionChangedNoticeDescriptor instead')
const SubSessionChangedNotice$json = {
  '1': 'SubSessionChangedNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'parent_session_id', '3': 2, '4': 1, '5': 9, '10': 'parentSessionId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
    {'1': 'subsession_state', '3': 4, '4': 1, '5': 9, '10': 'subsessionState'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `SubSessionChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subSessionChangedNoticeDescriptor = $convert.base64Decode(
    'ChdTdWJTZXNzaW9uQ2hhbmdlZE5vdGljZRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSW'
    'QSKgoRcGFyZW50X3Nlc3Npb25faWQYAiABKAlSD3BhcmVudFNlc3Npb25JZBIWCgZhY3Rpb24Y'
    'AyABKAlSBmFjdGlvbhIpChBzdWJzZXNzaW9uX3N0YXRlGAQgASgJUg9zdWJzZXNzaW9uU3RhdG'
    'USFAoFdGl0bGUYBSABKAlSBXRpdGxl');

@$core.Deprecated('Use daemonUpdateNoticeDescriptor instead')
const DaemonUpdateNotice$json = {
  '1': 'DaemonUpdateNotice',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {
      '1': 'stage',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DaemonUpdateStage',
      '10': 'stage'
    },
    {'1': 'target_version', '3': 3, '4': 1, '5': 9, '10': 'targetVersion'},
    {
      '1': 'triggered_by_client_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'triggeredByClientId'
    },
    {'1': 'message', '3': 5, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `DaemonUpdateNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List daemonUpdateNoticeDescriptor = $convert.base64Decode(
    'ChJEYWVtb25VcGRhdGVOb3RpY2USIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaB'
    'I3CgVzdGFnZRgCIAEoDjIhLnZlcmRvci5jb3JlLnYxLkRhZW1vblVwZGF0ZVN0YWdlUgVzdGFn'
    'ZRIlCg50YXJnZXRfdmVyc2lvbhgDIAEoCVINdGFyZ2V0VmVyc2lvbhIzChZ0cmlnZ2VyZWRfYn'
    'lfY2xpZW50X2lkGAQgASgJUhN0cmlnZ2VyZWRCeUNsaWVudElkEhgKB21lc3NhZ2UYBSABKAlS'
    'B21lc3NhZ2U=');
