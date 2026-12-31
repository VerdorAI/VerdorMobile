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
    {
      '1': 'expected_daemon_epoch',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'expectedDaemonEpoch'
    },
  ],
};

/// Descriptor for `WatchNoticesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchNoticesRequestDescriptor = $convert.base64Decode(
    'ChNXYXRjaE5vdGljZXNSZXF1ZXN0EiYKD2FmdGVyX25vdGljZV9pZBgBIAEoBFINYWZ0ZXJOb3'
    'RpY2VJZBIyChVleHBlY3RlZF9kYWVtb25fZXBvY2gYAiABKAlSE2V4cGVjdGVkRGFlbW9uRXBv'
    'Y2g=');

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
    {
      '1': 'quota_threshold',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QuotaThresholdNotice',
      '9': 0,
      '10': 'quotaThreshold'
    },
    {
      '1': 'notice_gap',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NoticeGapEvent',
      '9': 0,
      '10': 'noticeGap'
    },
    {
      '1': 'config_changed',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ConfigChangedNotice',
      '9': 0,
      '10': 'configChanged'
    },
    {
      '1': 'harness_catalog_changed',
      '3': 28,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCatalogChangedNotice',
      '9': 0,
      '10': 'harnessCatalogChanged'
    },
    {
      '1': 'repo_library_changed',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RepoLibraryChangedNotice',
      '9': 0,
      '10': 'repoLibraryChanged'
    },
    {
      '1': 'browser_control_state',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BrowserControlStateNotice',
      '9': 0,
      '10': 'browserControlState'
    },
    {
      '1': 'plugin_action_approval',
      '3': 31,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginActionApprovalNotice',
      '9': 0,
      '10': 'pluginActionApproval'
    },
    {
      '1': 'computer_control_state',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerControlStateNotice',
      '9': 0,
      '10': 'computerControlState'
    },
    {
      '1': 'session_right_side_changed',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRightSideChangedNotice',
      '9': 0,
      '10': 'sessionRightSideChanged'
    },
    {
      '1': 'automation_changed',
      '3': 34,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationChangedNotice',
      '9': 0,
      '10': 'automationChanged'
    },
    {
      '1': 'artifact_changed',
      '3': 35,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactChangedNotice',
      '9': 0,
      '10': 'artifactChanged'
    },
    {
      '1': 'direct_endpoints_changed',
      '3': 36,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DirectEndpointsChangedNotice',
      '9': 0,
      '10': 'directEndpointsChanged'
    },
    {
      '1': 'plugin_window_command',
      '3': 37,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowCommandNotice',
      '9': 0,
      '10': 'pluginWindowCommand'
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
    'bWVQcm9wb3NhbE5vdGljZUgAUhJyZXBvUmVuYW1lUHJvcG9zYWwSTwoPcXVvdGFfdGhyZXNob2'
    'xkGBkgASgLMiQudmVyZG9yLmNvcmUudjEuUXVvdGFUaHJlc2hvbGROb3RpY2VIAFIOcXVvdGFU'
    'aHJlc2hvbGQSPwoKbm90aWNlX2dhcBgaIAEoCzIeLnZlcmRvci5jb3JlLnYxLk5vdGljZUdhcE'
    'V2ZW50SABSCW5vdGljZUdhcBJMCg5jb25maWdfY2hhbmdlZBgbIAEoCzIjLnZlcmRvci5jb3Jl'
    'LnYxLkNvbmZpZ0NoYW5nZWROb3RpY2VIAFINY29uZmlnQ2hhbmdlZBJlChdoYXJuZXNzX2NhdG'
    'Fsb2dfY2hhbmdlZBgcIAEoCzIrLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NDYXRhbG9nQ2hhbmdl'
    'ZE5vdGljZUgAUhVoYXJuZXNzQ2F0YWxvZ0NoYW5nZWQSXAoUcmVwb19saWJyYXJ5X2NoYW5nZW'
    'QYHSABKAsyKC52ZXJkb3IuY29yZS52MS5SZXBvTGlicmFyeUNoYW5nZWROb3RpY2VIAFIScmVw'
    'b0xpYnJhcnlDaGFuZ2VkEl8KFWJyb3dzZXJfY29udHJvbF9zdGF0ZRgeIAEoCzIpLnZlcmRvci'
    '5jb3JlLnYxLkJyb3dzZXJDb250cm9sU3RhdGVOb3RpY2VIAFITYnJvd3NlckNvbnRyb2xTdGF0'
    'ZRJiChZwbHVnaW5fYWN0aW9uX2FwcHJvdmFsGB8gASgLMioudmVyZG9yLmNvcmUudjEuUGx1Z2'
    'luQWN0aW9uQXBwcm92YWxOb3RpY2VIAFIUcGx1Z2luQWN0aW9uQXBwcm92YWwSYgoWY29tcHV0'
    'ZXJfY29udHJvbF9zdGF0ZRggIAEoCzIqLnZlcmRvci5jb3JlLnYxLkNvbXB1dGVyQ29udHJvbF'
    'N0YXRlTm90aWNlSABSFGNvbXB1dGVyQ29udHJvbFN0YXRlEmwKGnNlc3Npb25fcmlnaHRfc2lk'
    'ZV9jaGFuZ2VkGCEgASgLMi0udmVyZG9yLmNvcmUudjEuU2Vzc2lvblJpZ2h0U2lkZUNoYW5nZW'
    'ROb3RpY2VIAFIXc2Vzc2lvblJpZ2h0U2lkZUNoYW5nZWQSWAoSYXV0b21hdGlvbl9jaGFuZ2Vk'
    'GCIgASgLMicudmVyZG9yLmNvcmUudjEuQXV0b21hdGlvbkNoYW5nZWROb3RpY2VIAFIRYXV0b2'
    '1hdGlvbkNoYW5nZWQSUgoQYXJ0aWZhY3RfY2hhbmdlZBgjIAEoCzIlLnZlcmRvci5jb3JlLnYx'
    'LkFydGlmYWN0Q2hhbmdlZE5vdGljZUgAUg9hcnRpZmFjdENoYW5nZWQSaAoYZGlyZWN0X2VuZH'
    'BvaW50c19jaGFuZ2VkGCQgASgLMiwudmVyZG9yLmNvcmUudjEuRGlyZWN0RW5kcG9pbnRzQ2hh'
    'bmdlZE5vdGljZUgAUhZkaXJlY3RFbmRwb2ludHNDaGFuZ2VkEl8KFXBsdWdpbl93aW5kb3dfY2'
    '9tbWFuZBglIAEoCzIpLnZlcmRvci5jb3JlLnYxLlBsdWdpbldpbmRvd0NvbW1hbmROb3RpY2VI'
    'AFITcGx1Z2luV2luZG93Q29tbWFuZEIJCgdwYXlsb2Fk');

