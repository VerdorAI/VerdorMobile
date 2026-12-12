// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/session.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class MessageRole extends $pb.ProtobufEnum {
  static const MessageRole MESSAGE_ROLE_UNSPECIFIED =
      MessageRole._(0, _omitEnumNames ? '' : 'MESSAGE_ROLE_UNSPECIFIED');
  static const MessageRole MESSAGE_ROLE_USER =
      MessageRole._(1, _omitEnumNames ? '' : 'MESSAGE_ROLE_USER');
  static const MessageRole MESSAGE_ROLE_ASSISTANT =
      MessageRole._(2, _omitEnumNames ? '' : 'MESSAGE_ROLE_ASSISTANT');
  static const MessageRole MESSAGE_ROLE_TOOL =
      MessageRole._(3, _omitEnumNames ? '' : 'MESSAGE_ROLE_TOOL');
  static const MessageRole MESSAGE_ROLE_SYSTEM =
      MessageRole._(4, _omitEnumNames ? '' : 'MESSAGE_ROLE_SYSTEM');

  static const $core.List<MessageRole> values = <MessageRole>[
    MESSAGE_ROLE_UNSPECIFIED,
    MESSAGE_ROLE_USER,
    MESSAGE_ROLE_ASSISTANT,
    MESSAGE_ROLE_TOOL,
    MESSAGE_ROLE_SYSTEM,
  ];

  static final $core.List<MessageRole?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static MessageRole? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MessageRole._(super.value, super.name);
}

class AttachmentKind extends $pb.ProtobufEnum {
  static const AttachmentKind ATTACHMENT_KIND_UNSPECIFIED =
      AttachmentKind._(0, _omitEnumNames ? '' : 'ATTACHMENT_KIND_UNSPECIFIED');
  static const AttachmentKind ATTACHMENT_KIND_IMAGE =
      AttachmentKind._(1, _omitEnumNames ? '' : 'ATTACHMENT_KIND_IMAGE');
  static const AttachmentKind ATTACHMENT_KIND_FILE_LINK =
      AttachmentKind._(2, _omitEnumNames ? '' : 'ATTACHMENT_KIND_FILE_LINK');
  static const AttachmentKind ATTACHMENT_KIND_INLINE_FILE =
      AttachmentKind._(3, _omitEnumNames ? '' : 'ATTACHMENT_KIND_INLINE_FILE');

  static const $core.List<AttachmentKind> values = <AttachmentKind>[
    ATTACHMENT_KIND_UNSPECIFIED,
    ATTACHMENT_KIND_IMAGE,
    ATTACHMENT_KIND_FILE_LINK,
    ATTACHMENT_KIND_INLINE_FILE,
  ];

  static final $core.List<AttachmentKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static AttachmentKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AttachmentKind._(super.value, super.name);
}

class BootstrapStepStatus extends $pb.ProtobufEnum {
  static const BootstrapStepStatus BOOTSTRAP_STEP_STATUS_UNSPECIFIED =
      BootstrapStepStatus._(
          0, _omitEnumNames ? '' : 'BOOTSTRAP_STEP_STATUS_UNSPECIFIED');
  static const BootstrapStepStatus BOOTSTRAP_STEP_STATUS_RUNNING =
      BootstrapStepStatus._(
          1, _omitEnumNames ? '' : 'BOOTSTRAP_STEP_STATUS_RUNNING');
  static const BootstrapStepStatus BOOTSTRAP_STEP_STATUS_COMPLETED =
      BootstrapStepStatus._(
          2, _omitEnumNames ? '' : 'BOOTSTRAP_STEP_STATUS_COMPLETED');
  static const BootstrapStepStatus BOOTSTRAP_STEP_STATUS_SKIPPED =
      BootstrapStepStatus._(
          3, _omitEnumNames ? '' : 'BOOTSTRAP_STEP_STATUS_SKIPPED');
  static const BootstrapStepStatus BOOTSTRAP_STEP_STATUS_FAILED =
      BootstrapStepStatus._(
          4, _omitEnumNames ? '' : 'BOOTSTRAP_STEP_STATUS_FAILED');

  static const $core.List<BootstrapStepStatus> values = <BootstrapStepStatus>[
    BOOTSTRAP_STEP_STATUS_UNSPECIFIED,
    BOOTSTRAP_STEP_STATUS_RUNNING,
    BOOTSTRAP_STEP_STATUS_COMPLETED,
    BOOTSTRAP_STEP_STATUS_SKIPPED,
    BOOTSTRAP_STEP_STATUS_FAILED,
  ];

  static final $core.List<BootstrapStepStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static BootstrapStepStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BootstrapStepStatus._(super.value, super.name);
}

