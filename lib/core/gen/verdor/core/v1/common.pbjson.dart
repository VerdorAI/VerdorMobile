// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/common.proto.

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

@$core.Deprecated('Use harnessKindDescriptor instead')
const HarnessKind$json = {
  '1': 'HarnessKind',
  '2': [
    {'1': 'HARNESS_KIND_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_KIND_BAMBOO', '2': 1},
    {'1': 'HARNESS_KIND_ACP', '2': 2},
    {'1': 'HARNESS_KIND_ANTIGRAVITY', '2': 3},
    {'1': 'HARNESS_KIND_PI', '2': 4},
    {'1': 'HARNESS_KIND_CLAUDE_CODE', '2': 5},
    {'1': 'HARNESS_KIND_CODEX', '2': 6},
  ],
};

/// Descriptor for `HarnessKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessKindDescriptor = $convert.base64Decode(
    'CgtIYXJuZXNzS2luZBIcChhIQVJORVNTX0tJTkRfVU5TUEVDSUZJRUQQABIXChNIQVJORVNTX0'
    'tJTkRfQkFNQk9PEAESFAoQSEFSTkVTU19LSU5EX0FDUBACEhwKGEhBUk5FU1NfS0lORF9BTlRJ'
    'R1JBVklUWRADEhMKD0hBUk5FU1NfS0lORF9QSRAEEhwKGEhBUk5FU1NfS0lORF9DTEFVREVfQ0'
    '9ERRAFEhYKEkhBUk5FU1NfS0lORF9DT0RFWBAG');

@$core.Deprecated('Use harnessIsolationModeDescriptor instead')
const HarnessIsolationMode$json = {
  '1': 'HarnessIsolationMode',
  '2': [
    {'1': 'HARNESS_ISOLATION_MODE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_ISOLATION_MODE_VERDOR_MANAGED', '2': 1},
    {'1': 'HARNESS_ISOLATION_MODE_PASSTHROUGH', '2': 2},
  ],
};

/// Descriptor for `HarnessIsolationMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessIsolationModeDescriptor = $convert.base64Decode(
    'ChRIYXJuZXNzSXNvbGF0aW9uTW9kZRImCiJIQVJORVNTX0lTT0xBVElPTl9NT0RFX1VOU1BFQ0'
    'lGSUVEEAASKQolSEFSTkVTU19JU09MQVRJT05fTU9ERV9WRVJET1JfTUFOQUdFRBABEiYKIkhB'
    'Uk5FU1NfSVNPTEFUSU9OX01PREVfUEFTU1RIUk9VR0gQAg==');

@$core.Deprecated('Use steerCapabilityDescriptor instead')
const SteerCapability$json = {
  '1': 'SteerCapability',
  '2': [
    {'1': 'STEER_CAPABILITY_UNSPECIFIED', '2': 0},
    {'1': 'STEER_CAPABILITY_FOLLOW_UP_ONLY', '2': 1},
    {'1': 'STEER_CAPABILITY_SEGMENT_RESUME', '2': 2},
    {'1': 'STEER_CAPABILITY_COOPERATIVE_BOUNDARY', '2': 3},
    {'1': 'STEER_CAPABILITY_NATIVE_STEER', '2': 4},
  ],
};

/// Descriptor for `SteerCapability`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List steerCapabilityDescriptor = $convert.base64Decode(
    'Cg9TdGVlckNhcGFiaWxpdHkSIAocU1RFRVJfQ0FQQUJJTElUWV9VTlNQRUNJRklFRBAAEiMKH1'
    'NURUVSX0NBUEFCSUxJVFlfRk9MTE9XX1VQX09OTFkQARIjCh9TVEVFUl9DQVBBQklMSVRZX1NF'
    'R01FTlRfUkVTVU1FEAISKQolU1RFRVJfQ0FQQUJJTElUWV9DT09QRVJBVElWRV9CT1VOREFSWR'
    'ADEiEKHVNURUVSX0NBUEFCSUxJVFlfTkFUSVZFX1NURUVSEAQ=');

@$core.Deprecated('Use promptImageCapabilityDescriptor instead')
const PromptImageCapability$json = {
  '1': 'PromptImageCapability',
  '2': [
    {'1': 'PROMPT_IMAGE_CAPABILITY_UNSPECIFIED', '2': 0},
    {'1': 'PROMPT_IMAGE_CAPABILITY_SUPPORTED', '2': 1},
    {'1': 'PROMPT_IMAGE_CAPABILITY_UNSUPPORTED', '2': 2},
  ],
};

/// Descriptor for `PromptImageCapability`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List promptImageCapabilityDescriptor = $convert.base64Decode(
    'ChVQcm9tcHRJbWFnZUNhcGFiaWxpdHkSJwojUFJPTVBUX0lNQUdFX0NBUEFCSUxJVFlfVU5TUE'
    'VDSUZJRUQQABIlCiFQUk9NUFRfSU1BR0VfQ0FQQUJJTElUWV9TVVBQT1JURUQQARInCiNQUk9N'
    'UFRfSU1BR0VfQ0FQQUJJTElUWV9VTlNVUFBPUlRFRBAC');

@$core.Deprecated('Use harnessGroupDescriptor instead')
const HarnessGroup$json = {
  '1': 'HarnessGroup',
  '2': [
    {'1': 'HARNESS_GROUP_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_GROUP_NATIVE', '2': 1},
    {'1': 'HARNESS_GROUP_INTERNATIONAL', '2': 2},
    {'1': 'HARNESS_GROUP_DOMESTIC', '2': 3},
    {'1': 'HARNESS_GROUP_OPEN_SOURCE', '2': 4},
    {'1': 'HARNESS_GROUP_CUSTOM', '2': 5},
  ],
};

/// Descriptor for `HarnessGroup`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessGroupDescriptor = $convert.base64Decode(
    'CgxIYXJuZXNzR3JvdXASHQoZSEFSTkVTU19HUk9VUF9VTlNQRUNJRklFRBAAEhgKFEhBUk5FU1'
    'NfR1JPVVBfTkFUSVZFEAESHwobSEFSTkVTU19HUk9VUF9JTlRFUk5BVElPTkFMEAISGgoWSEFS'
    'TkVTU19HUk9VUF9ET01FU1RJQxADEh0KGUhBUk5FU1NfR1JPVVBfT1BFTl9TT1VSQ0UQBBIYCh'
    'RIQVJORVNTX0dST1VQX0NVU1RPTRAF');

@$core.Deprecated('Use harnessCatalogTierDescriptor instead')
const HarnessCatalogTier$json = {
  '1': 'HarnessCatalogTier',
  '2': [
    {'1': 'HARNESS_CATALOG_TIER_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_CATALOG_TIER_FEATURED', '2': 1},
    {'1': 'HARNESS_CATALOG_TIER_CURATED', '2': 2},
  ],
};

/// Descriptor for `HarnessCatalogTier`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessCatalogTierDescriptor = $convert.base64Decode(
    'ChJIYXJuZXNzQ2F0YWxvZ1RpZXISJAogSEFSTkVTU19DQVRBTE9HX1RJRVJfVU5TUEVDSUZJRU'
    'QQABIhCh1IQVJORVNTX0NBVEFMT0dfVElFUl9GRUFUVVJFRBABEiAKHEhBUk5FU1NfQ0FUQUxP'
    'R19USUVSX0NVUkFURUQQAg==');