@$core.Deprecated('Use configChangedNoticeDescriptor instead')
const ConfigChangedNotice$json = {
  '1': 'ConfigChangedNotice',
  '2': [
    {'1': 'scope', '3': 1, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
  ],
};

/// Descriptor for `ConfigChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List configChangedNoticeDescriptor = $convert.base64Decode(
    'ChNDb25maWdDaGFuZ2VkTm90aWNlEhQKBXNjb3BlGAEgASgJUgVzY29wZRIaCghyZXZpc2lvbh'
    'gCIAEoBFIIcmV2aXNpb24=');

@$core.Deprecated('Use harnessCatalogChangedNoticeDescriptor instead')
const HarnessCatalogChangedNotice$json = {
  '1': 'HarnessCatalogChangedNotice',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'action', '3': 2, '4': 1, '5': 9, '10': 'action'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `HarnessCatalogChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessCatalogChangedNoticeDescriptor =
    $convert.base64Decode(
        'ChtIYXJuZXNzQ2F0YWxvZ0NoYW5nZWROb3RpY2USHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3'
        'ZpZGVySWQSFgoGYWN0aW9uGAIgASgJUgZhY3Rpb24SHQoKYWNjb3VudF9pZBgDIAEoCVIJYWNj'
        'b3VudElk');

@$core.Deprecated('Use repoLibraryChangedNoticeDescriptor instead')
const RepoLibraryChangedNotice$json = {
  '1': 'RepoLibraryChangedNotice',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'action', '3': 2, '4': 1, '5': 9, '10': 'action'},
  ],
};

/// Descriptor for `RepoLibraryChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoLibraryChangedNoticeDescriptor =
    $convert.base64Decode(
        'ChhSZXBvTGlicmFyeUNoYW5nZWROb3RpY2USFwoHcmVwb19pZBgBIAEoCVIGcmVwb0lkEhYKBm'
        'FjdGlvbhgCIAEoCVIGYWN0aW9u');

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
    {
      '1': 'recovery',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.StreamRecoveryInfo',
      '10': 'recovery'
    },
  ],
};

/// Descriptor for `NoticeHeartbeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noticeHeartbeatDescriptor = $convert.base64Decode(
    'Cg9Ob3RpY2VIZWFydGJlYXQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaBI+Cg'
    'hyZWNvdmVyeRgCIAEoCzIiLnZlcmRvci5jb3JlLnYxLlN0cmVhbVJlY292ZXJ5SW5mb1IIcmVj'
    'b3Zlcnk=');