class TagOrigin extends $pb.ProtobufEnum {
  static const TagOrigin TAG_ORIGIN_UNSPECIFIED =
      TagOrigin._(0, _omitEnumNames ? '' : 'TAG_ORIGIN_UNSPECIFIED');
  static const TagOrigin TAG_ORIGIN_USER =
      TagOrigin._(1, _omitEnumNames ? '' : 'TAG_ORIGIN_USER');
  static const TagOrigin TAG_ORIGIN_AI =
      TagOrigin._(2, _omitEnumNames ? '' : 'TAG_ORIGIN_AI');

  static const $core.List<TagOrigin> values = <TagOrigin>[
    TAG_ORIGIN_UNSPECIFIED,
    TAG_ORIGIN_USER,
    TAG_ORIGIN_AI,
  ];

  static final $core.List<TagOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TagOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TagOrigin._(super.value, super.name);
}

class RollbackMode extends $pb.ProtobufEnum {
  static const RollbackMode ROLLBACK_MODE_UNSPECIFIED =
      RollbackMode._(0, _omitEnumNames ? '' : 'ROLLBACK_MODE_UNSPECIFIED');
  static const RollbackMode ROLLBACK_MODE_CONVERSATION_ONLY = RollbackMode._(
      1, _omitEnumNames ? '' : 'ROLLBACK_MODE_CONVERSATION_ONLY');
  static const RollbackMode ROLLBACK_MODE_CONVERSATION_AND_FILES =
      RollbackMode._(
          2, _omitEnumNames ? '' : 'ROLLBACK_MODE_CONVERSATION_AND_FILES');
  static const RollbackMode ROLLBACK_MODE_FILES_ONLY =
      RollbackMode._(3, _omitEnumNames ? '' : 'ROLLBACK_MODE_FILES_ONLY');

  static const $core.List<RollbackMode> values = <RollbackMode>[
    ROLLBACK_MODE_UNSPECIFIED,
    ROLLBACK_MODE_CONVERSATION_ONLY,
    ROLLBACK_MODE_CONVERSATION_AND_FILES,
    ROLLBACK_MODE_FILES_ONLY,
  ];

  static final $core.List<RollbackMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static RollbackMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RollbackMode._(super.value, super.name);
}

class SessionArchiveFilter extends $pb.ProtobufEnum {
  static const SessionArchiveFilter SESSION_ARCHIVE_FILTER_UNSPECIFIED =
      SessionArchiveFilter._(
          0, _omitEnumNames ? '' : 'SESSION_ARCHIVE_FILTER_UNSPECIFIED');
  static const SessionArchiveFilter SESSION_ARCHIVE_FILTER_EXCLUDE =
      SessionArchiveFilter._(
          1, _omitEnumNames ? '' : 'SESSION_ARCHIVE_FILTER_EXCLUDE');
  static const SessionArchiveFilter SESSION_ARCHIVE_FILTER_INCLUDE =
      SessionArchiveFilter._(
          2, _omitEnumNames ? '' : 'SESSION_ARCHIVE_FILTER_INCLUDE');
  static const SessionArchiveFilter SESSION_ARCHIVE_FILTER_ONLY =
      SessionArchiveFilter._(
          3, _omitEnumNames ? '' : 'SESSION_ARCHIVE_FILTER_ONLY');

  static const $core.List<SessionArchiveFilter> values = <SessionArchiveFilter>[
    SESSION_ARCHIVE_FILTER_UNSPECIFIED,
    SESSION_ARCHIVE_FILTER_EXCLUDE,
    SESSION_ARCHIVE_FILTER_INCLUDE,
    SESSION_ARCHIVE_FILTER_ONLY,
  ];

  static final $core.List<SessionArchiveFilter?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SessionArchiveFilter? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionArchiveFilter._(super.value, super.name);
}