@$core.Deprecated('Use harnessInstallStateDescriptor instead')
const HarnessInstallState$json = {
  '1': 'HarnessInstallState',
  '2': [
    {'1': 'HARNESS_INSTALL_STATE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_INSTALL_STATE_SYSTEM_INSTALLED', '2': 1},
    {'1': 'HARNESS_INSTALL_STATE_MANAGED_INSTALLED', '2': 2},
    {'1': 'HARNESS_INSTALL_STATE_ON_DEMAND_ENABLED', '2': 3},
    {'1': 'HARNESS_INSTALL_STATE_NOT_INSTALLED', '2': 4},
    {'1': 'HARNESS_INSTALL_STATE_DISABLED', '2': 5},
  ],
};

/// Descriptor for `HarnessInstallState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessInstallStateDescriptor = $convert.base64Decode(
    'ChNIYXJuZXNzSW5zdGFsbFN0YXRlEiUKIUhBUk5FU1NfSU5TVEFMTF9TVEFURV9VTlNQRUNJRk'
    'lFRBAAEioKJkhBUk5FU1NfSU5TVEFMTF9TVEFURV9TWVNURU1fSU5TVEFMTEVEEAESKwonSEFS'
    'TkVTU19JTlNUQUxMX1NUQVRFX01BTkFHRURfSU5TVEFMTEVEEAISKwonSEFSTkVTU19JTlNUQU'
    'xMX1NUQVRFX09OX0RFTUFORF9FTkFCTEVEEAMSJwojSEFSTkVTU19JTlNUQUxMX1NUQVRFX05P'
    'VF9JTlNUQUxMRUQQBBIiCh5IQVJORVNTX0lOU1RBTExfU1RBVEVfRElTQUJMRUQQBQ==');

@$core.Deprecated('Use harnessAuthStateDescriptor instead')
const HarnessAuthState$json = {
  '1': 'HarnessAuthState',
  '2': [
    {'1': 'HARNESS_AUTH_STATE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_AUTH_STATE_UNKNOWN', '2': 1},
    {'1': 'HARNESS_AUTH_STATE_AUTHENTICATED', '2': 2},
    {'1': 'HARNESS_AUTH_STATE_REQUIRED', '2': 3},
  ],
};

/// Descriptor for `HarnessAuthState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessAuthStateDescriptor = $convert.base64Decode(
    'ChBIYXJuZXNzQXV0aFN0YXRlEiIKHkhBUk5FU1NfQVVUSF9TVEFURV9VTlNQRUNJRklFRBAAEh'
    '4KGkhBUk5FU1NfQVVUSF9TVEFURV9VTktOT1dOEAESJAogSEFSTkVTU19BVVRIX1NUQVRFX0FV'
    'VEhFTlRJQ0FURUQQAhIfChtIQVJORVNTX0FVVEhfU1RBVEVfUkVRVUlSRUQQAw==');

@$core.Deprecated('Use harnessAuthStageDescriptor instead')
const HarnessAuthStage$json = {
  '1': 'HarnessAuthStage',
  '2': [
    {'1': 'HARNESS_AUTH_STAGE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_AUTH_STAGE_STARTING', '2': 1},
    {'1': 'HARNESS_AUTH_STAGE_URL_REQUIRED', '2': 2},
    {'1': 'HARNESS_AUTH_STAGE_TERMINAL_REQUIRED', '2': 3},
    {'1': 'HARNESS_AUTH_STAGE_VERIFYING', '2': 4},
    {'1': 'HARNESS_AUTH_STAGE_COMPLETED', '2': 5},
    {'1': 'HARNESS_AUTH_STAGE_FAILED', '2': 6},
  ],
};

/// Descriptor for `HarnessAuthStage`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessAuthStageDescriptor = $convert.base64Decode(
    'ChBIYXJuZXNzQXV0aFN0YWdlEiIKHkhBUk5FU1NfQVVUSF9TVEFHRV9VTlNQRUNJRklFRBAAEh'
    '8KG0hBUk5FU1NfQVVUSF9TVEFHRV9TVEFSVElORxABEiMKH0hBUk5FU1NfQVVUSF9TVEFHRV9V'
    'UkxfUkVRVUlSRUQQAhIoCiRIQVJORVNTX0FVVEhfU1RBR0VfVEVSTUlOQUxfUkVRVUlSRUQQAx'
    'IgChxIQVJORVNTX0FVVEhfU1RBR0VfVkVSSUZZSU5HEAQSIAocSEFSTkVTU19BVVRIX1NUQUdF'
    'X0NPTVBMRVRFRBAFEh0KGUhBUk5FU1NfQVVUSF9TVEFHRV9GQUlMRUQQBg==');

@$core.Deprecated('Use harnessInstallStageDescriptor instead')
const HarnessInstallStage$json = {
  '1': 'HarnessInstallStage',
  '2': [
    {'1': 'HARNESS_INSTALL_STAGE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_INSTALL_STAGE_RESOLVING', '2': 1},
    {'1': 'HARNESS_INSTALL_STAGE_DOWNLOADING', '2': 2},
    {'1': 'HARNESS_INSTALL_STAGE_VERIFYING', '2': 3},
    {'1': 'HARNESS_INSTALL_STAGE_EXTRACTING', '2': 4},
    {'1': 'HARNESS_INSTALL_STAGE_INSTALLING_PACKAGES', '2': 5},
    {'1': 'HARNESS_INSTALL_STAGE_READY', '2': 6},
    {'1': 'HARNESS_INSTALL_STAGE_FAILED', '2': 7},
  ],
};

/// Descriptor for `HarnessInstallStage`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessInstallStageDescriptor = $convert.base64Decode(
    'ChNIYXJuZXNzSW5zdGFsbFN0YWdlEiUKIUhBUk5FU1NfSU5TVEFMTF9TVEFHRV9VTlNQRUNJRk'
    'lFRBAAEiMKH0hBUk5FU1NfSU5TVEFMTF9TVEFHRV9SRVNPTFZJTkcQARIlCiFIQVJORVNTX0lO'
    'U1RBTExfU1RBR0VfRE9XTkxPQURJTkcQAhIjCh9IQVJORVNTX0lOU1RBTExfU1RBR0VfVkVSSU'
    'ZZSU5HEAMSJAogSEFSTkVTU19JTlNUQUxMX1NUQUdFX0VYVFJBQ1RJTkcQBBItCilIQVJORVNT'
    'X0lOU1RBTExfU1RBR0VfSU5TVEFMTElOR19QQUNLQUdFUxAFEh8KG0hBUk5FU1NfSU5TVEFMTF'
    '9TVEFHRV9SRUFEWRAGEiAKHEhBUk5FU1NfSU5TVEFMTF9TVEFHRV9GQUlMRUQQBw==');

@$core.Deprecated('Use harnessMultiAccountSupportDescriptor instead')
const HarnessMultiAccountSupport$json = {
  '1': 'HarnessMultiAccountSupport',
  '2': [
    {'1': 'HARNESS_MULTI_ACCOUNT_SUPPORT_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_MULTI_ACCOUNT_SUPPORT_UNSUPPORTED', '2': 1},
    {'1': 'HARNESS_MULTI_ACCOUNT_SUPPORT_NATIVE_ISOLATED_DIR', '2': 2},
    {'1': 'HARNESS_MULTI_ACCOUNT_SUPPORT_ENV_OVERRIDE', '2': 3},
  ],
};