@$core.Deprecated('Use noticeGapEventDescriptor instead')
const NoticeGapEvent$json = {
  '1': 'NoticeGapEvent',
  '2': [
    {
      '1': 'requested_after_notice_id',
      '3': 1,
      '4': 1,
      '5': 4,
      '10': 'requestedAfterNoticeId'
    },
    {
      '1': 'earliest_available_notice_id',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'earliestAvailableNoticeId'
    },
    {'1': 'latest_notice_id', '3': 3, '4': 1, '5': 4, '10': 'latestNoticeId'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'required_resync_domains',
      '3': 5,
      '4': 3,
      '5': 9,
      '10': 'requiredResyncDomains'
    },
    {
      '1': 'recovery',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.StreamRecoveryInfo',
      '10': 'recovery'
    },
  ],
};

/// Descriptor for `NoticeGapEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noticeGapEventDescriptor = $convert.base64Decode(
    'Cg5Ob3RpY2VHYXBFdmVudBI5ChlyZXF1ZXN0ZWRfYWZ0ZXJfbm90aWNlX2lkGAEgASgEUhZyZX'
    'F1ZXN0ZWRBZnRlck5vdGljZUlkEj8KHGVhcmxpZXN0X2F2YWlsYWJsZV9ub3RpY2VfaWQYAiAB'
    'KARSGWVhcmxpZXN0QXZhaWxhYmxlTm90aWNlSWQSKAoQbGF0ZXN0X25vdGljZV9pZBgDIAEoBF'
    'IObGF0ZXN0Tm90aWNlSWQSFgoGcmVhc29uGAQgASgJUgZyZWFzb24SNgoXcmVxdWlyZWRfcmVz'
    'eW5jX2RvbWFpbnMYBSADKAlSFXJlcXVpcmVkUmVzeW5jRG9tYWlucxI+CghyZWNvdmVyeRgGIA'
    'EoCzIiLnZlcmRvci5jb3JlLnYxLlN0cmVhbVJlY292ZXJ5SW5mb1IIcmVjb3Zlcnk=');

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
    {
      '1': 'spawned_by_session_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'spawnedBySessionId'
    },
    {'1': 'preview_summary', '3': 7, '4': 1, '5': 9, '10': 'previewSummary'},
    {'1': 'error_summary', '3': 8, '4': 1, '5': 9, '10': 'errorSummary'},
    {
      '1': 'waiting_for_decision',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'waitingForDecision'
    },
    {
      '1': 'foreground_phase',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionForegroundPhase',
      '10': 'foregroundPhase'
    },
    {
      '1': 'edit_diff',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionEditDiffSummary',
      '10': 'editDiff'
    },
  ],
};

/// Descriptor for `SessionChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionChangedNoticeDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uQ2hhbmdlZE5vdGljZRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSWQSFg'
    'oGYWN0aW9uGAIgASgJUgZhY3Rpb24SFAoFdGl0bGUYAyABKAlSBXRpdGxlEjsKC3R1cm5fc3Rh'
    'dHVzGAQgASgOMhoudmVyZG9yLmNvcmUudjEuVHVyblN0YXR1c1IKdHVyblN0YXR1cxIdCgpsYX'
    'Rlc3Rfc2VxGAUgASgEUglsYXRlc3RTZXESMQoVc3Bhd25lZF9ieV9zZXNzaW9uX2lkGAYgASgJ'
    'UhJzcGF3bmVkQnlTZXNzaW9uSWQSJwoPcHJldmlld19zdW1tYXJ5GAcgASgJUg5wcmV2aWV3U3'
    'VtbWFyeRIjCg1lcnJvcl9zdW1tYXJ5GAggASgJUgxlcnJvclN1bW1hcnkSMAoUd2FpdGluZ19m'
    'b3JfZGVjaXNpb24YCSABKAhSEndhaXRpbmdGb3JEZWNpc2lvbhJRChBmb3JlZ3JvdW5kX3BoYX'
    'NlGAogASgOMiYudmVyZG9yLmNvcmUudjEuU2Vzc2lvbkZvcmVncm91bmRQaGFzZVIPZm9yZWdy'
    'b3VuZFBoYXNlEkMKCWVkaXRfZGlmZhgLIAEoCzImLnZlcmRvci5jb3JlLnYxLlNlc3Npb25FZG'
    'l0RGlmZlN1bW1hcnlSCGVkaXREaWZm');

