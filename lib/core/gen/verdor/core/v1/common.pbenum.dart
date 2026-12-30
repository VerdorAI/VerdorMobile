// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/common.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// HarnessKind identifies the underlying Agent execution engine hosted by VerdorDaemon.
class HarnessKind extends $pb.ProtobufEnum {
  static const HarnessKind HARNESS_KIND_UNSPECIFIED =
      HarnessKind._(0, _omitEnumNames ? '' : 'HARNESS_KIND_UNSPECIFIED');
  static const HarnessKind HARNESS_KIND_BAMBOO =
      HarnessKind._(1, _omitEnumNames ? '' : 'HARNESS_KIND_BAMBOO');
  static const HarnessKind HARNESS_KIND_ACP =
      HarnessKind._(2, _omitEnumNames ? '' : 'HARNESS_KIND_ACP');
  static const HarnessKind HARNESS_KIND_ANTIGRAVITY =
      HarnessKind._(3, _omitEnumNames ? '' : 'HARNESS_KIND_ANTIGRAVITY');
  static const HarnessKind HARNESS_KIND_PI =
      HarnessKind._(4, _omitEnumNames ? '' : 'HARNESS_KIND_PI');
  static const HarnessKind HARNESS_KIND_CLAUDE_CODE =
      HarnessKind._(5, _omitEnumNames ? '' : 'HARNESS_KIND_CLAUDE_CODE');
  static const HarnessKind HARNESS_KIND_CODEX =
      HarnessKind._(6, _omitEnumNames ? '' : 'HARNESS_KIND_CODEX');

  static const $core.List<HarnessKind> values = <HarnessKind>[
    HARNESS_KIND_UNSPECIFIED,
    HARNESS_KIND_BAMBOO,
    HARNESS_KIND_ACP,
    HARNESS_KIND_ANTIGRAVITY,
    HARNESS_KIND_PI,
    HARNESS_KIND_CLAUDE_CODE,
    HARNESS_KIND_CODEX,
  ];

  static final $core.List<HarnessKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static HarnessKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessKind._(super.value, super.name);
}

/// HarnessIsolationMode controls how an external harness isolates host global skills and MCP configs.
class HarnessIsolationMode extends $pb.ProtobufEnum {
  static const HarnessIsolationMode HARNESS_ISOLATION_MODE_UNSPECIFIED =
      HarnessIsolationMode._(
          0, _omitEnumNames ? '' : 'HARNESS_ISOLATION_MODE_UNSPECIFIED');
  static const HarnessIsolationMode HARNESS_ISOLATION_MODE_VERDOR_MANAGED =
      HarnessIsolationMode._(
          1, _omitEnumNames ? '' : 'HARNESS_ISOLATION_MODE_VERDOR_MANAGED');
  static const HarnessIsolationMode HARNESS_ISOLATION_MODE_PASSTHROUGH =
      HarnessIsolationMode._(
          2, _omitEnumNames ? '' : 'HARNESS_ISOLATION_MODE_PASSTHROUGH');

  static const $core.List<HarnessIsolationMode> values = <HarnessIsolationMode>[
    HARNESS_ISOLATION_MODE_UNSPECIFIED,
    HARNESS_ISOLATION_MODE_VERDOR_MANAGED,
    HARNESS_ISOLATION_MODE_PASSTHROUGH,
  ];

  static final $core.List<HarnessIsolationMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HarnessIsolationMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessIsolationMode._(super.value, super.name);
}

/// SteerCapability declares the honest mid-turn steer capability tier of a harness.
class SteerCapability extends $pb.ProtobufEnum {
  static const SteerCapability STEER_CAPABILITY_UNSPECIFIED = SteerCapability._(
      0, _omitEnumNames ? '' : 'STEER_CAPABILITY_UNSPECIFIED');
  static const SteerCapability STEER_CAPABILITY_FOLLOW_UP_ONLY =
      SteerCapability._(
          1, _omitEnumNames ? '' : 'STEER_CAPABILITY_FOLLOW_UP_ONLY');
  static const SteerCapability STEER_CAPABILITY_SEGMENT_RESUME =
      SteerCapability._(
          2, _omitEnumNames ? '' : 'STEER_CAPABILITY_SEGMENT_RESUME');
  static const SteerCapability STEER_CAPABILITY_COOPERATIVE_BOUNDARY =
      SteerCapability._(
          3, _omitEnumNames ? '' : 'STEER_CAPABILITY_COOPERATIVE_BOUNDARY');
  static const SteerCapability STEER_CAPABILITY_NATIVE_STEER =
      SteerCapability._(
          4, _omitEnumNames ? '' : 'STEER_CAPABILITY_NATIVE_STEER');