/// Descriptor for `HarnessMultiAccountSupport`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessMultiAccountSupportDescriptor = $convert.base64Decode(
    'ChpIYXJuZXNzTXVsdGlBY2NvdW50U3VwcG9ydBItCilIQVJORVNTX01VTFRJX0FDQ09VTlRfU1'
    'VQUE9SVF9VTlNQRUNJRklFRBAAEi0KKUhBUk5FU1NfTVVMVElfQUNDT1VOVF9TVVBQT1JUX1VO'
    'U1VQUE9SVEVEEAESNQoxSEFSTkVTU19NVUxUSV9BQ0NPVU5UX1NVUFBPUlRfTkFUSVZFX0lTT0'
    'xBVEVEX0RJUhACEi4KKkhBUk5FU1NfTVVMVElfQUNDT1VOVF9TVVBQT1JUX0VOVl9PVkVSUklE'
    'RRAD');

@$core.Deprecated('Use harnessAccountKindDescriptor instead')
const HarnessAccountKind$json = {
  '1': 'HarnessAccountKind',
  '2': [
    {'1': 'HARNESS_ACCOUNT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_ACCOUNT_KIND_HOST_DEFAULT', '2': 1},
    {'1': 'HARNESS_ACCOUNT_KIND_MANAGED_ISOLATED', '2': 2},
    {'1': 'HARNESS_ACCOUNT_KIND_ENV_PROFILE', '2': 3},
  ],
};

/// Descriptor for `HarnessAccountKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessAccountKindDescriptor = $convert.base64Decode(
    'ChJIYXJuZXNzQWNjb3VudEtpbmQSJAogSEFSTkVTU19BQ0NPVU5UX0tJTkRfVU5TUEVDSUZJRU'
    'QQABIlCiFIQVJORVNTX0FDQ09VTlRfS0lORF9IT1NUX0RFRkFVTFQQARIpCiVIQVJORVNTX0FD'
    'Q09VTlRfS0lORF9NQU5BR0VEX0lTT0xBVEVEEAISJAogSEFSTkVTU19BQ0NPVU5UX0tJTkRfRU'
    '5WX1BST0ZJTEUQAw==');

@$core.Deprecated('Use worktreeModeDescriptor instead')
const WorktreeMode$json = {
  '1': 'WorktreeMode',
  '2': [
    {'1': 'WORKTREE_MODE_UNSPECIFIED', '2': 0},
    {'1': 'WORKTREE_MODE_NONE', '2': 1},
    {'1': 'WORKTREE_MODE_AUTO', '2': 2},
    {'1': 'WORKTREE_MODE_EXISTING', '2': 3},
  ],
};

/// Descriptor for `WorktreeMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List worktreeModeDescriptor = $convert.base64Decode(
    'CgxXb3JrdHJlZU1vZGUSHQoZV09SS1RSRUVfTU9ERV9VTlNQRUNJRklFRBAAEhYKEldPUktUUk'
    'VFX01PREVfTk9ORRABEhYKEldPUktUUkVFX01PREVfQVVUTxACEhoKFldPUktUUkVFX01PREVf'
    'RVhJU1RJTkcQAw==');

@$core.Deprecated('Use approvalDecisionKindDescriptor instead')
const ApprovalDecisionKind$json = {
  '1': 'ApprovalDecisionKind',
  '2': [
    {'1': 'APPROVAL_DECISION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'APPROVAL_DECISION_KIND_ALLOW', '2': 1},
    {'1': 'APPROVAL_DECISION_KIND_ALLOW_ALWAYS', '2': 2},
    {'1': 'APPROVAL_DECISION_KIND_DENY', '2': 3},
  ],
};

/// Descriptor for `ApprovalDecisionKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List approvalDecisionKindDescriptor = $convert.base64Decode(
    'ChRBcHByb3ZhbERlY2lzaW9uS2luZBImCiJBUFBST1ZBTF9ERUNJU0lPTl9LSU5EX1VOU1BFQ0'
    'lGSUVEEAASIAocQVBQUk9WQUxfREVDSVNJT05fS0lORF9BTExPVxABEicKI0FQUFJPVkFMX0RF'
    'Q0lTSU9OX0tJTkRfQUxMT1dfQUxXQVlTEAISHwobQVBQUk9WQUxfREVDSVNJT05fS0lORF9ERU'
    '5ZEAM=');

@$core.Deprecated('Use commandAckStatusDescriptor instead')
const CommandAckStatus$json = {
  '1': 'CommandAckStatus',
  '2': [
    {'1': 'COMMAND_ACK_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'COMMAND_ACK_STATUS_ACCEPTED', '2': 1},
    {'1': 'COMMAND_ACK_STATUS_DUPLICATE', '2': 2},
    {'1': 'COMMAND_ACK_STATUS_ALREADY_RESOLVED', '2': 3},
    {'1': 'COMMAND_ACK_STATUS_REJECTED', '2': 4},
  ],
};

/// Descriptor for `CommandAckStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commandAckStatusDescriptor = $convert.base64Decode(
    'ChBDb21tYW5kQWNrU3RhdHVzEiIKHkNPTU1BTkRfQUNLX1NUQVRVU19VTlNQRUNJRklFRBAAEh'
    '8KG0NPTU1BTkRfQUNLX1NUQVRVU19BQ0NFUFRFRBABEiAKHENPTU1BTkRfQUNLX1NUQVRVU19E'
    'VVBMSUNBVEUQAhInCiNDT01NQU5EX0FDS19TVEFUVVNfQUxSRUFEWV9SRVNPTFZFRBADEh8KG0'
    'NPTU1BTkRfQUNLX1NUQVRVU19SRUpFQ1RFRBAE');

@$core.Deprecated('Use turnStatusDescriptor instead')
const TurnStatus$json = {
  '1': 'TurnStatus',
  '2': [
    {'1': 'TURN_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'TURN_STATUS_RUNNING', '2': 1},
    {'1': 'TURN_STATUS_COMPLETED', '2': 2},
    {'1': 'TURN_STATUS_ABORTED', '2': 3},
    {'1': 'TURN_STATUS_FAILED', '2': 4},
  ],
};

/// Descriptor for `TurnStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List turnStatusDescriptor = $convert.base64Decode(
    'CgpUdXJuU3RhdHVzEhsKF1RVUk5fU1RBVFVTX1VOU1BFQ0lGSUVEEAASFwoTVFVSTl9TVEFUVV'
    'NfUlVOTklORxABEhkKFVRVUk5fU1RBVFVTX0NPTVBMRVRFRBACEhcKE1RVUk5fU1RBVFVTX0FC'
    'T1JURUQQAxIWChJUVVJOX1NUQVRVU19GQUlMRUQQBA==');

@$core.Deprecated('Use sessionForegroundPhaseDescriptor instead')
const SessionForegroundPhase$json = {
  '1': 'SessionForegroundPhase',
  '2': [
    {'1': 'SESSION_FOREGROUND_PHASE_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_FOREGROUND_PHASE_IDLE', '2': 1},
    {'1': 'SESSION_FOREGROUND_PHASE_ACTIVE', '2': 2},
    {'1': 'SESSION_FOREGROUND_PHASE_WAITING_DECISION', '2': 3},
    {'1': 'SESSION_FOREGROUND_PHASE_WAITING_ASYNC', '2': 4},
  ],
};

/// Descriptor for `SessionForegroundPhase`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionForegroundPhaseDescriptor = $convert.base64Decode(
    'ChZTZXNzaW9uRm9yZWdyb3VuZFBoYXNlEigKJFNFU1NJT05fRk9SRUdST1VORF9QSEFTRV9VTl'
    'NQRUNJRklFRBAAEiEKHVNFU1NJT05fRk9SRUdST1VORF9QSEFTRV9JRExFEAESIwofU0VTU0lP'
    'Tl9GT1JFR1JPVU5EX1BIQVNFX0FDVElWRRACEi0KKVNFU1NJT05fRk9SRUdST1VORF9QSEFTRV'
    '9XQUlUSU5HX0RFQ0lTSU9OEAMSKgomU0VTU0lPTl9GT1JFR1JPVU5EX1BIQVNFX1dBSVRJTkdf'
    'QVNZTkMQBA==');