@$core.Deprecated('Use sessionRightSideChangedNoticeDescriptor instead')
const SessionRightSideChangedNotice$json = {
  '1': 'SessionRightSideChangedNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
    {
      '1': 'updated_by_client_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'updatedByClientId'
    },
    {'1': 'updated_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `SessionRightSideChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRightSideChangedNoticeDescriptor = $convert.base64Decode(
    'Ch1TZXNzaW9uUmlnaHRTaWRlQ2hhbmdlZE5vdGljZRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZX'
    'NzaW9uSWQSGgoIcmV2aXNpb24YAiABKARSCHJldmlzaW9uEi8KFHVwZGF0ZWRfYnlfY2xpZW50'
    'X2lkGAMgASgJUhF1cGRhdGVkQnlDbGllbnRJZBImCg91cGRhdGVkX3VuaXhfbXMYBCABKANSDX'
    'VwZGF0ZWRVbml4TXM=');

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
    {
      '1': 'origin_harness_kind',
      '3': 12,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'originHarnessKind'
    },
    {'1': 'origin_model_id', '3': 13, '4': 1, '5': 9, '10': 'originModelId'},
    {'1': 'origin_title', '3': 14, '4': 1, '5': 9, '10': 'originTitle'},
    {'1': 'decision_context', '3': 15, '4': 1, '5': 9, '10': 'decisionContext'},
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
    'oQaW50ZXJhY3Rpb25fa2luZBgLIAEoCVIPaW50ZXJhY3Rpb25LaW5kEksKE29yaWdpbl9oYXJu'
    'ZXNzX2tpbmQYDCABKA4yGy52ZXJkb3IuY29yZS52MS5IYXJuZXNzS2luZFIRb3JpZ2luSGFybm'
    'Vzc0tpbmQSJgoPb3JpZ2luX21vZGVsX2lkGA0gASgJUg1vcmlnaW5Nb2RlbElkEiEKDG9yaWdp'
    'bl90aXRsZRgOIAEoCVILb3JpZ2luVGl0bGUSKQoQZGVjaXNpb25fY29udGV4dBgPIAEoCVIPZG'
    'VjaXNpb25Db250ZXh0');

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
    {'1': 'error_reason', '3': 4, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DaemonStatusNotice.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [DaemonStatusNotice_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use daemonStatusNoticeDescriptor instead')
const DaemonStatusNotice_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `DaemonStatusNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List daemonStatusNoticeDescriptor = $convert.base64Decode(
    'ChJEYWVtb25TdGF0dXNOb3RpY2USIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaB'
    'IUCgVsZXZlbBgCIAEoCVIFbGV2ZWwSGAoHbWVzc2FnZRgDIAEoCVIHbWVzc2FnZRIhCgxlcnJv'
    'cl9yZWFzb24YBCABKAlSC2Vycm9yUmVhc29uElwKDmVycm9yX21ldGFkYXRhGAUgAygLMjUudm'
    'VyZG9yLmNvcmUudjEuRGFlbW9uU3RhdHVzTm90aWNlLkVycm9yTWV0YWRhdGFFbnRyeVINZXJy'
    'b3JNZXRhZGF0YRpAChJFcnJvck1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdm'
    'FsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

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
    {'1': 'grant_revision', '3': 8, '4': 1, '5': 4, '10': 'grantRevision'},
    {'1': 'severity', '3': 9, '4': 1, '5': 9, '10': 'severity'},
    {'1': 'error_reason', '3': 10, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginStateChangedNotice.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [PluginStateChangedNotice_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use pluginStateChangedNoticeDescriptor instead')
const PluginStateChangedNotice_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PluginStateChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginStateChangedNoticeDescriptor = $convert.base64Decode(
    'ChhQbHVnaW5TdGF0ZUNoYW5nZWROb3RpY2USGwoJcGx1Z2luX2lkGAEgASgJUghwbHVnaW5JZB'
    'IlCg53b3Jrc3BhY2Vfcm9vdBgCIAEoCVINd29ya3NwYWNlUm9vdBI6CgVzdGF0ZRgDIAEoDjIk'
    'LnZlcmRvci5jb3JlLnYxLlBsdWdpbkxpZmVjeWNsZVN0YXRlUgVzdGF0ZRIYCgd0cnVzdGVkGA'
    'QgASgIUgd0cnVzdGVkEhgKB2VuYWJsZWQYBSABKAhSB2VuYWJsZWQSFgoGcmVhc29uGAYgASgJ'
    'UgZyZWFzb24SIwoNbWFuaWZlc3RfaGFzaBgHIAEoCVIMbWFuaWZlc3RIYXNoEiUKDmdyYW50X3'
    'JldmlzaW9uGAggASgEUg1ncmFudFJldmlzaW9uEhoKCHNldmVyaXR5GAkgASgJUghzZXZlcml0'
    'eRIhCgxlcnJvcl9yZWFzb24YCiABKAlSC2Vycm9yUmVhc29uEmIKDmVycm9yX21ldGFkYXRhGA'
    'sgAygLMjsudmVyZG9yLmNvcmUudjEuUGx1Z2luU3RhdGVDaGFuZ2VkTm90aWNlLkVycm9yTWV0'
    'YWRhdGFFbnRyeVINZXJyb3JNZXRhZGF0YRpAChJFcnJvck1ldGFkYXRhRW50cnkSEAoDa2V5GA'
    'EgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use pluginActionApprovalNoticeDescriptor instead')
const PluginActionApprovalNotice$json = {
  '1': 'PluginActionApprovalNotice',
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

/// Descriptor for `PluginActionApprovalNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginActionApprovalNoticeDescriptor =
    $convert.base64Decode(
        'ChpQbHVnaW5BY3Rpb25BcHByb3ZhbE5vdGljZRJECghhcHByb3ZhbBgBIAEoCzIoLnZlcmRvci'
        '5jb3JlLnYxLlBsdWdpbkFjdGlvbkFwcHJvdmFsSW5mb1IIYXBwcm92YWw=');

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
    {
      '1': 'navigate_target',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginUiNavigateTarget',
      '10': 'navigateTarget'
    },
    {
      '1': 'refresh_board_status',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'refreshBoardStatus'
    },
    {'1': 'session_id', '3': 13, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'refresh_activation',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'refreshActivation'
    },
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
    'KAlSCnRvYXN0TGV2ZWwSTwoPbmF2aWdhdGVfdGFyZ2V0GAsgASgLMiYudmVyZG9yLmNvcmUudj'
    'EuUGx1Z2luVWlOYXZpZ2F0ZVRhcmdldFIObmF2aWdhdGVUYXJnZXQSMAoUcmVmcmVzaF9ib2Fy'
    'ZF9zdGF0dXMYDCABKAhSEnJlZnJlc2hCb2FyZFN0YXR1cxIdCgpzZXNzaW9uX2lkGA0gASgJUg'
    'lzZXNzaW9uSWQSLQoScmVmcmVzaF9hY3RpdmF0aW9uGA4gASgIUhFyZWZyZXNoQWN0aXZhdGlv'
    'bg==');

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
    {'1': 'is_worktree', '3': 8, '4': 1, '5': 8, '10': 'isWorktree'},
  ],
};