  static const $core.List<SteerCapability> values = <SteerCapability>[
    STEER_CAPABILITY_UNSPECIFIED,
    STEER_CAPABILITY_FOLLOW_UP_ONLY,
    STEER_CAPABILITY_SEGMENT_RESUME,
    STEER_CAPABILITY_COOPERATIVE_BOUNDARY,
    STEER_CAPABILITY_NATIVE_STEER,
  ];

  static final $core.List<SteerCapability?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SteerCapability? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SteerCapability._(super.value, super.name);
}

/// PromptImageCapability declares honest runtime support for inline image prompt blocks (BUG 0206).
class PromptImageCapability extends $pb.ProtobufEnum {
  static const PromptImageCapability PROMPT_IMAGE_CAPABILITY_UNSPECIFIED =
      PromptImageCapability._(
          0, _omitEnumNames ? '' : 'PROMPT_IMAGE_CAPABILITY_UNSPECIFIED');
  static const PromptImageCapability PROMPT_IMAGE_CAPABILITY_SUPPORTED =
      PromptImageCapability._(
          1, _omitEnumNames ? '' : 'PROMPT_IMAGE_CAPABILITY_SUPPORTED');
  static const PromptImageCapability PROMPT_IMAGE_CAPABILITY_UNSUPPORTED =
      PromptImageCapability._(
          2, _omitEnumNames ? '' : 'PROMPT_IMAGE_CAPABILITY_UNSUPPORTED');

  static const $core.List<PromptImageCapability> values =
      <PromptImageCapability>[
    PROMPT_IMAGE_CAPABILITY_UNSPECIFIED,
    PROMPT_IMAGE_CAPABILITY_SUPPORTED,
    PROMPT_IMAGE_CAPABILITY_UNSUPPORTED,
  ];

  static final $core.List<PromptImageCapability?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PromptImageCapability? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PromptImageCapability._(super.value, super.name);
}

/// HarnessGroup categorizes providers for settings and CLI presentation (not used for protocol routing).
class HarnessGroup extends $pb.ProtobufEnum {
  static const HarnessGroup HARNESS_GROUP_UNSPECIFIED =
      HarnessGroup._(0, _omitEnumNames ? '' : 'HARNESS_GROUP_UNSPECIFIED');
  static const HarnessGroup HARNESS_GROUP_NATIVE =
      HarnessGroup._(1, _omitEnumNames ? '' : 'HARNESS_GROUP_NATIVE');
  static const HarnessGroup HARNESS_GROUP_INTERNATIONAL =
      HarnessGroup._(2, _omitEnumNames ? '' : 'HARNESS_GROUP_INTERNATIONAL');
  static const HarnessGroup HARNESS_GROUP_DOMESTIC =
      HarnessGroup._(3, _omitEnumNames ? '' : 'HARNESS_GROUP_DOMESTIC');
  static const HarnessGroup HARNESS_GROUP_OPEN_SOURCE =
      HarnessGroup._(4, _omitEnumNames ? '' : 'HARNESS_GROUP_OPEN_SOURCE');
  static const HarnessGroup HARNESS_GROUP_CUSTOM =
      HarnessGroup._(5, _omitEnumNames ? '' : 'HARNESS_GROUP_CUSTOM');

  static const $core.List<HarnessGroup> values = <HarnessGroup>[
    HARNESS_GROUP_UNSPECIFIED,
    HARNESS_GROUP_NATIVE,
    HARNESS_GROUP_INTERNATIONAL,
    HARNESS_GROUP_DOMESTIC,
    HARNESS_GROUP_OPEN_SOURCE,
    HARNESS_GROUP_CUSTOM,
  ];

  static final $core.List<HarnessGroup?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static HarnessGroup? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessGroup._(super.value, super.name);
}