@$core.Deprecated('Use sessionControlModeDescriptor instead')
const SessionControlMode$json = {
  '1': 'SessionControlMode',
  '2': [
    {'1': 'SESSION_CONTROL_MODE_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_CONTROL_MODE_USER_STANDARD', '2': 1},
    {'1': 'SESSION_CONTROL_MODE_AI_MANAGED', '2': 2},
    {'1': 'SESSION_CONTROL_MODE_USER_TAKEN_OVER', '2': 3},
  ],
};

/// Descriptor for `SessionControlMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionControlModeDescriptor = $convert.base64Decode(
    'ChJTZXNzaW9uQ29udHJvbE1vZGUSJAogU0VTU0lPTl9DT05UUk9MX01PREVfVU5TUEVDSUZJRU'
    'QQABImCiJTRVNTSU9OX0NPTlRST0xfTU9ERV9VU0VSX1NUQU5EQVJEEAESIwofU0VTU0lPTl9D'
    'T05UUk9MX01PREVfQUlfTUFOQUdFRBACEigKJFNFU1NJT05fQ09OVFJPTF9NT0RFX1VTRVJfVE'
    'FLRU5fT1ZFUhAD');

@$core.Deprecated('Use taskScopeDescriptor instead')
const TaskScope$json = {
  '1': 'TaskScope',
  '2': [
    {'1': 'TASK_SCOPE_UNSPECIFIED', '2': 0},
    {'1': 'TASK_SCOPE_SESSION', '2': 1},
    {'1': 'TASK_SCOPE_WORKSPACE', '2': 2},
  ],
};

/// Descriptor for `TaskScope`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskScopeDescriptor = $convert.base64Decode(
    'CglUYXNrU2NvcGUSGgoWVEFTS19TQ09QRV9VTlNQRUNJRklFRBAAEhYKElRBU0tfU0NPUEVfU0'
    'VTU0lPThABEhgKFFRBU0tfU0NPUEVfV09SS1NQQUNFEAI=');

@$core.Deprecated('Use taskStatusDescriptor instead')
const TaskStatus$json = {
  '1': 'TaskStatus',
  '2': [
    {'1': 'TASK_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'TASK_STATUS_RUNNING', '2': 1},
    {'1': 'TASK_STATUS_EXITED', '2': 2},
    {'1': 'TASK_STATUS_KILLED', '2': 3},
    {'1': 'TASK_STATUS_FAILED', '2': 4},
    {'1': 'TASK_STATUS_SCHEDULED', '2': 5},
    {'1': 'TASK_STATUS_CANCELLED', '2': 6},
    {'1': 'TASK_STATUS_UNKNOWN', '2': 7},
  ],
};

/// Descriptor for `TaskStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskStatusDescriptor = $convert.base64Decode(
    'CgpUYXNrU3RhdHVzEhsKF1RBU0tfU1RBVFVTX1VOU1BFQ0lGSUVEEAASFwoTVEFTS19TVEFUVV'
    'NfUlVOTklORxABEhYKElRBU0tfU1RBVFVTX0VYSVRFRBACEhYKElRBU0tfU1RBVFVTX0tJTExF'
    'RBADEhYKElRBU0tfU1RBVFVTX0ZBSUxFRBAEEhkKFVRBU0tfU1RBVFVTX1NDSEVEVUxFRBAFEh'
    'kKFVRBU0tfU1RBVFVTX0NBTkNFTExFRBAGEhcKE1RBU0tfU1RBVFVTX1VOS05PV04QBw==');

@$core.Deprecated('Use instructionSourceDescriptor instead')
const InstructionSource$json = {
  '1': 'InstructionSource',
  '2': [
    {'1': 'INSTRUCTION_SOURCE_UNSPECIFIED', '2': 0},
    {'1': 'INSTRUCTION_SOURCE_VERDOR', '2': 1},
    {'1': 'INSTRUCTION_SOURCE_CLAUDE', '2': 2},
    {'1': 'INSTRUCTION_SOURCE_AGENTS', '2': 3},
    {'1': 'INSTRUCTION_SOURCE_NONE', '2': 4},
  ],
};

/// Descriptor for `InstructionSource`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List instructionSourceDescriptor = $convert.base64Decode(
    'ChFJbnN0cnVjdGlvblNvdXJjZRIiCh5JTlNUUlVDVElPTl9TT1VSQ0VfVU5TUEVDSUZJRUQQAB'
    'IdChlJTlNUUlVDVElPTl9TT1VSQ0VfVkVSRE9SEAESHQoZSU5TVFJVQ1RJT05fU09VUkNFX0NM'
    'QVVERRACEh0KGUlOU1RSVUNUSU9OX1NPVVJDRV9BR0VOVFMQAxIbChdJTlNUUlVDVElPTl9TT1'
    'VSQ0VfTk9ORRAE');

@$core.Deprecated('Use harnessCapabilitiesDescriptor instead')
const HarnessCapabilities$json = {
  '1': 'HarnessCapabilities',
  '2': [
    {'1': 'supports_steer', '3': 1, '4': 1, '5': 8, '10': 'supportsSteer'},
    {
      '1': 'supports_follow_up',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'supportsFollowUp'
    },
    {
      '1': 'supports_approval_rewrite',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'supportsApprovalRewrite'
    },
    {
      '1': 'supports_checkpoint_undo',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'supportsCheckpointUndo'
    },
    {
      '1': 'uses_core_model_catalog',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'usesCoreModelCatalog'
    },
    {
      '1': 'supports_session_resume',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'supportsSessionResume'
    },
    {
      '1': 'supports_streaming',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'supportsStreaming'
    },
    {
      '1': 'supports_tool_approval',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'supportsToolApproval'
    },
    {
      '1': 'supports_skill_isolation',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'supportsSkillIsolation'
    },
    {
      '1': 'supports_mcp_override',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'supportsMcpOverride'
    },
    {
      '1': 'supports_session_fork',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'supportsSessionFork'
    },
    {
      '1': 'supports_queue_control',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'supportsQueueControl'
    },
    {
      '1': 'supports_structured_ui_prompt',
      '3': 13,
      '4': 1,
      '5': 8,
      '10': 'supportsStructuredUiPrompt'
    },
    {
      '1': 'supports_conversation_rollback',
      '3': 16,
      '4': 1,
      '5': 8,
      '10': 'supportsConversationRollback'
    },
    {'1': 'daemon_follow_up', '3': 17, '4': 1, '5': 8, '10': 'daemonFollowUp'},
    {
      '1': 'supports_cross_provider_continuation',
      '3': 18,
      '4': 1,
      '5': 8,
      '10': 'supportsCrossProviderContinuation'
    },
    {
      '1': 'supports_native_model_switch',
      '3': 19,
      '4': 1,
      '5': 8,
      '10': 'supportsNativeModelSwitch'
    },
    {
      '1': 'steer_capability',
      '3': 20,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SteerCapability',
      '10': 'steerCapability'
    },
    {
      '1': 'prompt_image_capability',
      '3': 22,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PromptImageCapability',
      '10': 'promptImageCapability'
    },
  ],
  '9': [
    {'1': 14, '2': 15},
    {'1': 15, '2': 16},
  ],
};

