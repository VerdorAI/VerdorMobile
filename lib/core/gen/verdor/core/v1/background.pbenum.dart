// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/background.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class TaskCategory extends $pb.ProtobufEnum {
  static const TaskCategory TASK_CATEGORY_UNSPECIFIED =
      TaskCategory._(0, _omitEnumNames ? '' : 'TASK_CATEGORY_UNSPECIFIED');
  static const TaskCategory TASK_CATEGORY_USER_PTY =
      TaskCategory._(1, _omitEnumNames ? '' : 'TASK_CATEGORY_USER_PTY');
  static const TaskCategory TASK_CATEGORY_AGENT_PTY =
      TaskCategory._(2, _omitEnumNames ? '' : 'TASK_CATEGORY_AGENT_PTY');
  static const TaskCategory TASK_CATEGORY_ACP_HOSTED_TERMINAL = TaskCategory._(
      3, _omitEnumNames ? '' : 'TASK_CATEGORY_ACP_HOSTED_TERMINAL');
  static const TaskCategory TASK_CATEGORY_EXTERNAL_ASYNC_COMMAND =
      TaskCategory._(
          4, _omitEnumNames ? '' : 'TASK_CATEGORY_EXTERNAL_ASYNC_COMMAND');
  static const TaskCategory TASK_CATEGORY_SCHEDULE_OR_TIMER = TaskCategory._(
      5, _omitEnumNames ? '' : 'TASK_CATEGORY_SCHEDULE_OR_TIMER');
  static const TaskCategory TASK_CATEGORY_USER_QUICK_SHELL =
      TaskCategory._(6, _omitEnumNames ? '' : 'TASK_CATEGORY_USER_QUICK_SHELL');

  static const $core.List<TaskCategory> values = <TaskCategory>[
    TASK_CATEGORY_UNSPECIFIED,
    TASK_CATEGORY_USER_PTY,
    TASK_CATEGORY_AGENT_PTY,
    TASK_CATEGORY_ACP_HOSTED_TERMINAL,
    TASK_CATEGORY_EXTERNAL_ASYNC_COMMAND,
    TASK_CATEGORY_SCHEDULE_OR_TIMER,
    TASK_CATEGORY_USER_QUICK_SHELL,
  ];

  static final $core.List<TaskCategory?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static TaskCategory? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskCategory._(super.value, super.name);
}

class QuickShellSource extends $pb.ProtobufEnum {
  static const QuickShellSource QUICK_SHELL_SOURCE_UNSPECIFIED =
      QuickShellSource._(
          0, _omitEnumNames ? '' : 'QUICK_SHELL_SOURCE_UNSPECIFIED');
  static const QuickShellSource QUICK_SHELL_SOURCE_CODE_BLOCK =
      QuickShellSource._(
          1, _omitEnumNames ? '' : 'QUICK_SHELL_SOURCE_CODE_BLOCK');
  static const QuickShellSource QUICK_SHELL_SOURCE_BANG_COMPOSER =
      QuickShellSource._(
          2, _omitEnumNames ? '' : 'QUICK_SHELL_SOURCE_BANG_COMPOSER');
  static const QuickShellSource QUICK_SHELL_SOURCE_CLI =
      QuickShellSource._(3, _omitEnumNames ? '' : 'QUICK_SHELL_SOURCE_CLI');
  static const QuickShellSource QUICK_SHELL_SOURCE_MOBILE =
      QuickShellSource._(4, _omitEnumNames ? '' : 'QUICK_SHELL_SOURCE_MOBILE');

  static const $core.List<QuickShellSource> values = <QuickShellSource>[
    QUICK_SHELL_SOURCE_UNSPECIFIED,
    QUICK_SHELL_SOURCE_CODE_BLOCK,
    QUICK_SHELL_SOURCE_BANG_COMPOSER,
    QUICK_SHELL_SOURCE_CLI,
    QUICK_SHELL_SOURCE_MOBILE,
  ];

  static final $core.List<QuickShellSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static QuickShellSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QuickShellSource._(super.value, super.name);
}

class TaskLogFormat extends $pb.ProtobufEnum {
  static const TaskLogFormat TASK_LOG_FORMAT_UNSPECIFIED =
      TaskLogFormat._(0, _omitEnumNames ? '' : 'TASK_LOG_FORMAT_UNSPECIFIED');
  static const TaskLogFormat TASK_LOG_FORMAT_ANSI_STREAM =
      TaskLogFormat._(1, _omitEnumNames ? '' : 'TASK_LOG_FORMAT_ANSI_STREAM');
  static const TaskLogFormat TASK_LOG_FORMAT_STRUCTURED_TIMELINE =
      TaskLogFormat._(
          2, _omitEnumNames ? '' : 'TASK_LOG_FORMAT_STRUCTURED_TIMELINE');

  static const $core.List<TaskLogFormat> values = <TaskLogFormat>[
    TASK_LOG_FORMAT_UNSPECIFIED,
    TASK_LOG_FORMAT_ANSI_STREAM,
    TASK_LOG_FORMAT_STRUCTURED_TIMELINE,
  ];

  static final $core.List<TaskLogFormat?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TaskLogFormat? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskLogFormat._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
