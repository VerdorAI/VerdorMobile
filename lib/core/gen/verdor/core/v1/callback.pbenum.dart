// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/callback.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// CallbackTopic identifies logical callback channels that clients can selectively subscribe to.
class CallbackTopic extends $pb.ProtobufEnum {
  static const CallbackTopic CALLBACK_TOPIC_UNSPECIFIED =
      CallbackTopic._(0, _omitEnumNames ? '' : 'CALLBACK_TOPIC_UNSPECIFIED');
  static const CallbackTopic CALLBACK_TOPIC_TOOL_EDIT_PROGRESS =
      CallbackTopic._(
          1, _omitEnumNames ? '' : 'CALLBACK_TOPIC_TOOL_EDIT_PROGRESS');
  static const CallbackTopic CALLBACK_TOPIC_WORKSPACE_DIFF_CHANGED =
      CallbackTopic._(
          2, _omitEnumNames ? '' : 'CALLBACK_TOPIC_WORKSPACE_DIFF_CHANGED');
  static const CallbackTopic CALLBACK_TOPIC_PLUGIN_TOOL_PROGRESS =
      CallbackTopic._(
          3, _omitEnumNames ? '' : 'CALLBACK_TOPIC_PLUGIN_TOOL_PROGRESS');

  static const $core.List<CallbackTopic> values = <CallbackTopic>[
    CALLBACK_TOPIC_UNSPECIFIED,
    CALLBACK_TOPIC_TOOL_EDIT_PROGRESS,
    CALLBACK_TOPIC_WORKSPACE_DIFF_CHANGED,
    CALLBACK_TOPIC_PLUGIN_TOOL_PROGRESS,
  ];

  static final $core.List<CallbackTopic?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CallbackTopic? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallbackTopic._(super.value, super.name);
}

/// PluginToolStepStatus enumerates execution states for sub-steps reported during a plugin AI tool run.
class PluginToolStepStatus extends $pb.ProtobufEnum {
  static const PluginToolStepStatus PLUGIN_TOOL_STEP_STATUS_UNSPECIFIED =
      PluginToolStepStatus._(
          0, _omitEnumNames ? '' : 'PLUGIN_TOOL_STEP_STATUS_UNSPECIFIED');
  static const PluginToolStepStatus PLUGIN_TOOL_STEP_STATUS_PENDING =
      PluginToolStepStatus._(
          1, _omitEnumNames ? '' : 'PLUGIN_TOOL_STEP_STATUS_PENDING');
  static const PluginToolStepStatus PLUGIN_TOOL_STEP_STATUS_RUNNING =
      PluginToolStepStatus._(
          2, _omitEnumNames ? '' : 'PLUGIN_TOOL_STEP_STATUS_RUNNING');
  static const PluginToolStepStatus PLUGIN_TOOL_STEP_STATUS_DONE =
      PluginToolStepStatus._(
          3, _omitEnumNames ? '' : 'PLUGIN_TOOL_STEP_STATUS_DONE');
  static const PluginToolStepStatus PLUGIN_TOOL_STEP_STATUS_FAILED =
      PluginToolStepStatus._(
          4, _omitEnumNames ? '' : 'PLUGIN_TOOL_STEP_STATUS_FAILED');

  static const $core.List<PluginToolStepStatus> values = <PluginToolStepStatus>[
    PLUGIN_TOOL_STEP_STATUS_UNSPECIFIED,
    PLUGIN_TOOL_STEP_STATUS_PENDING,
    PLUGIN_TOOL_STEP_STATUS_RUNNING,
    PLUGIN_TOOL_STEP_STATUS_DONE,
    PLUGIN_TOOL_STEP_STATUS_FAILED,
  ];

  static final $core.List<PluginToolStepStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PluginToolStepStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginToolStepStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