/// Descriptor for `HarnessCapabilities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessCapabilitiesDescriptor = $convert.base64Decode(
    'ChNIYXJuZXNzQ2FwYWJpbGl0aWVzEiUKDnN1cHBvcnRzX3N0ZWVyGAEgASgIUg1zdXBwb3J0c1'
    'N0ZWVyEiwKEnN1cHBvcnRzX2ZvbGxvd191cBgCIAEoCFIQc3VwcG9ydHNGb2xsb3dVcBI6Chlz'
    'dXBwb3J0c19hcHByb3ZhbF9yZXdyaXRlGAMgASgIUhdzdXBwb3J0c0FwcHJvdmFsUmV3cml0ZR'
    'I4ChhzdXBwb3J0c19jaGVja3BvaW50X3VuZG8YBCABKAhSFnN1cHBvcnRzQ2hlY2twb2ludFVu'
    'ZG8SNQoXdXNlc19jb3JlX21vZGVsX2NhdGFsb2cYBSABKAhSFHVzZXNDb3JlTW9kZWxDYXRhbG'
    '9nEjYKF3N1cHBvcnRzX3Nlc3Npb25fcmVzdW1lGAYgASgIUhVzdXBwb3J0c1Nlc3Npb25SZXN1'
    'bWUSLQoSc3VwcG9ydHNfc3RyZWFtaW5nGAcgASgIUhFzdXBwb3J0c1N0cmVhbWluZxI0ChZzdX'
    'Bwb3J0c190b29sX2FwcHJvdmFsGAggASgIUhRzdXBwb3J0c1Rvb2xBcHByb3ZhbBI4ChhzdXBw'
    'b3J0c19za2lsbF9pc29sYXRpb24YCSABKAhSFnN1cHBvcnRzU2tpbGxJc29sYXRpb24SMgoVc3'
    'VwcG9ydHNfbWNwX292ZXJyaWRlGAogASgIUhNzdXBwb3J0c01jcE92ZXJyaWRlEjIKFXN1cHBv'
    'cnRzX3Nlc3Npb25fZm9yaxgLIAEoCFITc3VwcG9ydHNTZXNzaW9uRm9yaxI0ChZzdXBwb3J0c1'
    '9xdWV1ZV9jb250cm9sGAwgASgIUhRzdXBwb3J0c1F1ZXVlQ29udHJvbBJBCh1zdXBwb3J0c19z'
    'dHJ1Y3R1cmVkX3VpX3Byb21wdBgNIAEoCFIac3VwcG9ydHNTdHJ1Y3R1cmVkVWlQcm9tcHQSRA'
    'oec3VwcG9ydHNfY29udmVyc2F0aW9uX3JvbGxiYWNrGBAgASgIUhxzdXBwb3J0c0NvbnZlcnNh'
    'dGlvblJvbGxiYWNrEigKEGRhZW1vbl9mb2xsb3dfdXAYESABKAhSDmRhZW1vbkZvbGxvd1VwEk'
    '8KJHN1cHBvcnRzX2Nyb3NzX3Byb3ZpZGVyX2NvbnRpbnVhdGlvbhgSIAEoCFIhc3VwcG9ydHND'
    'cm9zc1Byb3ZpZGVyQ29udGludWF0aW9uEj8KHHN1cHBvcnRzX25hdGl2ZV9tb2RlbF9zd2l0Y2'
    'gYEyABKAhSGXN1cHBvcnRzTmF0aXZlTW9kZWxTd2l0Y2gSSgoQc3RlZXJfY2FwYWJpbGl0eRgU'
    'IAEoDjIfLnZlcmRvci5jb3JlLnYxLlN0ZWVyQ2FwYWJpbGl0eVIPc3RlZXJDYXBhYmlsaXR5El'
    '0KF3Byb21wdF9pbWFnZV9jYXBhYmlsaXR5GBYgASgOMiUudmVyZG9yLmNvcmUudjEuUHJvbXB0'
    'SW1hZ2VDYXBhYmlsaXR5UhVwcm9tcHRJbWFnZUNhcGFiaWxpdHlKBAgOEA9KBAgPEBA=');

@$core.Deprecated('Use harnessAuthMethodDescriptor instead')
const HarnessAuthMethod$json = {
  '1': 'HarnessAuthMethod',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
  ],
};

/// Descriptor for `HarnessAuthMethod`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessAuthMethodDescriptor = $convert.base64Decode(
    'ChFIYXJuZXNzQXV0aE1ldGhvZBIOCgJpZBgBIAEoCVICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'IgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRpb24SEgoEdHlwZRgEIAEoCVIEdHlwZQ==');

@$core.Deprecated('Use harnessAccountSummaryDescriptor instead')
const HarnessAccountSummary$json = {
  '1': 'HarnessAccountSummary',
  '2': [
    {'1': 'account_id', '3': 1, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'provider_id', '3': 2, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'label', '3': 3, '4': 1, '5': 9, '10': 'label'},
    {
      '1': 'kind',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAccountKind',
      '10': 'kind'
    },
    {'1': 'auth_mode', '3': 5, '4': 1, '5': 9, '10': 'authMode'},
    {'1': 'enabled', '3': 6, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'is_default', '3': 7, '4': 1, '5': 8, '10': 'isDefault'},
    {
      '1': 'auth_state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAuthState',
      '10': 'authState'
    },
    {'1': 'masked_identity', '3': 9, '4': 1, '5': 9, '10': 'maskedIdentity'},
    {'1': 'plan_label', '3': 10, '4': 1, '5': 9, '10': 'planLabel'},
    {
      '1': 'auth_methods',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAuthMethod',
      '10': 'authMethods'
    },
    {'1': 'supports_logout', '3': 12, '4': 1, '5': 8, '10': 'supportsLogout'},
    {'1': 'env_keys', '3': 13, '4': 3, '5': 9, '10': 'envKeys'},
    {'1': 'auth_hint', '3': 14, '4': 1, '5': 9, '10': 'authHint'},
    {'1': 'created_unix_ms', '3': 15, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'last_used_unix_ms', '3': 16, '4': 1, '5': 3, '10': 'lastUsedUnixMs'},
  ],
};

/// Descriptor for `HarnessAccountSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessAccountSummaryDescriptor = $convert.base64Decode(
    'ChVIYXJuZXNzQWNjb3VudFN1bW1hcnkSHQoKYWNjb3VudF9pZBgBIAEoCVIJYWNjb3VudElkEh'
    '8KC3Byb3ZpZGVyX2lkGAIgASgJUgpwcm92aWRlcklkEhQKBWxhYmVsGAMgASgJUgVsYWJlbBI2'
    'CgRraW5kGAQgASgOMiIudmVyZG9yLmNvcmUudjEuSGFybmVzc0FjY291bnRLaW5kUgRraW5kEh'
    'sKCWF1dGhfbW9kZRgFIAEoCVIIYXV0aE1vZGUSGAoHZW5hYmxlZBgGIAEoCFIHZW5hYmxlZBId'
    'Cgppc19kZWZhdWx0GAcgASgIUglpc0RlZmF1bHQSPwoKYXV0aF9zdGF0ZRgIIAEoDjIgLnZlcm'
    'Rvci5jb3JlLnYxLkhhcm5lc3NBdXRoU3RhdGVSCWF1dGhTdGF0ZRInCg9tYXNrZWRfaWRlbnRp'
    'dHkYCSABKAlSDm1hc2tlZElkZW50aXR5Eh0KCnBsYW5fbGFiZWwYCiABKAlSCXBsYW5MYWJlbB'
    'JECgxhdXRoX21ldGhvZHMYCyADKAsyIS52ZXJkb3IuY29yZS52MS5IYXJuZXNzQXV0aE1ldGhv'
    'ZFILYXV0aE1ldGhvZHMSJwoPc3VwcG9ydHNfbG9nb3V0GAwgASgIUg5zdXBwb3J0c0xvZ291dB'
    'IZCghlbnZfa2V5cxgNIAMoCVIHZW52S2V5cxIbCglhdXRoX2hpbnQYDiABKAlSCGF1dGhIaW50'
    'EiYKD2NyZWF0ZWRfdW5peF9tcxgPIAEoA1INY3JlYXRlZFVuaXhNcxIpChFsYXN0X3VzZWRfdW'
    '5peF9tcxgQIAEoA1IObGFzdFVzZWRVbml4TXM=');