/// Descriptor for `ProjectTopologyChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectTopologyChangedNoticeDescriptor = $convert.base64Decode(
    'ChxQcm9qZWN0VG9wb2xvZ3lDaGFuZ2VkTm90aWNlEh0KCnByb2plY3RfaWQYASABKAlSCXByb2'
    'plY3RJZBIWCgZhY3Rpb24YAiABKAlSBmFjdGlvbhIZCghtb3VudF9pZBgDIAEoCVIHbW91bnRJ'
    'ZBIfCgttb3VudF9hbGlhcxgEIAEoCVIKbW91bnRBbGlhcxIsChJhY3RpdmVfdGFyZ2V0X3BhdG'
    'gYBSABKAlSEGFjdGl2ZVRhcmdldFBhdGgSNAoWYWN0aXZlX3dvcmt0cmVlX2JyYW5jaBgGIAEo'
    'CVIUYWN0aXZlV29ya3RyZWVCcmFuY2gSHwoLbGF5b3V0X21vZGUYByABKAlSCmxheW91dE1vZG'
    'USHwoLaXNfd29ya3RyZWUYCCABKAhSCmlzV29ya3RyZWU=');

@$core.Deprecated('Use subSessionChangedNoticeDescriptor instead')
const SubSessionChangedNotice$json = {
  '1': 'SubSessionChangedNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'parent_session_id', '3': 2, '4': 1, '5': 9, '10': 'parentSessionId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
    {'1': 'subsession_state', '3': 4, '4': 1, '5': 9, '10': 'subsessionState'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'control_mode',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'controlMode'
    },
    {
      '1': 'harness_kind',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'model_id', '3': 8, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `SubSessionChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subSessionChangedNoticeDescriptor = $convert.base64Decode(
    'ChdTdWJTZXNzaW9uQ2hhbmdlZE5vdGljZRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSW'
    'QSKgoRcGFyZW50X3Nlc3Npb25faWQYAiABKAlSD3BhcmVudFNlc3Npb25JZBIWCgZhY3Rpb24Y'
    'AyABKAlSBmFjdGlvbhIpChBzdWJzZXNzaW9uX3N0YXRlGAQgASgJUg9zdWJzZXNzaW9uU3RhdG'
    'USFAoFdGl0bGUYBSABKAlSBXRpdGxlEkUKDGNvbnRyb2xfbW9kZRgGIAEoDjIiLnZlcmRvci5j'
    'b3JlLnYxLlNlc3Npb25Db250cm9sTW9kZVILY29udHJvbE1vZGUSPgoMaGFybmVzc19raW5kGA'
    'cgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVzc0tpbmRSC2hhcm5lc3NLaW5kEhkKCG1vZGVs'
    'X2lkGAggASgJUgdtb2RlbElk');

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

@$core.Deprecated('Use quotaThresholdNoticeDescriptor instead')
const QuotaThresholdNotice$json = {
  '1': 'QuotaThresholdNotice',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'window_id', '3': 3, '4': 1, '5': 9, '10': 'windowId'},
    {'1': 'used_percent', '3': 4, '4': 1, '5': 1, '10': 'usedPercent'},
    {'1': 'resets_at_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'resetsAtUnixMs'},
    {'1': 'level', '3': 6, '4': 1, '5': 9, '10': 'level'},
    {'1': 'account_id', '3': 7, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 8, '4': 1, '5': 9, '10': 'accountLabel'},
  ],
};

/// Descriptor for `QuotaThresholdNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quotaThresholdNoticeDescriptor = $convert.base64Decode(
    'ChRRdW90YVRocmVzaG9sZE5vdGljZRIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZXJJZB'
    'IhCgxkaXNwbGF5X25hbWUYAiABKAlSC2Rpc3BsYXlOYW1lEhsKCXdpbmRvd19pZBgDIAEoCVII'
    'd2luZG93SWQSIQoMdXNlZF9wZXJjZW50GAQgASgBUgt1c2VkUGVyY2VudBIpChFyZXNldHNfYX'
    'RfdW5peF9tcxgFIAEoA1IOcmVzZXRzQXRVbml4TXMSFAoFbGV2ZWwYBiABKAlSBWxldmVsEh0K'
    'CmFjY291bnRfaWQYByABKAlSCWFjY291bnRJZBIjCg1hY2NvdW50X2xhYmVsGAggASgJUgxhY2'
    'NvdW50TGFiZWw=');

@$core.Deprecated('Use browserControlStateNoticeDescriptor instead')
const BrowserControlStateNotice$json = {
  '1': 'BrowserControlStateNotice',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'tab_id', '3': 2, '4': 1, '5': 9, '10': 'tabId'},
    {
      '1': 'control_state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.BrowserControlState',
      '10': 'controlState'
    },
    {'1': 'control_epoch', '3': 4, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'state_revision', '3': 5, '4': 1, '5': 4, '10': 'stateRevision'},
    {'1': 'display_host', '3': 6, '4': 1, '5': 9, '10': 'displayHost'},
    {'1': 'pause_reason', '3': 7, '4': 1, '5': 9, '10': 'pauseReason'},
  ],
};

