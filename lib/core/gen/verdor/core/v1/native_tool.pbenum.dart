// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/native_tool.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// ToolOrigin classifies the authoritative ownership boundary of a tool call.
class ToolOrigin extends $pb.ProtobufEnum {
  static const ToolOrigin TOOL_ORIGIN_UNSPECIFIED =
      ToolOrigin._(0, _omitEnumNames ? '' : 'TOOL_ORIGIN_UNSPECIFIED');

  /// Built-in tool owned by the underlying execution harness (e.g. read_file, bash, edit).
  static const ToolOrigin TOOL_ORIGIN_HARNESS_BUILTIN =
      ToolOrigin._(1, _omitEnumNames ? '' : 'TOOL_ORIGIN_HARNESS_BUILTIN');

  /// First-party Verdor native capability executed inside VerdorDaemon.
  static const ToolOrigin TOOL_ORIGIN_VERDOR_NATIVE =
      ToolOrigin._(2, _omitEnumNames ? '' : 'TOOL_ORIGIN_VERDOR_NATIVE');

  /// Authorized Verdor open plugin AI tool (plugin__<plugin_id>__<tool>).
  static const ToolOrigin TOOL_ORIGIN_VERDOR_PLUGIN =
      ToolOrigin._(3, _omitEnumNames ? '' : 'TOOL_ORIGIN_VERDOR_PLUGIN');

  /// Managed or harness-attached external third-party MCP server tool.
  static const ToolOrigin TOOL_ORIGIN_EXTERNAL_MCP =
      ToolOrigin._(4, _omitEnumNames ? '' : 'TOOL_ORIGIN_EXTERNAL_MCP');

  static const $core.List<ToolOrigin> values = <ToolOrigin>[
    TOOL_ORIGIN_UNSPECIFIED,
    TOOL_ORIGIN_HARNESS_BUILTIN,
    TOOL_ORIGIN_VERDOR_NATIVE,
    TOOL_ORIGIN_VERDOR_PLUGIN,
    TOOL_ORIGIN_EXTERNAL_MCP,
  ];

  static final $core.List<ToolOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ToolOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ToolOrigin._(super.value, super.name);
}