@$core.Deprecated('Use harnessInfoDescriptor instead')
const HarnessInfo$json = {
  '1': 'HarnessInfo',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'kind'
    },
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'display_name', '3': 3, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'available', '3': 4, '4': 1, '5': 8, '10': 'available'},
    {'1': 'version', '3': 5, '4': 1, '5': 9, '10': 'version'},
    {
      '1': 'unavailable_reason',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'unavailableReason'
    },
    {
      '1': 'capabilities',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCapabilities',
      '10': 'capabilities'
    },
    {'1': 'protocol', '3': 8, '4': 1, '5': 9, '10': 'protocol'},
    {
      '1': 'group',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessGroup',
      '10': 'group'
    },
    {
      '1': 'tier',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessCatalogTier',
      '10': 'tier'
    },
    {'1': 'icon_key', '3': 11, '4': 1, '5': 9, '10': 'iconKey'},
    {
      '1': 'install_state',
      '3': 12,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessInstallState',
      '10': 'installState'
    },
    {
      '1': 'auth_state',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAuthState',
      '10': 'authState'
    },
    {
      '1': 'auth_methods',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAuthMethod',
      '10': 'authMethods'
    },
    {'1': 'supports_logout', '3': 15, '4': 1, '5': 8, '10': 'supportsLogout'},
    {'1': 'is_custom', '3': 16, '4': 1, '5': 8, '10': 'isCustom'},
    {'1': 'install_hint', '3': 17, '4': 1, '5': 9, '10': 'installHint'},
    {'1': 'homepage_url', '3': 18, '4': 1, '5': 9, '10': 'homepageUrl'},
    {
      '1': 'supports_on_demand_launch',
      '3': 19,
      '4': 1,
      '5': 8,
      '10': 'supportsOnDemandLaunch'
    },
    {'1': 'on_demand_runner', '3': 20, '4': 1, '5': 9, '10': 'onDemandRunner'},
    {'1': 'resolved_binary', '3': 21, '4': 1, '5': 9, '10': 'resolvedBinary'},
    {'1': 'installed_source', '3': 22, '4': 1, '5': 9, '10': 'installedSource'},
    {
      '1': 'supports_managed_install',
      '3': 23,
      '4': 1,
      '5': 8,
      '10': 'supportsManagedInstall'
    },
    {'1': 'managed_version', '3': 24, '4': 1, '5': 9, '10': 'managedVersion'},
    {
      '1': 'latest_registry_version',
      '3': 25,
      '4': 1,
      '5': 9,
      '10': 'latestRegistryVersion'
    },
    {
      '1': 'has_system_binary',
      '3': 26,
      '4': 1,
      '5': 8,
      '10': 'hasSystemBinary'
    },
    {
      '1': 'multi_account_support',
      '3': 27,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessMultiAccountSupport',
      '10': 'multiAccountSupport'
    },
    {
      '1': 'default_account_id',
      '3': 28,
      '4': 1,
      '5': 9,
      '10': 'defaultAccountId'
    },
    {
      '1': 'accounts',
      '3': 29,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAccountSummary',
      '10': 'accounts'
    },
  ],
};

/// Descriptor for `HarnessInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessInfoDescriptor = $convert.base64Decode(
    'CgtIYXJuZXNzSW5mbxIvCgRraW5kGAEgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVzc0tpbm'
    'RSBGtpbmQSDgoCaWQYAiABKAlSAmlkEiEKDGRpc3BsYXlfbmFtZRgDIAEoCVILZGlzcGxheU5h'
    'bWUSHAoJYXZhaWxhYmxlGAQgASgIUglhdmFpbGFibGUSGAoHdmVyc2lvbhgFIAEoCVIHdmVyc2'
    'lvbhItChJ1bmF2YWlsYWJsZV9yZWFzb24YBiABKAlSEXVuYXZhaWxhYmxlUmVhc29uEkcKDGNh'
    'cGFiaWxpdGllcxgHIAEoCzIjLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NDYXBhYmlsaXRpZXNSDG'
    'NhcGFiaWxpdGllcxIaCghwcm90b2NvbBgIIAEoCVIIcHJvdG9jb2wSMgoFZ3JvdXAYCSABKA4y'
    'HC52ZXJkb3IuY29yZS52MS5IYXJuZXNzR3JvdXBSBWdyb3VwEjYKBHRpZXIYCiABKA4yIi52ZX'
    'Jkb3IuY29yZS52MS5IYXJuZXNzQ2F0YWxvZ1RpZXJSBHRpZXISGQoIaWNvbl9rZXkYCyABKAlS'
    'B2ljb25LZXkSSAoNaW5zdGFsbF9zdGF0ZRgMIAEoDjIjLnZlcmRvci5jb3JlLnYxLkhhcm5lc3'
    'NJbnN0YWxsU3RhdGVSDGluc3RhbGxTdGF0ZRI/CgphdXRoX3N0YXRlGA0gASgOMiAudmVyZG9y'
    'LmNvcmUudjEuSGFybmVzc0F1dGhTdGF0ZVIJYXV0aFN0YXRlEkQKDGF1dGhfbWV0aG9kcxgOIA'
    'MoCzIhLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NBdXRoTWV0aG9kUgthdXRoTWV0aG9kcxInCg9z'
    'dXBwb3J0c19sb2dvdXQYDyABKAhSDnN1cHBvcnRzTG9nb3V0EhsKCWlzX2N1c3RvbRgQIAEoCF'
    'IIaXNDdXN0b20SIQoMaW5zdGFsbF9oaW50GBEgASgJUgtpbnN0YWxsSGludBIhCgxob21lcGFn'
    'ZV91cmwYEiABKAlSC2hvbWVwYWdlVXJsEjkKGXN1cHBvcnRzX29uX2RlbWFuZF9sYXVuY2gYEy'
    'ABKAhSFnN1cHBvcnRzT25EZW1hbmRMYXVuY2gSKAoQb25fZGVtYW5kX3J1bm5lchgUIAEoCVIO'
    'b25EZW1hbmRSdW5uZXISJwoPcmVzb2x2ZWRfYmluYXJ5GBUgASgJUg5yZXNvbHZlZEJpbmFyeR'
    'IpChBpbnN0YWxsZWRfc291cmNlGBYgASgJUg9pbnN0YWxsZWRTb3VyY2USOAoYc3VwcG9ydHNf'
    'bWFuYWdlZF9pbnN0YWxsGBcgASgIUhZzdXBwb3J0c01hbmFnZWRJbnN0YWxsEicKD21hbmFnZW'
    'RfdmVyc2lvbhgYIAEoCVIObWFuYWdlZFZlcnNpb24SNgoXbGF0ZXN0X3JlZ2lzdHJ5X3ZlcnNp'
    'b24YGSABKAlSFWxhdGVzdFJlZ2lzdHJ5VmVyc2lvbhIqChFoYXNfc3lzdGVtX2JpbmFyeRgaIA'
    'EoCFIPaGFzU3lzdGVtQmluYXJ5El4KFW11bHRpX2FjY291bnRfc3VwcG9ydBgbIAEoDjIqLnZl'
    'cmRvci5jb3JlLnYxLkhhcm5lc3NNdWx0aUFjY291bnRTdXBwb3J0UhNtdWx0aUFjY291bnRTdX'
    'Bwb3J0EiwKEmRlZmF1bHRfYWNjb3VudF9pZBgcIAEoCVIQZGVmYXVsdEFjY291bnRJZBJBCghh'
    'Y2NvdW50cxgdIAMoCzIlLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NBY2NvdW50U3VtbWFyeVIIYW'
    'Njb3VudHM=');