/// Descriptor for `BrowserControlStateNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List browserControlStateNoticeDescriptor = $convert.base64Decode(
    'ChlCcm93c2VyQ29udHJvbFN0YXRlTm90aWNlEh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIVCgZ0YWJfaWQYAiABKAlSBXRhYklkEkgKDWNvbnRyb2xfc3RhdGUYAyABKA4yIy52ZXJk'
    'b3IuY29yZS52MS5Ccm93c2VyQ29udHJvbFN0YXRlUgxjb250cm9sU3RhdGUSIwoNY29udHJvbF'
    '9lcG9jaBgEIAEoBFIMY29udHJvbEVwb2NoEiUKDnN0YXRlX3JldmlzaW9uGAUgASgEUg1zdGF0'
    'ZVJldmlzaW9uEiEKDGRpc3BsYXlfaG9zdBgGIAEoCVILZGlzcGxheUhvc3QSIQoMcGF1c2Vfcm'
    'Vhc29uGAcgASgJUgtwYXVzZVJlYXNvbg==');

@$core.Deprecated('Use computerControlStateNoticeDescriptor instead')
const ComputerControlStateNotice$json = {
  '1': 'ComputerControlStateNotice',
  '2': [
    {'1': 'lease_id', '3': 1, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {
      '1': 'state',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerControlState',
      '10': 'state'
    },
    {'1': 'control_epoch', '3': 5, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'target_alias', '3': 6, '4': 1, '5': 9, '10': 'targetAlias'},
    {'1': 'reason', '3': 7, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'state_revision', '3': 8, '4': 1, '5': 4, '10': 'stateRevision'},
  ],
};

/// Descriptor for `ComputerControlStateNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerControlStateNoticeDescriptor = $convert.base64Decode(
    'ChpDb21wdXRlckNvbnRyb2xTdGF0ZU5vdGljZRIZCghsZWFzZV9pZBgBIAEoCVIHbGVhc2VJZB'
    'IdCgpzZXNzaW9uX2lkGAIgASgJUglzZXNzaW9uSWQSFwoHdHVybl9pZBgDIAEoCVIGdHVybklk'
    'EjoKBXN0YXRlGAQgASgOMiQudmVyZG9yLmNvcmUudjEuQ29tcHV0ZXJDb250cm9sU3RhdGVSBX'
    'N0YXRlEiMKDWNvbnRyb2xfZXBvY2gYBSABKARSDGNvbnRyb2xFcG9jaBIhCgx0YXJnZXRfYWxp'
    'YXMYBiABKAlSC3RhcmdldEFsaWFzEhYKBnJlYXNvbhgHIAEoCVIGcmVhc29uEiUKDnN0YXRlX3'
    'JldmlzaW9uGAggASgEUg1zdGF0ZVJldmlzaW9u');

