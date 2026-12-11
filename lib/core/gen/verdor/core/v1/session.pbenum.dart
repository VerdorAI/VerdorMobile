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

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