/// NativeToolDomain enumerates first-party Verdor built-in capability domains.
class NativeToolDomain extends $pb.ProtobufEnum {
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_UNSPECIFIED =
      NativeToolDomain._(
          0, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_UNSPECIFIED');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_BROWSER =
      NativeToolDomain._(1, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_BROWSER');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_ARTIFACT =
      NativeToolDomain._(
          2, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_ARTIFACT');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_COMMENT =
      NativeToolDomain._(3, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_COMMENT');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_COMPUTER =
      NativeToolDomain._(
          4, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_COMPUTER');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_SUBSESSION =
      NativeToolDomain._(
          5, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_SUBSESSION');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT =
      NativeToolDomain._(
          6, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_AUTOMATION =
      NativeToolDomain._(
          7, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_AUTOMATION');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_SKILL =
      NativeToolDomain._(8, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_SKILL');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_SESSION_META =
      NativeToolDomain._(
          9, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_SESSION_META');
  static const NativeToolDomain NATIVE_TOOL_DOMAIN_QUICK_SHELL =
      NativeToolDomain._(
          10, _omitEnumNames ? '' : 'NATIVE_TOOL_DOMAIN_QUICK_SHELL');

  static const $core.List<NativeToolDomain> values = <NativeToolDomain>[
    NATIVE_TOOL_DOMAIN_UNSPECIFIED,
    NATIVE_TOOL_DOMAIN_BROWSER,
    NATIVE_TOOL_DOMAIN_ARTIFACT,
    NATIVE_TOOL_DOMAIN_COMMENT,
    NATIVE_TOOL_DOMAIN_COMPUTER,
    NATIVE_TOOL_DOMAIN_SUBSESSION,
    NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT,
    NATIVE_TOOL_DOMAIN_AUTOMATION,
    NATIVE_TOOL_DOMAIN_SKILL,
    NATIVE_TOOL_DOMAIN_SESSION_META,
    NATIVE_TOOL_DOMAIN_QUICK_SHELL,
  ];

  static final $core.List<NativeToolDomain?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static NativeToolDomain? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NativeToolDomain._(super.value, super.name);
}

/// NativeToolPhase tracks authoritative execution lifecycle emitted by Daemon.
class NativeToolPhase extends $pb.ProtobufEnum {
  static const NativeToolPhase NATIVE_TOOL_PHASE_UNSPECIFIED =
      NativeToolPhase._(
          0, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_UNSPECIFIED');
  static const NativeToolPhase NATIVE_TOOL_PHASE_PREPARING =
      NativeToolPhase._(1, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_PREPARING');
  static const NativeToolPhase NATIVE_TOOL_PHASE_RUNNING =
      NativeToolPhase._(2, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_RUNNING');
  static const NativeToolPhase NATIVE_TOOL_PHASE_WAITING_APPROVAL =
      NativeToolPhase._(
          3, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_WAITING_APPROVAL');
  static const NativeToolPhase NATIVE_TOOL_PHASE_WAITING_HUMAN =
      NativeToolPhase._(
          4, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_WAITING_HUMAN');
  static const NativeToolPhase NATIVE_TOOL_PHASE_SUCCEEDED =
      NativeToolPhase._(5, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_SUCCEEDED');
  static const NativeToolPhase NATIVE_TOOL_PHASE_FAILED =
      NativeToolPhase._(6, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_FAILED');
  static const NativeToolPhase NATIVE_TOOL_PHASE_DENIED =
      NativeToolPhase._(7, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_DENIED');
  static const NativeToolPhase NATIVE_TOOL_PHASE_CANCELLED =
      NativeToolPhase._(8, _omitEnumNames ? '' : 'NATIVE_TOOL_PHASE_CANCELLED');

  static const $core.List<NativeToolPhase> values = <NativeToolPhase>[
    NATIVE_TOOL_PHASE_UNSPECIFIED,
    NATIVE_TOOL_PHASE_PREPARING,
    NATIVE_TOOL_PHASE_RUNNING,
    NATIVE_TOOL_PHASE_WAITING_APPROVAL,
    NATIVE_TOOL_PHASE_WAITING_HUMAN,
    NATIVE_TOOL_PHASE_SUCCEEDED,
    NATIVE_TOOL_PHASE_FAILED,
    NATIVE_TOOL_PHASE_DENIED,
    NATIVE_TOOL_PHASE_CANCELLED,
  ];

  static final $core.List<NativeToolPhase?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static NativeToolPhase? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NativeToolPhase._(super.value, super.name);
}

class BrowserToolAction extends $pb.ProtobufEnum {
  static const BrowserToolAction BROWSER_TOOL_ACTION_UNSPECIFIED =
      BrowserToolAction._(
          0, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_UNSPECIFIED');
  static const BrowserToolAction BROWSER_TOOL_ACTION_LIST_TABS =
      BrowserToolAction._(
          1, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_LIST_TABS');
  static const BrowserToolAction BROWSER_TOOL_ACTION_OPEN =
      BrowserToolAction._(2, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_OPEN');
  static const BrowserToolAction BROWSER_TOOL_ACTION_NAVIGATE =
      BrowserToolAction._(
          3, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_NAVIGATE');
  static const BrowserToolAction BROWSER_TOOL_ACTION_SNAPSHOT =
      BrowserToolAction._(
          4, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_SNAPSHOT');
  static const BrowserToolAction BROWSER_TOOL_ACTION_CLICK =
      BrowserToolAction._(5, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_CLICK');
  static const BrowserToolAction BROWSER_TOOL_ACTION_HOVER =
      BrowserToolAction._(6, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_HOVER');
  static const BrowserToolAction BROWSER_TOOL_ACTION_DRAG =
      BrowserToolAction._(7, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_DRAG');
  static const BrowserToolAction BROWSER_TOOL_ACTION_FILL =
      BrowserToolAction._(8, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_FILL');
  static const BrowserToolAction BROWSER_TOOL_ACTION_SELECT =
      BrowserToolAction._(
          9, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_SELECT');
  static const BrowserToolAction BROWSER_TOOL_ACTION_UPLOAD_FILE =
      BrowserToolAction._(
          10, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_UPLOAD_FILE');
  static const BrowserToolAction BROWSER_TOOL_ACTION_PRESS =
      BrowserToolAction._(
          11, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_PRESS');
  static const BrowserToolAction BROWSER_TOOL_ACTION_SCROLL =
      BrowserToolAction._(
          12, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_SCROLL');
  static const BrowserToolAction BROWSER_TOOL_ACTION_HANDLE_DIALOG =
      BrowserToolAction._(
          13, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_HANDLE_DIALOG');
  static const BrowserToolAction BROWSER_TOOL_ACTION_TEMPORARY_RELEASE =
      BrowserToolAction._(
          14, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_TEMPORARY_RELEASE');
  static const BrowserToolAction BROWSER_TOOL_ACTION_WAIT =
      BrowserToolAction._(15, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_WAIT');
  static const BrowserToolAction BROWSER_TOOL_ACTION_SCREENSHOT =
      BrowserToolAction._(
          16, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_SCREENSHOT');
  static const BrowserToolAction BROWSER_TOOL_ACTION_CONSOLE =
      BrowserToolAction._(
          17, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_CONSOLE');
  static const BrowserToolAction BROWSER_TOOL_ACTION_NETWORK =
      BrowserToolAction._(
          18, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_NETWORK');
  static const BrowserToolAction BROWSER_TOOL_ACTION_CLOSE_TAB =
      BrowserToolAction._(
          19, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_CLOSE_TAB');
  static const BrowserToolAction BROWSER_TOOL_ACTION_EVALUATE =
      BrowserToolAction._(
          20, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_EVALUATE');
  static const BrowserToolAction BROWSER_TOOL_ACTION_CDP_COMMAND =
      BrowserToolAction._(
          21, _omitEnumNames ? '' : 'BROWSER_TOOL_ACTION_CDP_COMMAND');

  static const $core.List<BrowserToolAction> values = <BrowserToolAction>[
    BROWSER_TOOL_ACTION_UNSPECIFIED,
    BROWSER_TOOL_ACTION_LIST_TABS,
    BROWSER_TOOL_ACTION_OPEN,
    BROWSER_TOOL_ACTION_NAVIGATE,
    BROWSER_TOOL_ACTION_SNAPSHOT,
    BROWSER_TOOL_ACTION_CLICK,
    BROWSER_TOOL_ACTION_HOVER,
    BROWSER_TOOL_ACTION_DRAG,
    BROWSER_TOOL_ACTION_FILL,
    BROWSER_TOOL_ACTION_SELECT,
    BROWSER_TOOL_ACTION_UPLOAD_FILE,
    BROWSER_TOOL_ACTION_PRESS,
    BROWSER_TOOL_ACTION_SCROLL,
    BROWSER_TOOL_ACTION_HANDLE_DIALOG,
    BROWSER_TOOL_ACTION_TEMPORARY_RELEASE,
    BROWSER_TOOL_ACTION_WAIT,
    BROWSER_TOOL_ACTION_SCREENSHOT,
    BROWSER_TOOL_ACTION_CONSOLE,
    BROWSER_TOOL_ACTION_NETWORK,
    BROWSER_TOOL_ACTION_CLOSE_TAB,
    BROWSER_TOOL_ACTION_EVALUATE,
    BROWSER_TOOL_ACTION_CDP_COMMAND,
  ];

  static final $core.List<BrowserToolAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 21);
  static BrowserToolAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BrowserToolAction._(super.value, super.name);
}

class ArtifactToolAction extends $pb.ProtobufEnum {
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_UNSPECIFIED =
      ArtifactToolAction._(
          0, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_UNSPECIFIED');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_CREATE =
      ArtifactToolAction._(
          1, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_CREATE');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_UPDATE =
      ArtifactToolAction._(
          2, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_UPDATE');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_IMPORT =
      ArtifactToolAction._(
          3, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_IMPORT');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_READ =
      ArtifactToolAction._(
          4, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_READ');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_LIST =
      ArtifactToolAction._(
          5, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_LIST');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_DELETE =
      ArtifactToolAction._(
          6, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_DELETE');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_VERSIONS =
      ArtifactToolAction._(
          7, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_VERSIONS');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_RESTORE =
      ArtifactToolAction._(
          8, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_RESTORE');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_LIST_TYPES =
      ArtifactToolAction._(
          9, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_LIST_TYPES');
  static const ArtifactToolAction ARTIFACT_TOOL_ACTION_READ_TYPE =
      ArtifactToolAction._(
          10, _omitEnumNames ? '' : 'ARTIFACT_TOOL_ACTION_READ_TYPE');

  static const $core.List<ArtifactToolAction> values = <ArtifactToolAction>[
    ARTIFACT_TOOL_ACTION_UNSPECIFIED,
    ARTIFACT_TOOL_ACTION_CREATE,
    ARTIFACT_TOOL_ACTION_UPDATE,
    ARTIFACT_TOOL_ACTION_IMPORT,
    ARTIFACT_TOOL_ACTION_READ,
    ARTIFACT_TOOL_ACTION_LIST,
    ARTIFACT_TOOL_ACTION_DELETE,
    ARTIFACT_TOOL_ACTION_VERSIONS,
    ARTIFACT_TOOL_ACTION_RESTORE,
    ARTIFACT_TOOL_ACTION_LIST_TYPES,
    ARTIFACT_TOOL_ACTION_READ_TYPE,
  ];

  static final $core.List<ArtifactToolAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static ArtifactToolAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArtifactToolAction._(super.value, super.name);
}

class CommentToolAction extends $pb.ProtobufEnum {
  static const CommentToolAction COMMENT_TOOL_ACTION_UNSPECIFIED =
      CommentToolAction._(
          0, _omitEnumNames ? '' : 'COMMENT_TOOL_ACTION_UNSPECIFIED');
  static const CommentToolAction COMMENT_TOOL_ACTION_READ =
      CommentToolAction._(1, _omitEnumNames ? '' : 'COMMENT_TOOL_ACTION_READ');
  static const CommentToolAction COMMENT_TOOL_ACTION_REPLY =
      CommentToolAction._(2, _omitEnumNames ? '' : 'COMMENT_TOOL_ACTION_REPLY');
  static const CommentToolAction COMMENT_TOOL_ACTION_RESOLVE =
      CommentToolAction._(
          3, _omitEnumNames ? '' : 'COMMENT_TOOL_ACTION_RESOLVE');

  static const $core.List<CommentToolAction> values = <CommentToolAction>[
    COMMENT_TOOL_ACTION_UNSPECIFIED,
    COMMENT_TOOL_ACTION_READ,
    COMMENT_TOOL_ACTION_REPLY,
    COMMENT_TOOL_ACTION_RESOLVE,
  ];

  static final $core.List<CommentToolAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CommentToolAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentToolAction._(super.value, super.name);
}

class ComputerToolAction extends $pb.ProtobufEnum {
  static const ComputerToolAction COMPUTER_TOOL_ACTION_UNSPECIFIED =
      ComputerToolAction._(
          0, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_UNSPECIFIED');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_STATUS =
      ComputerToolAction._(
          1, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_STATUS');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_LIST_WINDOWS =
      ComputerToolAction._(
          2, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_LIST_WINDOWS');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_SELECT_WINDOW =
      ComputerToolAction._(
          3, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_SELECT_WINDOW');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_OPEN_APP =
      ComputerToolAction._(
          4, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_OPEN_APP');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_OBSERVE =
      ComputerToolAction._(
          5, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_OBSERVE');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_ACT =
      ComputerToolAction._(6, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_ACT');
  static const ComputerToolAction COMPUTER_TOOL_ACTION_RELEASE =
      ComputerToolAction._(
          7, _omitEnumNames ? '' : 'COMPUTER_TOOL_ACTION_RELEASE');

  static const $core.List<ComputerToolAction> values = <ComputerToolAction>[
    COMPUTER_TOOL_ACTION_UNSPECIFIED,
    COMPUTER_TOOL_ACTION_STATUS,
    COMPUTER_TOOL_ACTION_LIST_WINDOWS,
    COMPUTER_TOOL_ACTION_SELECT_WINDOW,
    COMPUTER_TOOL_ACTION_OPEN_APP,
    COMPUTER_TOOL_ACTION_OBSERVE,
    COMPUTER_TOOL_ACTION_ACT,
    COMPUTER_TOOL_ACTION_RELEASE,
  ];

  static final $core.List<ComputerToolAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static ComputerToolAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ComputerToolAction._(super.value, super.name);
}

/// PluginToolActionKind enumerates governed declarative actions allowed on a plugin timeline card (design/0097).
class PluginToolActionKind extends $pb.ProtobufEnum {
  static const PluginToolActionKind PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED =
      PluginToolActionKind._(
          0, _omitEnumNames ? '' : 'PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED');
  static const PluginToolActionKind PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW =
      PluginToolActionKind._(
          1, _omitEnumNames ? '' : 'PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW');
  static const PluginToolActionKind PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW =
      PluginToolActionKind._(
          2, _omitEnumNames ? '' : 'PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW');
  static const PluginToolActionKind PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION =
      PluginToolActionKind._(
          3, _omitEnumNames ? '' : 'PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION');
  static const PluginToolActionKind PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET =
      PluginToolActionKind._(
          4, _omitEnumNames ? '' : 'PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET');

  static const $core.List<PluginToolActionKind> values = <PluginToolActionKind>[
    PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED,
    PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW,
    PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW,
    PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION,
    PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET,
  ];

  static final $core.List<PluginToolActionKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PluginToolActionKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginToolActionKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