@$core.Deprecated('Use automationChangedNoticeDescriptor instead')
const AutomationChangedNotice$json = {
  '1': 'AutomationChangedNotice',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {'1': 'run_id', '3': 2, '4': 1, '5': 9, '10': 'runId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
    {'1': 'revision', '3': 4, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'state', '3': 5, '4': 1, '5': 9, '10': 'state'},
    {'1': 'schedule_title', '3': 6, '4': 1, '5': 9, '10': 'scheduleTitle'},
    {'1': 'session_id', '3': 7, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `AutomationChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationChangedNoticeDescriptor = $convert.base64Decode(
    'ChdBdXRvbWF0aW9uQ2hhbmdlZE5vdGljZRIfCgtzY2hlZHVsZV9pZBgBIAEoCVIKc2NoZWR1bG'
    'VJZBIVCgZydW5faWQYAiABKAlSBXJ1bklkEhYKBmFjdGlvbhgDIAEoCVIGYWN0aW9uEhoKCHJl'
    'dmlzaW9uGAQgASgEUghyZXZpc2lvbhIUCgVzdGF0ZRgFIAEoCVIFc3RhdGUSJQoOc2NoZWR1bG'
    'VfdGl0bGUYBiABKAlSDXNjaGVkdWxlVGl0bGUSHQoKc2Vzc2lvbl9pZBgHIAEoCVIJc2Vzc2lv'
    'bklk');

@$core.Deprecated('Use artifactChangedNoticeDescriptor instead')
const ArtifactChangedNotice$json = {
  '1': 'ArtifactChangedNotice',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'action', '3': 4, '4': 1, '5': 9, '10': 'action'},
    {'1': 'type_name', '3': 5, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'title', '3': 6, '4': 1, '5': 9, '10': 'title'},
    {'1': 'head_version', '3': 7, '4': 1, '5': 4, '10': 'headVersion'},
    {'1': 'seen_version', '3': 8, '4': 1, '5': 4, '10': 'seenVersion'},
  ],
};

/// Descriptor for `ArtifactChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactChangedNoticeDescriptor = $convert.base64Decode(
    'ChVBcnRpZmFjdENoYW5nZWROb3RpY2USHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SW'
    'QSHQoKcHJvamVjdF9pZBgCIAEoCVIJcHJvamVjdElkEh0KCnNlc3Npb25faWQYAyABKAlSCXNl'
    'c3Npb25JZBIWCgZhY3Rpb24YBCABKAlSBmFjdGlvbhIbCgl0eXBlX25hbWUYBSABKAlSCHR5cG'
    'VOYW1lEhQKBXRpdGxlGAYgASgJUgV0aXRsZRIhCgxoZWFkX3ZlcnNpb24YByABKARSC2hlYWRW'
    'ZXJzaW9uEiEKDHNlZW5fdmVyc2lvbhgIIAEoBFILc2VlblZlcnNpb24=');

@$core.Deprecated('Use directEndpointsChangedNoticeDescriptor instead')
const DirectEndpointsChangedNotice$json = {
  '1': 'DirectEndpointsChangedNotice',
  '2': [
    {
      '1': 'direct_endpoints',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DirectEndpointInfo',
      '10': 'directEndpoints'
    },
    {'1': 'cert_sha256', '3': 2, '4': 1, '5': 9, '10': 'certSha256'},
    {'1': 'updated_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `DirectEndpointsChangedNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directEndpointsChangedNoticeDescriptor = $convert.base64Decode(
    'ChxEaXJlY3RFbmRwb2ludHNDaGFuZ2VkTm90aWNlEk0KEGRpcmVjdF9lbmRwb2ludHMYASADKA'
    'syIi52ZXJkb3IuY29yZS52MS5EaXJlY3RFbmRwb2ludEluZm9SD2RpcmVjdEVuZHBvaW50cxIf'
    'CgtjZXJ0X3NoYTI1NhgCIAEoCVIKY2VydFNoYTI1NhImCg91cGRhdGVkX3VuaXhfbXMYAyABKA'
    'NSDXVwZGF0ZWRVbml4TXM=');

@$core.Deprecated('Use pluginWindowCommandNoticeDescriptor instead')
const PluginWindowCommandNotice$json = {
  '1': 'PluginWindowCommandNotice',
  '2': [
    {'1': 'plugin_id', '3': 1, '4': 1, '5': 9, '10': 'pluginId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'op', '3': 4, '4': 1, '5': 9, '10': 'op'},
    {'1': 'window_key', '3': 5, '4': 1, '5': 9, '10': 'windowKey'},
    {'1': 'preset', '3': 6, '4': 1, '5': 9, '10': 'preset'},
    {'1': 'blueprint_key', '3': 7, '4': 1, '5': 9, '10': 'blueprintKey'},
    {'1': 'title', '3': 8, '4': 1, '5': 9, '10': 'title'},
    {'1': 'view_id', '3': 9, '4': 1, '5': 9, '10': 'viewId'},
    {'1': 'entry', '3': 10, '4': 1, '5': 9, '10': 'entry'},
    {'1': 'state_json', '3': 11, '4': 1, '5': 9, '10': 'stateJson'},
    {'1': 'preferred_width', '3': 12, '4': 1, '5': 13, '10': 'preferredWidth'},
    {
      '1': 'preferred_height',
      '3': 13,
      '4': 1,
      '5': 13,
      '10': 'preferredHeight'
    },
    {
      '1': 'always_on_top',
      '3': 14,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'alwaysOnTop',
      '17': true
    },
    {
      '1': 'resizable',
      '3': 15,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'resizable',
      '17': true
    },
    {'1': 'user_initiated', '3': 16, '4': 1, '5': 8, '10': 'userInitiated'},
    {
      '1': 'visible',
      '3': 17,
      '4': 1,
      '5': 8,
      '9': 2,
      '10': 'visible',
      '17': true
    },
    {
      '1': 'summary',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginWindowSummary',
      '10': 'summary'
    },
    {'1': 'refresh_view', '3': 19, '4': 1, '5': 8, '10': 'refreshView'},
  ],
  '8': [
    {'1': '_always_on_top'},
    {'1': '_resizable'},
    {'1': '_visible'},
  ],
};

/// Descriptor for `PluginWindowCommandNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginWindowCommandNoticeDescriptor = $convert.base64Decode(
    'ChlQbHVnaW5XaW5kb3dDb21tYW5kTm90aWNlEhsKCXBsdWdpbl9pZBgBIAEoCVIIcGx1Z2luSW'
    'QSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSHQoKc2Vzc2lvbl9pZBgD'
    'IAEoCVIJc2Vzc2lvbklkEg4KAm9wGAQgASgJUgJvcBIdCgp3aW5kb3dfa2V5GAUgASgJUgl3aW'
    '5kb3dLZXkSFgoGcHJlc2V0GAYgASgJUgZwcmVzZXQSIwoNYmx1ZXByaW50X2tleRgHIAEoCVIM'
    'Ymx1ZXByaW50S2V5EhQKBXRpdGxlGAggASgJUgV0aXRsZRIXCgd2aWV3X2lkGAkgASgJUgZ2aW'
    'V3SWQSFAoFZW50cnkYCiABKAlSBWVudHJ5Eh0KCnN0YXRlX2pzb24YCyABKAlSCXN0YXRlSnNv'
    'bhInCg9wcmVmZXJyZWRfd2lkdGgYDCABKA1SDnByZWZlcnJlZFdpZHRoEikKEHByZWZlcnJlZF'
    '9oZWlnaHQYDSABKA1SD3ByZWZlcnJlZEhlaWdodBInCg1hbHdheXNfb25fdG9wGA4gASgISABS'
    'C2Fsd2F5c09uVG9wiAEBEiEKCXJlc2l6YWJsZRgPIAEoCEgBUglyZXNpemFibGWIAQESJQoOdX'
    'Nlcl9pbml0aWF0ZWQYECABKAhSDXVzZXJJbml0aWF0ZWQSHQoHdmlzaWJsZRgRIAEoCEgCUgd2'
    'aXNpYmxliAEBEj0KB3N1bW1hcnkYEiABKAsyIy52ZXJkb3IuY29yZS52MS5QbHVnaW5XaW5kb3'
    'dTdW1tYXJ5UgdzdW1tYXJ5EiEKDHJlZnJlc2hfdmlldxgTIAEoCFILcmVmcmVzaFZpZXdCEAoO'
    'X2Fsd2F5c19vbl90b3BCDAoKX3Jlc2l6YWJsZUIKCghfdmlzaWJsZQ==');