@$core.Deprecated('Use sessionAsyncWaitSummaryDescriptor instead')
const SessionAsyncWaitSummary$json = {
  '1': 'SessionAsyncWaitSummary',
  '2': [
    {
      '1': 'active_subagent_count',
      '3': 1,
      '4': 1,
      '5': 13,
      '10': 'activeSubagentCount'
    },
    {
      '1': 'active_schedule_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'activeScheduleCount'
    },
    {
      '1': 'active_command_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'activeCommandCount'
    },
    {
      '1': 'primary_subagent_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'primarySubagentId'
    },
    {'1': 'primary_task_id', '3': 5, '4': 1, '5': 9, '10': 'primaryTaskId'},
    {'1': 'primary_title', '3': 6, '4': 1, '5': 9, '10': 'primaryTitle'},
    {
      '1': 'waiting_since_unix_ms',
      '3': 7,
      '4': 1,
      '5': 3,
      '10': 'waitingSinceUnixMs'
    },
  ],
};

/// Descriptor for `SessionAsyncWaitSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionAsyncWaitSummaryDescriptor = $convert.base64Decode(
    'ChdTZXNzaW9uQXN5bmNXYWl0U3VtbWFyeRIyChVhY3RpdmVfc3ViYWdlbnRfY291bnQYASABKA'
    '1SE2FjdGl2ZVN1YmFnZW50Q291bnQSMgoVYWN0aXZlX3NjaGVkdWxlX2NvdW50GAIgASgNUhNh'
    'Y3RpdmVTY2hlZHVsZUNvdW50EjAKFGFjdGl2ZV9jb21tYW5kX2NvdW50GAMgASgNUhJhY3Rpdm'
    'VDb21tYW5kQ291bnQSLgoTcHJpbWFyeV9zdWJhZ2VudF9pZBgEIAEoCVIRcHJpbWFyeVN1YmFn'
    'ZW50SWQSJgoPcHJpbWFyeV90YXNrX2lkGAUgASgJUg1wcmltYXJ5VGFza0lkEiMKDXByaW1hcn'
    'lfdGl0bGUYBiABKAlSDHByaW1hcnlUaXRsZRIxChV3YWl0aW5nX3NpbmNlX3VuaXhfbXMYByAB'
    'KANSEndhaXRpbmdTaW5jZVVuaXhNcw==');

@$core.Deprecated('Use instructionSnapshotMetaDescriptor instead')
const InstructionSnapshotMeta$json = {
  '1': 'InstructionSnapshotMeta',
  '2': [
    {
      '1': 'source',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.InstructionSource',
      '10': 'source'
    },
    {'1': 'path', '3': 2, '4': 1, '5': 9, '10': 'path'},
    {'1': 'sha256', '3': 3, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'byte_size', '3': 4, '4': 1, '5': 4, '10': 'byteSize'},
  ],
};

/// Descriptor for `InstructionSnapshotMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List instructionSnapshotMetaDescriptor = $convert.base64Decode(
    'ChdJbnN0cnVjdGlvblNuYXBzaG90TWV0YRI5CgZzb3VyY2UYASABKA4yIS52ZXJkb3IuY29yZS'
    '52MS5JbnN0cnVjdGlvblNvdXJjZVIGc291cmNlEhIKBHBhdGgYAiABKAlSBHBhdGgSFgoGc2hh'
    'MjU2GAMgASgJUgZzaGEyNTYSGwoJYnl0ZV9zaXplGAQgASgEUghieXRlU2l6ZQ==');

@$core.Deprecated('Use usageMetricsDescriptor instead')
const UsageMetrics$json = {
  '1': 'UsageMetrics',
  '2': [
    {'1': 'input_tokens', '3': 1, '4': 1, '5': 4, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 2, '4': 1, '5': 4, '10': 'outputTokens'},
    {'1': 'cache_read_tokens', '3': 3, '4': 1, '5': 4, '10': 'cacheReadTokens'},
    {
      '1': 'cache_write_tokens',
      '3': 4,
      '4': 1,
      '5': 4,
      '10': 'cacheWriteTokens'
    },
    {'1': 'cost_usd', '3': 5, '4': 1, '5': 1, '10': 'costUsd'},
    {'1': 'thought_tokens', '3': 6, '4': 1, '5': 4, '10': 'thoughtTokens'},
  ],
};

/// Descriptor for `UsageMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usageMetricsDescriptor = $convert.base64Decode(
    'CgxVc2FnZU1ldHJpY3MSIQoMaW5wdXRfdG9rZW5zGAEgASgEUgtpbnB1dFRva2VucxIjCg1vdX'
    'RwdXRfdG9rZW5zGAIgASgEUgxvdXRwdXRUb2tlbnMSKgoRY2FjaGVfcmVhZF90b2tlbnMYAyAB'
    'KARSD2NhY2hlUmVhZFRva2VucxIsChJjYWNoZV93cml0ZV90b2tlbnMYBCABKARSEGNhY2hlV3'
    'JpdGVUb2tlbnMSGQoIY29zdF91c2QYBSABKAFSB2Nvc3RVc2QSJQoOdGhvdWdodF90b2tlbnMY'
    'BiABKARSDXRob3VnaHRUb2tlbnM=');

@$core.Deprecated('Use sessionConfigChoiceDescriptor instead')
const SessionConfigChoice$json = {
  '1': 'SessionConfigChoice',
  '2': [
    {'1': 'value', '3': 1, '4': 1, '5': 9, '10': 'value'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'group', '3': 4, '4': 1, '5': 9, '10': 'group'},
    {
      '1': 'effort_choices',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigChoice',
      '10': 'effortChoices'
    },
    {'1': 'default_effort', '3': 6, '4': 1, '5': 9, '10': 'defaultEffort'},
    {'1': 'effort_probed', '3': 7, '4': 1, '5': 8, '10': 'effortProbed'},
  ],
};

/// Descriptor for `SessionConfigChoice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionConfigChoiceDescriptor = $convert.base64Decode(
    'ChNTZXNzaW9uQ29uZmlnQ2hvaWNlEhQKBXZhbHVlGAEgASgJUgV2YWx1ZRIUCgVsYWJlbBgCIA'
    'EoCVIFbGFiZWwSIAoLZGVzY3JpcHRpb24YAyABKAlSC2Rlc2NyaXB0aW9uEhQKBWdyb3VwGAQg'
    'ASgJUgVncm91cBJKCg5lZmZvcnRfY2hvaWNlcxgFIAMoCzIjLnZlcmRvci5jb3JlLnYxLlNlc3'
    'Npb25Db25maWdDaG9pY2VSDWVmZm9ydENob2ljZXMSJQoOZGVmYXVsdF9lZmZvcnQYBiABKAlS'
    'DWRlZmF1bHRFZmZvcnQSIwoNZWZmb3J0X3Byb2JlZBgHIAEoCFIMZWZmb3J0UHJvYmVk');