class ArchiveWorktreeState extends $pb.ProtobufEnum {
  static const ArchiveWorktreeState ARCHIVE_WORKTREE_STATE_UNSPECIFIED =
      ArchiveWorktreeState._(
          0, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_STATE_UNSPECIFIED');
  static const ArchiveWorktreeState ARCHIVE_WORKTREE_STATE_PRESENT =
      ArchiveWorktreeState._(
          1, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_STATE_PRESENT');
  static const ArchiveWorktreeState ARCHIVE_WORKTREE_STATE_RECLAIMED =
      ArchiveWorktreeState._(
          2, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_STATE_RECLAIMED');

  static const $core.List<ArchiveWorktreeState> values = <ArchiveWorktreeState>[
    ARCHIVE_WORKTREE_STATE_UNSPECIFIED,
    ARCHIVE_WORKTREE_STATE_PRESENT,
    ARCHIVE_WORKTREE_STATE_RECLAIMED,
  ];

  static final $core.List<ArchiveWorktreeState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ArchiveWorktreeState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArchiveWorktreeState._(super.value, super.name);
}

class ArchiveRecoveryMode extends $pb.ProtobufEnum {
  static const ArchiveRecoveryMode ARCHIVE_RECOVERY_MODE_UNSPECIFIED =
      ArchiveRecoveryMode._(
          0, _omitEnumNames ? '' : 'ARCHIVE_RECOVERY_MODE_UNSPECIFIED');
  static const ArchiveRecoveryMode ARCHIVE_RECOVERY_MODE_KEEP_EXISTING =
      ArchiveRecoveryMode._(
          1, _omitEnumNames ? '' : 'ARCHIVE_RECOVERY_MODE_KEEP_EXISTING');
  static const ArchiveRecoveryMode
      ARCHIVE_RECOVERY_MODE_RECREATE_ON_MAIN_WITH_SNAPSHOT =
      ArchiveRecoveryMode._(
          2,
          _omitEnumNames
              ? ''
              : 'ARCHIVE_RECOVERY_MODE_RECREATE_ON_MAIN_WITH_SNAPSHOT');
  static const ArchiveRecoveryMode
      ARCHIVE_RECOVERY_MODE_ATTACH_MAIN_BRANCH_DIRECTLY = ArchiveRecoveryMode._(
          3,
          _omitEnumNames
              ? ''
              : 'ARCHIVE_RECOVERY_MODE_ATTACH_MAIN_BRANCH_DIRECTLY');
  static const ArchiveRecoveryMode
      ARCHIVE_RECOVERY_MODE_RESTORE_EXACT_SNAPSHOT_WORKTREE =
      ArchiveRecoveryMode._(
          4,
          _omitEnumNames
              ? ''
              : 'ARCHIVE_RECOVERY_MODE_RESTORE_EXACT_SNAPSHOT_WORKTREE');

  static const $core.List<ArchiveRecoveryMode> values = <ArchiveRecoveryMode>[
    ARCHIVE_RECOVERY_MODE_UNSPECIFIED,
    ARCHIVE_RECOVERY_MODE_KEEP_EXISTING,
    ARCHIVE_RECOVERY_MODE_RECREATE_ON_MAIN_WITH_SNAPSHOT,
    ARCHIVE_RECOVERY_MODE_ATTACH_MAIN_BRANCH_DIRECTLY,
    ARCHIVE_RECOVERY_MODE_RESTORE_EXACT_SNAPSHOT_WORKTREE,
  ];

  static final $core.List<ArchiveRecoveryMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ArchiveRecoveryMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArchiveRecoveryMode._(super.value, super.name);
}

class ExternalPurgeStatus extends $pb.ProtobufEnum {
  static const ExternalPurgeStatus EXTERNAL_PURGE_STATUS_UNSPECIFIED =
      ExternalPurgeStatus._(
          0, _omitEnumNames ? '' : 'EXTERNAL_PURGE_STATUS_UNSPECIFIED');
  static const ExternalPurgeStatus EXTERNAL_PURGE_STATUS_NOT_APPLICABLE =
      ExternalPurgeStatus._(
          1, _omitEnumNames ? '' : 'EXTERNAL_PURGE_STATUS_NOT_APPLICABLE');
  static const ExternalPurgeStatus EXTERNAL_PURGE_STATUS_COMPLETED =
      ExternalPurgeStatus._(
          2, _omitEnumNames ? '' : 'EXTERNAL_PURGE_STATUS_COMPLETED');
  static const ExternalPurgeStatus EXTERNAL_PURGE_STATUS_QUEUED_RETRY =
      ExternalPurgeStatus._(
          3, _omitEnumNames ? '' : 'EXTERNAL_PURGE_STATUS_QUEUED_RETRY');
  static const ExternalPurgeStatus EXTERNAL_PURGE_STATUS_UNSUPPORTED_BY_AGENT =
      ExternalPurgeStatus._(4,
          _omitEnumNames ? '' : 'EXTERNAL_PURGE_STATUS_UNSUPPORTED_BY_AGENT');

  static const $core.List<ExternalPurgeStatus> values = <ExternalPurgeStatus>[
    EXTERNAL_PURGE_STATUS_UNSPECIFIED,
    EXTERNAL_PURGE_STATUS_NOT_APPLICABLE,
    EXTERNAL_PURGE_STATUS_COMPLETED,
    EXTERNAL_PURGE_STATUS_QUEUED_RETRY,
    EXTERNAL_PURGE_STATUS_UNSUPPORTED_BY_AGENT,
  ];

  static final $core.List<ExternalPurgeStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ExternalPurgeStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExternalPurgeStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