/// HarnessCatalogTier separates top-level featured entries from expandable curated entries.
class HarnessCatalogTier extends $pb.ProtobufEnum {
  static const HarnessCatalogTier HARNESS_CATALOG_TIER_UNSPECIFIED =
      HarnessCatalogTier._(
          0, _omitEnumNames ? '' : 'HARNESS_CATALOG_TIER_UNSPECIFIED');
  static const HarnessCatalogTier HARNESS_CATALOG_TIER_FEATURED =
      HarnessCatalogTier._(
          1, _omitEnumNames ? '' : 'HARNESS_CATALOG_TIER_FEATURED');
  static const HarnessCatalogTier HARNESS_CATALOG_TIER_CURATED =
      HarnessCatalogTier._(
          2, _omitEnumNames ? '' : 'HARNESS_CATALOG_TIER_CURATED');

  static const $core.List<HarnessCatalogTier> values = <HarnessCatalogTier>[
    HARNESS_CATALOG_TIER_UNSPECIFIED,
    HARNESS_CATALOG_TIER_FEATURED,
    HARNESS_CATALOG_TIER_CURATED,
  ];

  static final $core.List<HarnessCatalogTier?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HarnessCatalogTier? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessCatalogTier._(super.value, super.name);
}

/// HarnessInstallState reports how a harness binary or runner was resolved locally.
class HarnessInstallState extends $pb.ProtobufEnum {
  static const HarnessInstallState HARNESS_INSTALL_STATE_UNSPECIFIED =
      HarnessInstallState._(
          0, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_UNSPECIFIED');
  static const HarnessInstallState HARNESS_INSTALL_STATE_SYSTEM_INSTALLED =
      HarnessInstallState._(
          1, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_SYSTEM_INSTALLED');
  static const HarnessInstallState HARNESS_INSTALL_STATE_MANAGED_INSTALLED =
      HarnessInstallState._(
          2, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_MANAGED_INSTALLED');
  static const HarnessInstallState HARNESS_INSTALL_STATE_ON_DEMAND_ENABLED =
      HarnessInstallState._(
          3, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_ON_DEMAND_ENABLED');
  static const HarnessInstallState HARNESS_INSTALL_STATE_NOT_INSTALLED =
      HarnessInstallState._(
          4, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_NOT_INSTALLED');
  static const HarnessInstallState HARNESS_INSTALL_STATE_DISABLED =
      HarnessInstallState._(
          5, _omitEnumNames ? '' : 'HARNESS_INSTALL_STATE_DISABLED');

  static const $core.List<HarnessInstallState> values = <HarnessInstallState>[
    HARNESS_INSTALL_STATE_UNSPECIFIED,
    HARNESS_INSTALL_STATE_SYSTEM_INSTALLED,
    HARNESS_INSTALL_STATE_MANAGED_INSTALLED,
    HARNESS_INSTALL_STATE_ON_DEMAND_ENABLED,
    HARNESS_INSTALL_STATE_NOT_INSTALLED,
    HARNESS_INSTALL_STATE_DISABLED,
  ];

  static final $core.List<HarnessInstallState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static HarnessInstallState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessInstallState._(super.value, super.name);
}

/// HarnessAuthState reports the observed authentication status of an external harness.
class HarnessAuthState extends $pb.ProtobufEnum {
  static const HarnessAuthState HARNESS_AUTH_STATE_UNSPECIFIED =
      HarnessAuthState._(
          0, _omitEnumNames ? '' : 'HARNESS_AUTH_STATE_UNSPECIFIED');
  static const HarnessAuthState HARNESS_AUTH_STATE_UNKNOWN =
      HarnessAuthState._(1, _omitEnumNames ? '' : 'HARNESS_AUTH_STATE_UNKNOWN');
  static const HarnessAuthState HARNESS_AUTH_STATE_AUTHENTICATED =
      HarnessAuthState._(
          2, _omitEnumNames ? '' : 'HARNESS_AUTH_STATE_AUTHENTICATED');
  static const HarnessAuthState HARNESS_AUTH_STATE_REQUIRED =
      HarnessAuthState._(
          3, _omitEnumNames ? '' : 'HARNESS_AUTH_STATE_REQUIRED');

  static const $core.List<HarnessAuthState> values = <HarnessAuthState>[
    HARNESS_AUTH_STATE_UNSPECIFIED,
    HARNESS_AUTH_STATE_UNKNOWN,
    HARNESS_AUTH_STATE_AUTHENTICATED,
    HARNESS_AUTH_STATE_REQUIRED,
  ];

  static final $core.List<HarnessAuthState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HarnessAuthState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessAuthState._(super.value, super.name);
}

/// HarnessAuthStage represents progress stages during streaming external harness authentication.
class HarnessAuthStage extends $pb.ProtobufEnum {
  static const HarnessAuthStage HARNESS_AUTH_STAGE_UNSPECIFIED =
      HarnessAuthStage._(
          0, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_UNSPECIFIED');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_STARTING =
      HarnessAuthStage._(
          1, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_STARTING');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_URL_REQUIRED =
      HarnessAuthStage._(
          2, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_URL_REQUIRED');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_TERMINAL_REQUIRED =
      HarnessAuthStage._(
          3, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_TERMINAL_REQUIRED');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_VERIFYING =
      HarnessAuthStage._(
          4, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_VERIFYING');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_COMPLETED =
      HarnessAuthStage._(
          5, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_COMPLETED');
  static const HarnessAuthStage HARNESS_AUTH_STAGE_FAILED =
      HarnessAuthStage._(6, _omitEnumNames ? '' : 'HARNESS_AUTH_STAGE_FAILED');

  static const $core.List<HarnessAuthStage> values = <HarnessAuthStage>[
    HARNESS_AUTH_STAGE_UNSPECIFIED,
    HARNESS_AUTH_STAGE_STARTING,
    HARNESS_AUTH_STAGE_URL_REQUIRED,
    HARNESS_AUTH_STAGE_TERMINAL_REQUIRED,
    HARNESS_AUTH_STAGE_VERIFYING,
    HARNESS_AUTH_STAGE_COMPLETED,
    HARNESS_AUTH_STAGE_FAILED,
  ];

  static final $core.List<HarnessAuthStage?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static HarnessAuthStage? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessAuthStage._(super.value, super.name);
}

/// HarnessInstallStage represents progress stages during streaming managed harness installation.
class HarnessInstallStage extends $pb.ProtobufEnum {
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_UNSPECIFIED =
      HarnessInstallStage._(
          0, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_UNSPECIFIED');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_RESOLVING =
      HarnessInstallStage._(
          1, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_RESOLVING');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_DOWNLOADING =
      HarnessInstallStage._(
          2, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_DOWNLOADING');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_VERIFYING =
      HarnessInstallStage._(
          3, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_VERIFYING');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_EXTRACTING =
      HarnessInstallStage._(
          4, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_EXTRACTING');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_INSTALLING_PACKAGES =
      HarnessInstallStage._(
          5, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_INSTALLING_PACKAGES');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_READY =
      HarnessInstallStage._(
          6, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_READY');
  static const HarnessInstallStage HARNESS_INSTALL_STAGE_FAILED =
      HarnessInstallStage._(
          7, _omitEnumNames ? '' : 'HARNESS_INSTALL_STAGE_FAILED');

  static const $core.List<HarnessInstallStage> values = <HarnessInstallStage>[
    HARNESS_INSTALL_STAGE_UNSPECIFIED,
    HARNESS_INSTALL_STAGE_RESOLVING,
    HARNESS_INSTALL_STAGE_DOWNLOADING,
    HARNESS_INSTALL_STAGE_VERIFYING,
    HARNESS_INSTALL_STAGE_EXTRACTING,
    HARNESS_INSTALL_STAGE_INSTALLING_PACKAGES,
    HARNESS_INSTALL_STAGE_READY,
    HARNESS_INSTALL_STAGE_FAILED,
  ];

  static final $core.List<HarnessInstallStage?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static HarnessInstallStage? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessInstallStage._(super.value, super.name);
}

/// HarnessMultiAccountSupport declares the verified multi-account isolation tier of a harness.
class HarnessMultiAccountSupport extends $pb.ProtobufEnum {
  static const HarnessMultiAccountSupport
      HARNESS_MULTI_ACCOUNT_SUPPORT_UNSPECIFIED = HarnessMultiAccountSupport._(
          0, _omitEnumNames ? '' : 'HARNESS_MULTI_ACCOUNT_SUPPORT_UNSPECIFIED');
  static const HarnessMultiAccountSupport
      HARNESS_MULTI_ACCOUNT_SUPPORT_UNSUPPORTED = HarnessMultiAccountSupport._(
          1, _omitEnumNames ? '' : 'HARNESS_MULTI_ACCOUNT_SUPPORT_UNSUPPORTED');
  static const HarnessMultiAccountSupport
      HARNESS_MULTI_ACCOUNT_SUPPORT_NATIVE_ISOLATED_DIR =
      HarnessMultiAccountSupport._(
          2,
          _omitEnumNames
              ? ''
              : 'HARNESS_MULTI_ACCOUNT_SUPPORT_NATIVE_ISOLATED_DIR');
  static const HarnessMultiAccountSupport
      HARNESS_MULTI_ACCOUNT_SUPPORT_ENV_OVERRIDE = HarnessMultiAccountSupport._(
          3,
          _omitEnumNames ? '' : 'HARNESS_MULTI_ACCOUNT_SUPPORT_ENV_OVERRIDE');

  static const $core.List<HarnessMultiAccountSupport> values =
      <HarnessMultiAccountSupport>[
    HARNESS_MULTI_ACCOUNT_SUPPORT_UNSPECIFIED,
    HARNESS_MULTI_ACCOUNT_SUPPORT_UNSUPPORTED,
    HARNESS_MULTI_ACCOUNT_SUPPORT_NATIVE_ISOLATED_DIR,
    HARNESS_MULTI_ACCOUNT_SUPPORT_ENV_OVERRIDE,
  ];

  static final $core.List<HarnessMultiAccountSupport?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HarnessMultiAccountSupport? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessMultiAccountSupport._(super.value, super.name);
}

/// HarnessAccountKind distinguishes the implicit host default account from isolated managed accounts.
class HarnessAccountKind extends $pb.ProtobufEnum {
  static const HarnessAccountKind HARNESS_ACCOUNT_KIND_UNSPECIFIED =
      HarnessAccountKind._(
          0, _omitEnumNames ? '' : 'HARNESS_ACCOUNT_KIND_UNSPECIFIED');
  static const HarnessAccountKind HARNESS_ACCOUNT_KIND_HOST_DEFAULT =
      HarnessAccountKind._(
          1, _omitEnumNames ? '' : 'HARNESS_ACCOUNT_KIND_HOST_DEFAULT');
  static const HarnessAccountKind HARNESS_ACCOUNT_KIND_MANAGED_ISOLATED =
      HarnessAccountKind._(
          2, _omitEnumNames ? '' : 'HARNESS_ACCOUNT_KIND_MANAGED_ISOLATED');
  static const HarnessAccountKind HARNESS_ACCOUNT_KIND_ENV_PROFILE =
      HarnessAccountKind._(
          3, _omitEnumNames ? '' : 'HARNESS_ACCOUNT_KIND_ENV_PROFILE');

  static const $core.List<HarnessAccountKind> values = <HarnessAccountKind>[
    HARNESS_ACCOUNT_KIND_UNSPECIFIED,
    HARNESS_ACCOUNT_KIND_HOST_DEFAULT,
    HARNESS_ACCOUNT_KIND_MANAGED_ISOLATED,
    HARNESS_ACCOUNT_KIND_ENV_PROFILE,
  ];

  static final $core.List<HarnessAccountKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HarnessAccountKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessAccountKind._(super.value, super.name);
}

/// WorktreeMode specifies Git worktree isolation strategy for a session.
class WorktreeMode extends $pb.ProtobufEnum {
  static const WorktreeMode WORKTREE_MODE_UNSPECIFIED =
      WorktreeMode._(0, _omitEnumNames ? '' : 'WORKTREE_MODE_UNSPECIFIED');
  static const WorktreeMode WORKTREE_MODE_NONE =
      WorktreeMode._(1, _omitEnumNames ? '' : 'WORKTREE_MODE_NONE');
  static const WorktreeMode WORKTREE_MODE_AUTO =
      WorktreeMode._(2, _omitEnumNames ? '' : 'WORKTREE_MODE_AUTO');
  static const WorktreeMode WORKTREE_MODE_EXISTING =
      WorktreeMode._(3, _omitEnumNames ? '' : 'WORKTREE_MODE_EXISTING');

  static const $core.List<WorktreeMode> values = <WorktreeMode>[
    WORKTREE_MODE_UNSPECIFIED,
    WORKTREE_MODE_NONE,
    WORKTREE_MODE_AUTO,
    WORKTREE_MODE_EXISTING,
  ];

  static final $core.List<WorktreeMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static WorktreeMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WorktreeMode._(super.value, super.name);
}

/// ApprovalDecisionKind represents a user decision on a pending tool approval.
class ApprovalDecisionKind extends $pb.ProtobufEnum {
  static const ApprovalDecisionKind APPROVAL_DECISION_KIND_UNSPECIFIED =
      ApprovalDecisionKind._(
          0, _omitEnumNames ? '' : 'APPROVAL_DECISION_KIND_UNSPECIFIED');
  static const ApprovalDecisionKind APPROVAL_DECISION_KIND_ALLOW =
      ApprovalDecisionKind._(
          1, _omitEnumNames ? '' : 'APPROVAL_DECISION_KIND_ALLOW');
  static const ApprovalDecisionKind APPROVAL_DECISION_KIND_ALLOW_ALWAYS =
      ApprovalDecisionKind._(
          2, _omitEnumNames ? '' : 'APPROVAL_DECISION_KIND_ALLOW_ALWAYS');
  static const ApprovalDecisionKind APPROVAL_DECISION_KIND_DENY =
      ApprovalDecisionKind._(
          3, _omitEnumNames ? '' : 'APPROVAL_DECISION_KIND_DENY');

  static const $core.List<ApprovalDecisionKind> values = <ApprovalDecisionKind>[
    APPROVAL_DECISION_KIND_UNSPECIFIED,
    APPROVAL_DECISION_KIND_ALLOW,
    APPROVAL_DECISION_KIND_ALLOW_ALWAYS,
    APPROVAL_DECISION_KIND_DENY,
  ];

  static final $core.List<ApprovalDecisionKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ApprovalDecisionKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ApprovalDecisionKind._(super.value, super.name);
}

/// CommandAckStatus represents the immediate admission outcome of SendSessionCommand.
class CommandAckStatus extends $pb.ProtobufEnum {
  static const CommandAckStatus COMMAND_ACK_STATUS_UNSPECIFIED =
      CommandAckStatus._(
          0, _omitEnumNames ? '' : 'COMMAND_ACK_STATUS_UNSPECIFIED');
  static const CommandAckStatus COMMAND_ACK_STATUS_ACCEPTED =
      CommandAckStatus._(
          1, _omitEnumNames ? '' : 'COMMAND_ACK_STATUS_ACCEPTED');
  static const CommandAckStatus COMMAND_ACK_STATUS_DUPLICATE =
      CommandAckStatus._(
          2, _omitEnumNames ? '' : 'COMMAND_ACK_STATUS_DUPLICATE');
  static const CommandAckStatus COMMAND_ACK_STATUS_ALREADY_RESOLVED =
      CommandAckStatus._(
          3, _omitEnumNames ? '' : 'COMMAND_ACK_STATUS_ALREADY_RESOLVED');
  static const CommandAckStatus COMMAND_ACK_STATUS_REJECTED =
      CommandAckStatus._(
          4, _omitEnumNames ? '' : 'COMMAND_ACK_STATUS_REJECTED');

  static const $core.List<CommandAckStatus> values = <CommandAckStatus>[
    COMMAND_ACK_STATUS_UNSPECIFIED,
    COMMAND_ACK_STATUS_ACCEPTED,
    COMMAND_ACK_STATUS_DUPLICATE,
    COMMAND_ACK_STATUS_ALREADY_RESOLVED,
    COMMAND_ACK_STATUS_REJECTED,
  ];

  static final $core.List<CommandAckStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static CommandAckStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommandAckStatus._(super.value, super.name);
}

/// TurnStatus represents the lifecycle state of an Agent turn.
class TurnStatus extends $pb.ProtobufEnum {
  static const TurnStatus TURN_STATUS_UNSPECIFIED =
      TurnStatus._(0, _omitEnumNames ? '' : 'TURN_STATUS_UNSPECIFIED');
  static const TurnStatus TURN_STATUS_RUNNING =
      TurnStatus._(1, _omitEnumNames ? '' : 'TURN_STATUS_RUNNING');
  static const TurnStatus TURN_STATUS_COMPLETED =
      TurnStatus._(2, _omitEnumNames ? '' : 'TURN_STATUS_COMPLETED');
  static const TurnStatus TURN_STATUS_ABORTED =
      TurnStatus._(3, _omitEnumNames ? '' : 'TURN_STATUS_ABORTED');
  static const TurnStatus TURN_STATUS_FAILED =
      TurnStatus._(4, _omitEnumNames ? '' : 'TURN_STATUS_FAILED');

  static const $core.List<TurnStatus> values = <TurnStatus>[
    TURN_STATUS_UNSPECIFIED,
    TURN_STATUS_RUNNING,
    TURN_STATUS_COMPLETED,
    TURN_STATUS_ABORTED,
    TURN_STATUS_FAILED,
  ];

  static final $core.List<TurnStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static TurnStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TurnStatus._(super.value, super.name);
}

/// SessionForegroundPhase separates foreground conversational activity from transport-level active turns (BUG 0195).
class SessionForegroundPhase extends $pb.ProtobufEnum {
  static const SessionForegroundPhase SESSION_FOREGROUND_PHASE_UNSPECIFIED =
      SessionForegroundPhase._(
          0, _omitEnumNames ? '' : 'SESSION_FOREGROUND_PHASE_UNSPECIFIED');
  static const SessionForegroundPhase SESSION_FOREGROUND_PHASE_IDLE =
      SessionForegroundPhase._(
          1, _omitEnumNames ? '' : 'SESSION_FOREGROUND_PHASE_IDLE');
  static const SessionForegroundPhase SESSION_FOREGROUND_PHASE_ACTIVE =
      SessionForegroundPhase._(
          2, _omitEnumNames ? '' : 'SESSION_FOREGROUND_PHASE_ACTIVE');
  static const SessionForegroundPhase
      SESSION_FOREGROUND_PHASE_WAITING_DECISION = SessionForegroundPhase._(
          3, _omitEnumNames ? '' : 'SESSION_FOREGROUND_PHASE_WAITING_DECISION');
  static const SessionForegroundPhase SESSION_FOREGROUND_PHASE_WAITING_ASYNC =
      SessionForegroundPhase._(
          4, _omitEnumNames ? '' : 'SESSION_FOREGROUND_PHASE_WAITING_ASYNC');

  static const $core.List<SessionForegroundPhase> values =
      <SessionForegroundPhase>[
    SESSION_FOREGROUND_PHASE_UNSPECIFIED,
    SESSION_FOREGROUND_PHASE_IDLE,
    SESSION_FOREGROUND_PHASE_ACTIVE,
    SESSION_FOREGROUND_PHASE_WAITING_DECISION,
    SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
  ];

  static final $core.List<SessionForegroundPhase?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SessionForegroundPhase? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionForegroundPhase._(super.value, super.name);
}

/// SessionControlMode governs who currently owns interactive input and orchestration control of a session.
class SessionControlMode extends $pb.ProtobufEnum {
  static const SessionControlMode SESSION_CONTROL_MODE_UNSPECIFIED =
      SessionControlMode._(
          0, _omitEnumNames ? '' : 'SESSION_CONTROL_MODE_UNSPECIFIED');
  static const SessionControlMode SESSION_CONTROL_MODE_USER_STANDARD =
      SessionControlMode._(
          1, _omitEnumNames ? '' : 'SESSION_CONTROL_MODE_USER_STANDARD');
  static const SessionControlMode SESSION_CONTROL_MODE_AI_MANAGED =
      SessionControlMode._(
          2, _omitEnumNames ? '' : 'SESSION_CONTROL_MODE_AI_MANAGED');
  static const SessionControlMode SESSION_CONTROL_MODE_USER_TAKEN_OVER =
      SessionControlMode._(
          3, _omitEnumNames ? '' : 'SESSION_CONTROL_MODE_USER_TAKEN_OVER');

  static const $core.List<SessionControlMode> values = <SessionControlMode>[
    SESSION_CONTROL_MODE_UNSPECIFIED,
    SESSION_CONTROL_MODE_USER_STANDARD,
    SESSION_CONTROL_MODE_AI_MANAGED,
    SESSION_CONTROL_MODE_USER_TAKEN_OVER,
  ];

  static final $core.List<SessionControlMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SessionControlMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionControlMode._(super.value, super.name);
}

/// TaskScope differentiates session-owned background tasks from workspace-owned user PTYs.
class TaskScope extends $pb.ProtobufEnum {
  static const TaskScope TASK_SCOPE_UNSPECIFIED =
      TaskScope._(0, _omitEnumNames ? '' : 'TASK_SCOPE_UNSPECIFIED');
  static const TaskScope TASK_SCOPE_SESSION =
      TaskScope._(1, _omitEnumNames ? '' : 'TASK_SCOPE_SESSION');
  static const TaskScope TASK_SCOPE_WORKSPACE =
      TaskScope._(2, _omitEnumNames ? '' : 'TASK_SCOPE_WORKSPACE');

  static const $core.List<TaskScope> values = <TaskScope>[
    TASK_SCOPE_UNSPECIFIED,
    TASK_SCOPE_SESSION,
    TASK_SCOPE_WORKSPACE,
  ];

  static final $core.List<TaskScope?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TaskScope? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskScope._(super.value, super.name);
}

/// TaskStatus represents the lifecycle state of a managed background task or PTY.
class TaskStatus extends $pb.ProtobufEnum {
  static const TaskStatus TASK_STATUS_UNSPECIFIED =
      TaskStatus._(0, _omitEnumNames ? '' : 'TASK_STATUS_UNSPECIFIED');
  static const TaskStatus TASK_STATUS_RUNNING =
      TaskStatus._(1, _omitEnumNames ? '' : 'TASK_STATUS_RUNNING');
  static const TaskStatus TASK_STATUS_EXITED =
      TaskStatus._(2, _omitEnumNames ? '' : 'TASK_STATUS_EXITED');
  static const TaskStatus TASK_STATUS_KILLED =
      TaskStatus._(3, _omitEnumNames ? '' : 'TASK_STATUS_KILLED');
  static const TaskStatus TASK_STATUS_FAILED =
      TaskStatus._(4, _omitEnumNames ? '' : 'TASK_STATUS_FAILED');
  static const TaskStatus TASK_STATUS_SCHEDULED =
      TaskStatus._(5, _omitEnumNames ? '' : 'TASK_STATUS_SCHEDULED');
  static const TaskStatus TASK_STATUS_CANCELLED =
      TaskStatus._(6, _omitEnumNames ? '' : 'TASK_STATUS_CANCELLED');
  static const TaskStatus TASK_STATUS_UNKNOWN =
      TaskStatus._(7, _omitEnumNames ? '' : 'TASK_STATUS_UNKNOWN');

  static const $core.List<TaskStatus> values = <TaskStatus>[
    TASK_STATUS_UNSPECIFIED,
    TASK_STATUS_RUNNING,
    TASK_STATUS_EXITED,
    TASK_STATUS_KILLED,
    TASK_STATUS_FAILED,
    TASK_STATUS_SCHEDULED,
    TASK_STATUS_CANCELLED,
    TASK_STATUS_UNKNOWN,
  ];

  static final $core.List<TaskStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static TaskStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskStatus._(super.value, super.name);
}

/// InstructionSource identifies which user-level global instruction file was selected.
class InstructionSource extends $pb.ProtobufEnum {
  static const InstructionSource INSTRUCTION_SOURCE_UNSPECIFIED =
      InstructionSource._(
          0, _omitEnumNames ? '' : 'INSTRUCTION_SOURCE_UNSPECIFIED');
  static const InstructionSource INSTRUCTION_SOURCE_VERDOR =
      InstructionSource._(1, _omitEnumNames ? '' : 'INSTRUCTION_SOURCE_VERDOR');
  static const InstructionSource INSTRUCTION_SOURCE_CLAUDE =
      InstructionSource._(2, _omitEnumNames ? '' : 'INSTRUCTION_SOURCE_CLAUDE');
  static const InstructionSource INSTRUCTION_SOURCE_AGENTS =
      InstructionSource._(3, _omitEnumNames ? '' : 'INSTRUCTION_SOURCE_AGENTS');
  static const InstructionSource INSTRUCTION_SOURCE_NONE =
      InstructionSource._(4, _omitEnumNames ? '' : 'INSTRUCTION_SOURCE_NONE');

  static const $core.List<InstructionSource> values = <InstructionSource>[
    INSTRUCTION_SOURCE_UNSPECIFIED,
    INSTRUCTION_SOURCE_VERDOR,
    INSTRUCTION_SOURCE_CLAUDE,
    INSTRUCTION_SOURCE_AGENTS,
    INSTRUCTION_SOURCE_NONE,
  ];

  static final $core.List<InstructionSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static InstructionSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InstructionSource._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