@$core.Deprecated('Use sessionConfigOptionDescriptor instead')
const SessionConfigOption$json = {
  '1': 'SessionConfigOption',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'category', '3': 4, '4': 1, '5': 9, '10': 'category'},
    {'1': 'kind', '3': 5, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'current_value', '3': 6, '4': 1, '5': 9, '10': 'currentValue'},
    {
      '1': 'choices',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigChoice',
      '10': 'choices'
    },
    {'1': 'current_bool', '3': 8, '4': 1, '5': 8, '10': 'currentBool'},
  ],
};

/// Descriptor for `SessionConfigOption`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionConfigOptionDescriptor = $convert.base64Decode(
    'ChNTZXNzaW9uQ29uZmlnT3B0aW9uEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW'
    '1lEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhIaCghjYXRlZ29yeRgEIAEoCVII'
    'Y2F0ZWdvcnkSEgoEa2luZBgFIAEoCVIEa2luZBIjCg1jdXJyZW50X3ZhbHVlGAYgASgJUgxjdX'
    'JyZW50VmFsdWUSPQoHY2hvaWNlcxgHIAMoCzIjLnZlcmRvci5jb3JlLnYxLlNlc3Npb25Db25m'
    'aWdDaG9pY2VSB2Nob2ljZXMSIQoMY3VycmVudF9ib29sGAggASgIUgtjdXJyZW50Qm9vbA==');

@$core.Deprecated('Use slashCommandInfoDescriptor instead')
const SlashCommandInfo$json = {
  '1': 'SlashCommandInfo',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'usage', '3': 3, '4': 1, '5': 9, '10': 'usage'},
    {'1': 'available', '3': 4, '4': 1, '5': 8, '10': 'available'},
    {
      '1': 'unavailable_reason',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'unavailableReason'
    },
    {'1': 'source', '3': 6, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `SlashCommandInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List slashCommandInfoDescriptor = $convert.base64Decode(
    'ChBTbGFzaENvbW1hbmRJbmZvEhIKBG5hbWUYASABKAlSBG5hbWUSIAoLZGVzY3JpcHRpb24YAi'
    'ABKAlSC2Rlc2NyaXB0aW9uEhQKBXVzYWdlGAMgASgJUgV1c2FnZRIcCglhdmFpbGFibGUYBCAB'
    'KAhSCWF2YWlsYWJsZRItChJ1bmF2YWlsYWJsZV9yZWFzb24YBSABKAlSEXVuYXZhaWxhYmxlUm'
    'Vhc29uEhYKBnNvdXJjZRgGIAEoCVIGc291cmNl');

@$core.Deprecated('Use streamRecoveryInfoDescriptor instead')
const StreamRecoveryInfo$json = {
  '1': 'StreamRecoveryInfo',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {
      '1': 'earliest_available_seq',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'earliestAvailableSeq'
    },
    {'1': 'latest_seq', '3': 3, '4': 1, '5': 4, '10': 'latestSeq'},
    {'1': 'replay_complete', '3': 4, '4': 1, '5': 8, '10': 'replayComplete'},
    {
      '1': 'snapshot_required',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'snapshotRequired'
    },
  ],
};

/// Descriptor for `StreamRecoveryInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamRecoveryInfoDescriptor = $convert.base64Decode(
    'ChJTdHJlYW1SZWNvdmVyeUluZm8SIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaB'
    'I0ChZlYXJsaWVzdF9hdmFpbGFibGVfc2VxGAIgASgEUhRlYXJsaWVzdEF2YWlsYWJsZVNlcRId'
    'CgpsYXRlc3Rfc2VxGAMgASgEUglsYXRlc3RTZXESJwoPcmVwbGF5X2NvbXBsZXRlGAQgASgIUg'
    '5yZXBsYXlDb21wbGV0ZRIrChFzbmFwc2hvdF9yZXF1aXJlZBgFIAEoCFIQc25hcHNob3RSZXF1'
    'aXJlZA==');

@$core.Deprecated('Use marketplaceLiveMetricsDescriptor instead')
const MarketplaceLiveMetrics$json = {
  '1': 'MarketplaceLiveMetrics',
  '2': [
    {'1': 'active_plugins', '3': 1, '4': 1, '5': 13, '10': 'activePlugins'},
    {'1': 'active_mcps', '3': 2, '4': 1, '5': 13, '10': 'activeMcps'},
    {'1': 'active_skills', '3': 3, '4': 1, '5': 13, '10': 'activeSkills'},
    {'1': 'active_markets', '3': 4, '4': 1, '5': 13, '10': 'activeMarkets'},
    {
      '1': 'pending_approvals',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'pendingApprovals'
    },
    {
      '1': 'suppressed_duplicates',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'suppressedDuplicates'
    },
    {
      '1': 'last_scanned_unix_ms',
      '3': 7,
      '4': 1,
      '5': 3,
      '10': 'lastScannedUnixMs'
    },
  ],
};

/// Descriptor for `MarketplaceLiveMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketplaceLiveMetricsDescriptor = $convert.base64Decode(
    'ChZNYXJrZXRwbGFjZUxpdmVNZXRyaWNzEiUKDmFjdGl2ZV9wbHVnaW5zGAEgASgNUg1hY3Rpdm'
    'VQbHVnaW5zEh8KC2FjdGl2ZV9tY3BzGAIgASgNUgphY3RpdmVNY3BzEiMKDWFjdGl2ZV9za2ls'
    'bHMYAyABKA1SDGFjdGl2ZVNraWxscxIlCg5hY3RpdmVfbWFya2V0cxgEIAEoDVINYWN0aXZlTW'
    'Fya2V0cxIrChFwZW5kaW5nX2FwcHJvdmFscxgFIAEoDVIQcGVuZGluZ0FwcHJvdmFscxIzChVz'
    'dXBwcmVzc2VkX2R1cGxpY2F0ZXMYBiABKA1SFHN1cHByZXNzZWREdXBsaWNhdGVzEi8KFGxhc3'
    'Rfc2Nhbm5lZF91bml4X21zGAcgASgDUhFsYXN0U2Nhbm5lZFVuaXhNcw==');

@$core.Deprecated('Use sessionEditDiffSummaryDescriptor instead')
const SessionEditDiffSummary$json = {
  '1': 'SessionEditDiffSummary',
  '2': [
    {'1': 'additions', '3': 1, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 2, '4': 1, '5': 13, '10': 'deletions'},
    {'1': 'files_changed', '3': 3, '4': 1, '5': 13, '10': 'filesChanged'},
    {'1': 'updated_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `SessionEditDiffSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionEditDiffSummaryDescriptor = $convert.base64Decode(
    'ChZTZXNzaW9uRWRpdERpZmZTdW1tYXJ5EhwKCWFkZGl0aW9ucxgBIAEoDVIJYWRkaXRpb25zEh'
    'wKCWRlbGV0aW9ucxgCIAEoDVIJZGVsZXRpb25zEiMKDWZpbGVzX2NoYW5nZWQYAyABKA1SDGZp'
    'bGVzQ2hhbmdlZBImCg91cGRhdGVkX3VuaXhfbXMYBCABKANSDXVwZGF0ZWRVbml4TXM=');
