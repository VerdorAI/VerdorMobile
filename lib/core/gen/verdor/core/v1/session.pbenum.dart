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

class QuickShellContinuationState extends $pb.ProtobufEnum {
  static const QuickShellContinuationState
      QUICK_SHELL_CONTINUATION_STATE_UNSPECIFIED =
      QuickShellContinuationState._(0,
          _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_UNSPECIFIED');
  static const QuickShellContinuationState QUICK_SHELL_CONTINUATION_STATE_NONE =
      QuickShellContinuationState._(
          1, _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_NONE');
  static const QuickShellContinuationState
      QUICK_SHELL_CONTINUATION_STATE_PENDING_EXIT =
      QuickShellContinuationState._(2,
          _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_PENDING_EXIT');
  static const QuickShellContinuationState
      QUICK_SHELL_CONTINUATION_STATE_QUEUED = QuickShellContinuationState._(
          3, _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_QUEUED');
  static const QuickShellContinuationState
      QUICK_SHELL_CONTINUATION_STATE_CONTINUED = QuickShellContinuationState._(
          4, _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_CONTINUED');
  static const QuickShellContinuationState
      QUICK_SHELL_CONTINUATION_STATE_CANCELLED = QuickShellContinuationState._(
          5, _omitEnumNames ? '' : 'QUICK_SHELL_CONTINUATION_STATE_CANCELLED');

  static const $core.List<QuickShellContinuationState> values =
      <QuickShellContinuationState>[
    QUICK_SHELL_CONTINUATION_STATE_UNSPECIFIED,
    QUICK_SHELL_CONTINUATION_STATE_NONE,
    QUICK_SHELL_CONTINUATION_STATE_PENDING_EXIT,
    QUICK_SHELL_CONTINUATION_STATE_QUEUED,
    QUICK_SHELL_CONTINUATION_STATE_CONTINUED,
    QUICK_SHELL_CONTINUATION_STATE_CANCELLED,
  ];

  static final $core.List<QuickShellContinuationState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static QuickShellContinuationState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QuickShellContinuationState._(super.value, super.name);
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

class SessionRecapState extends $pb.ProtobufEnum {
  static const SessionRecapState SESSION_RECAP_STATE_UNSPECIFIED =
      SessionRecapState._(
          0, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_UNSPECIFIED');
  static const SessionRecapState SESSION_RECAP_STATE_IDLE =
      SessionRecapState._(1, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_IDLE');
  static const SessionRecapState SESSION_RECAP_STATE_SCHEDULED =
      SessionRecapState._(
          2, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_SCHEDULED');
  static const SessionRecapState SESSION_RECAP_STATE_GENERATING =
      SessionRecapState._(
          3, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_GENERATING');
  static const SessionRecapState SESSION_RECAP_STATE_READY =
      SessionRecapState._(4, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_READY');
  static const SessionRecapState SESSION_RECAP_STATE_FAILED =
      SessionRecapState._(
          5, _omitEnumNames ? '' : 'SESSION_RECAP_STATE_FAILED');

  static const $core.List<SessionRecapState> values = <SessionRecapState>[
    SESSION_RECAP_STATE_UNSPECIFIED,
    SESSION_RECAP_STATE_IDLE,
    SESSION_RECAP_STATE_SCHEDULED,
    SESSION_RECAP_STATE_GENERATING,
    SESSION_RECAP_STATE_READY,
    SESSION_RECAP_STATE_FAILED,
  ];

  static final $core.List<SessionRecapState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static SessionRecapState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionRecapState._(super.value, super.name);
}

class HarnessRuntimeState extends $pb.ProtobufEnum {
  static const HarnessRuntimeState HARNESS_RUNTIME_STATE_UNSPECIFIED =
      HarnessRuntimeState._(
          0, _omitEnumNames ? '' : 'HARNESS_RUNTIME_STATE_UNSPECIFIED');
  static const HarnessRuntimeState HARNESS_RUNTIME_STATE_DORMANT =
      HarnessRuntimeState._(
          1, _omitEnumNames ? '' : 'HARNESS_RUNTIME_STATE_DORMANT');
  static const HarnessRuntimeState HARNESS_RUNTIME_STATE_WAKING =
      HarnessRuntimeState._(
          2, _omitEnumNames ? '' : 'HARNESS_RUNTIME_STATE_WAKING');
  static const HarnessRuntimeState HARNESS_RUNTIME_STATE_ACTIVE =
      HarnessRuntimeState._(
          3, _omitEnumNames ? '' : 'HARNESS_RUNTIME_STATE_ACTIVE');
  static const HarnessRuntimeState HARNESS_RUNTIME_STATE_REOPENING =
      HarnessRuntimeState._(
          4, _omitEnumNames ? '' : 'HARNESS_RUNTIME_STATE_REOPENING');

  static const $core.List<HarnessRuntimeState> values = <HarnessRuntimeState>[
    HARNESS_RUNTIME_STATE_UNSPECIFIED,
    HARNESS_RUNTIME_STATE_DORMANT,
    HARNESS_RUNTIME_STATE_WAKING,
    HARNESS_RUNTIME_STATE_ACTIVE,
    HARNESS_RUNTIME_STATE_REOPENING,
  ];

  static final $core.List<HarnessRuntimeState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HarnessRuntimeState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessRuntimeState._(super.value, super.name);
}

/// 执行计划载体形态（design/0075）：区分结构化步骤清单与自由文本 Markdown 方案文档。
class PlanKind extends $pb.ProtobufEnum {
  static const PlanKind PLAN_KIND_UNSPECIFIED =
      PlanKind._(0, _omitEnumNames ? '' : 'PLAN_KIND_UNSPECIFIED');
  static const PlanKind PLAN_KIND_CHECKLIST =
      PlanKind._(1, _omitEnumNames ? '' : 'PLAN_KIND_CHECKLIST');
  static const PlanKind PLAN_KIND_MARKDOWN =
      PlanKind._(2, _omitEnumNames ? '' : 'PLAN_KIND_MARKDOWN');

  static const $core.List<PlanKind> values = <PlanKind>[
    PLAN_KIND_UNSPECIFIED,
    PLAN_KIND_CHECKLIST,
    PLAN_KIND_MARKDOWN,
  ];

  static final $core.List<PlanKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PlanKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PlanKind._(super.value, super.name);
}

/// 单个执行计划步骤的五态枚举（design/0075）。
class PlanEntryStatus extends $pb.ProtobufEnum {
  static const PlanEntryStatus PLAN_ENTRY_STATUS_UNSPECIFIED =
      PlanEntryStatus._(
          0, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_UNSPECIFIED');
  static const PlanEntryStatus PLAN_ENTRY_STATUS_PENDING =
      PlanEntryStatus._(1, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_PENDING');
  static const PlanEntryStatus PLAN_ENTRY_STATUS_IN_PROGRESS =
      PlanEntryStatus._(
          2, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_IN_PROGRESS');
  static const PlanEntryStatus PLAN_ENTRY_STATUS_COMPLETED =
      PlanEntryStatus._(3, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_COMPLETED');
  static const PlanEntryStatus PLAN_ENTRY_STATUS_SKIPPED =
      PlanEntryStatus._(4, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_SKIPPED');
  static const PlanEntryStatus PLAN_ENTRY_STATUS_FAILED =
      PlanEntryStatus._(5, _omitEnumNames ? '' : 'PLAN_ENTRY_STATUS_FAILED');

  static const $core.List<PlanEntryStatus> values = <PlanEntryStatus>[
    PLAN_ENTRY_STATUS_UNSPECIFIED,
    PLAN_ENTRY_STATUS_PENDING,
    PLAN_ENTRY_STATUS_IN_PROGRESS,
    PLAN_ENTRY_STATUS_COMPLETED,
    PLAN_ENTRY_STATUS_SKIPPED,
    PLAN_ENTRY_STATUS_FAILED,
  ];

  static final $core.List<PlanEntryStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static PlanEntryStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PlanEntryStatus._(super.value, super.name);
}

class ApprovalExecutionState extends $pb.ProtobufEnum {
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_UNSPECIFIED =
      ApprovalExecutionState._(
          0, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_UNSPECIFIED');
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_NOT_REQUIRED =
      ApprovalExecutionState._(
          1, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_NOT_REQUIRED');
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_PENDING =
      ApprovalExecutionState._(
          2, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_PENDING');
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_RUNNING =
      ApprovalExecutionState._(
          3, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_RUNNING');
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_SUCCEEDED =
      ApprovalExecutionState._(
          4, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_SUCCEEDED');
  static const ApprovalExecutionState APPROVAL_EXECUTION_STATE_FAILED =
      ApprovalExecutionState._(
          5, _omitEnumNames ? '' : 'APPROVAL_EXECUTION_STATE_FAILED');

  static const $core.List<ApprovalExecutionState> values =
      <ApprovalExecutionState>[
    APPROVAL_EXECUTION_STATE_UNSPECIFIED,
    APPROVAL_EXECUTION_STATE_NOT_REQUIRED,
    APPROVAL_EXECUTION_STATE_PENDING,
    APPROVAL_EXECUTION_STATE_RUNNING,
    APPROVAL_EXECUTION_STATE_SUCCEEDED,
    APPROVAL_EXECUTION_STATE_FAILED,
  ];

  static final $core.List<ApprovalExecutionState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static ApprovalExecutionState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ApprovalExecutionState._(super.value, super.name);
}

/// ContextCategory classifies tokens occupying the current effective context window (design/0095).
class ContextCategory extends $pb.ProtobufEnum {
  static const ContextCategory CONTEXT_CATEGORY_UNSPECIFIED = ContextCategory._(
      0, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_UNSPECIFIED');
  static const ContextCategory CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS =
      ContextCategory._(
          1, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS');
  static const ContextCategory CONTEXT_CATEGORY_SKILLS =
      ContextCategory._(2, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_SKILLS');
  static const ContextCategory CONTEXT_CATEGORY_TOOLS_AND_MCP =
      ContextCategory._(
          3, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_TOOLS_AND_MCP');
  static const ContextCategory CONTEXT_CATEGORY_CONVERSATION =
      ContextCategory._(
          4, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_CONVERSATION');
  static const ContextCategory CONTEXT_CATEGORY_TOOL_ACTIVITY =
      ContextCategory._(
          5, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_TOOL_ACTIVITY');
  static const ContextCategory CONTEXT_CATEGORY_HOST_AND_OTHER =
      ContextCategory._(
          6, _omitEnumNames ? '' : 'CONTEXT_CATEGORY_HOST_AND_OTHER');

  static const $core.List<ContextCategory> values = <ContextCategory>[
    CONTEXT_CATEGORY_UNSPECIFIED,
    CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS,
    CONTEXT_CATEGORY_SKILLS,
    CONTEXT_CATEGORY_TOOLS_AND_MCP,
    CONTEXT_CATEGORY_CONVERSATION,
    CONTEXT_CATEGORY_TOOL_ACTIVITY,
    CONTEXT_CATEGORY_HOST_AND_OTHER,
  ];

  static final $core.List<ContextCategory?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static ContextCategory? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextCategory._(super.value, super.name);
}

/// ContextBreakdownMode describes how composition token counts were derived and calibrated.
class ContextBreakdownMode extends $pb.ProtobufEnum {
  static const ContextBreakdownMode CONTEXT_BREAKDOWN_MODE_UNSPECIFIED =
      ContextBreakdownMode._(
          0, _omitEnumNames ? '' : 'CONTEXT_BREAKDOWN_MODE_UNSPECIFIED');
  static const ContextBreakdownMode CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED =
      ContextBreakdownMode._(
          1, _omitEnumNames ? '' : 'CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED');
  static const ContextBreakdownMode
      CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED = ContextBreakdownMode._(
          2,
          _omitEnumNames
              ? ''
              : 'CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED');
  static const ContextBreakdownMode CONTEXT_BREAKDOWN_MODE_ESTIMATED_ONLY =
      ContextBreakdownMode._(
          3, _omitEnumNames ? '' : 'CONTEXT_BREAKDOWN_MODE_ESTIMATED_ONLY');
  static const ContextBreakdownMode CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL =
      ContextBreakdownMode._(
          4, _omitEnumNames ? '' : 'CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL');

  static const $core.List<ContextBreakdownMode> values = <ContextBreakdownMode>[
    CONTEXT_BREAKDOWN_MODE_UNSPECIFIED,
    CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED,
    CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED,
    CONTEXT_BREAKDOWN_MODE_ESTIMATED_ONLY,
    CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL,
  ];

  static final $core.List<ContextBreakdownMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ContextBreakdownMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextBreakdownMode._(super.value, super.name);
}

/// ToolSchemaLoadMode distinguishes eager full-schema injection from lazy on-demand MCP loading.
class ToolSchemaLoadMode extends $pb.ProtobufEnum {
  static const ToolSchemaLoadMode TOOL_SCHEMA_LOAD_MODE_UNSPECIFIED =
      ToolSchemaLoadMode._(
          0, _omitEnumNames ? '' : 'TOOL_SCHEMA_LOAD_MODE_UNSPECIFIED');
  static const ToolSchemaLoadMode TOOL_SCHEMA_LOAD_MODE_EAGER =
      ToolSchemaLoadMode._(
          1, _omitEnumNames ? '' : 'TOOL_SCHEMA_LOAD_MODE_EAGER');
  static const ToolSchemaLoadMode TOOL_SCHEMA_LOAD_MODE_LAZY =
      ToolSchemaLoadMode._(
          2, _omitEnumNames ? '' : 'TOOL_SCHEMA_LOAD_MODE_LAZY');

  static const $core.List<ToolSchemaLoadMode> values = <ToolSchemaLoadMode>[
    TOOL_SCHEMA_LOAD_MODE_UNSPECIFIED,
    TOOL_SCHEMA_LOAD_MODE_EAGER,
    TOOL_SCHEMA_LOAD_MODE_LAZY,
  ];

  static final $core.List<ToolSchemaLoadMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ToolSchemaLoadMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ToolSchemaLoadMode._(super.value, super.name);
}

class DeliveryIntent extends $pb.ProtobufEnum {
  static const DeliveryIntent DELIVERY_INTENT_UNSPECIFIED =
      DeliveryIntent._(0, _omitEnumNames ? '' : 'DELIVERY_INTENT_UNSPECIFIED');

  /// Normal submit: Daemon starts a turn when idle or enqueues when running.
  static const DeliveryIntent DELIVERY_INTENT_AUTO =
      DeliveryIntent._(1, _omitEnumNames ? '' : 'DELIVERY_INTENT_AUTO');

  /// Explicit queue placement: starts when idle without blocking gate, otherwise enqueues durably.
  static const DeliveryIntent DELIVERY_INTENT_ENQUEUE =
      DeliveryIntent._(2, _omitEnumNames ? '' : 'DELIVERY_INTENT_ENQUEUE');

  /// Priority insert into current turn (never implicitly upgraded to hard interrupt).
  static const DeliveryIntent DELIVERY_INTENT_INSERT =
      DeliveryIntent._(3, _omitEnumNames ? '' : 'DELIVERY_INTENT_INSERT');

  /// Explicit immediate execution: Daemon orchestrates interrupt, drain, and dispatch.
  static const DeliveryIntent DELIVERY_INTENT_SEND_NOW =
      DeliveryIntent._(4, _omitEnumNames ? '' : 'DELIVERY_INTENT_SEND_NOW');

  /// Decision reply to pending ask_question / interactive turn decision (head-priority, never merged).
  static const DeliveryIntent DELIVERY_INTENT_REPLY =
      DeliveryIntent._(5, _omitEnumNames ? '' : 'DELIVERY_INTENT_REPLY');

  static const $core.List<DeliveryIntent> values = <DeliveryIntent>[
    DELIVERY_INTENT_UNSPECIFIED,
    DELIVERY_INTENT_AUTO,
    DELIVERY_INTENT_ENQUEUE,
    DELIVERY_INTENT_INSERT,
    DELIVERY_INTENT_SEND_NOW,
    DELIVERY_INTENT_REPLY,
  ];

  static final $core.List<DeliveryIntent?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static DeliveryIntent? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeliveryIntent._(super.value, super.name);
}

class DeliveryDisposition extends $pb.ProtobufEnum {
  static const DeliveryDisposition DELIVERY_DISPOSITION_UNSPECIFIED =
      DeliveryDisposition._(
          0, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_UNSPECIFIED');
  static const DeliveryDisposition DELIVERY_DISPOSITION_STARTED =
      DeliveryDisposition._(
          1, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_STARTED');
  static const DeliveryDisposition DELIVERY_DISPOSITION_QUEUED =
      DeliveryDisposition._(
          2, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_QUEUED');
  static const DeliveryDisposition DELIVERY_DISPOSITION_STEERING =
      DeliveryDisposition._(
          3, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_STEERING');
  static const DeliveryDisposition DELIVERY_DISPOSITION_WAITING_BOUNDARY =
      DeliveryDisposition._(
          4, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_WAITING_BOUNDARY');
  static const DeliveryDisposition DELIVERY_DISPOSITION_INTERRUPTING =
      DeliveryDisposition._(
          5, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_INTERRUPTING');
  static const DeliveryDisposition DELIVERY_DISPOSITION_WAITING_APPROVAL =
      DeliveryDisposition._(
          6, _omitEnumNames ? '' : 'DELIVERY_DISPOSITION_WAITING_APPROVAL');

  static const $core.List<DeliveryDisposition> values = <DeliveryDisposition>[
    DELIVERY_DISPOSITION_UNSPECIFIED,
    DELIVERY_DISPOSITION_STARTED,
    DELIVERY_DISPOSITION_QUEUED,
    DELIVERY_DISPOSITION_STEERING,
    DELIVERY_DISPOSITION_WAITING_BOUNDARY,
    DELIVERY_DISPOSITION_INTERRUPTING,
    DELIVERY_DISPOSITION_WAITING_APPROVAL,
  ];

  static final $core.List<DeliveryDisposition?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static DeliveryDisposition? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeliveryDisposition._(super.value, super.name);
}

class CommandOperationState extends $pb.ProtobufEnum {
  static const CommandOperationState COMMAND_OPERATION_STATE_UNSPECIFIED =
      CommandOperationState._(
          0, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_UNSPECIFIED');
  static const CommandOperationState COMMAND_OPERATION_STATE_PENDING =
      CommandOperationState._(
          1, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_PENDING');
  static const CommandOperationState COMMAND_OPERATION_STATE_RUNNING =
      CommandOperationState._(
          2, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_RUNNING');
  static const CommandOperationState COMMAND_OPERATION_STATE_COMPLETED =
      CommandOperationState._(
          3, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_COMPLETED');
  static const CommandOperationState COMMAND_OPERATION_STATE_FAILED =
      CommandOperationState._(
          4, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_FAILED');
  static const CommandOperationState COMMAND_OPERATION_STATE_REJECTED =
      CommandOperationState._(
          5, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_REJECTED');
  static const CommandOperationState COMMAND_OPERATION_STATE_UNKNOWN =
      CommandOperationState._(
          6, _omitEnumNames ? '' : 'COMMAND_OPERATION_STATE_UNKNOWN');

  static const $core.List<CommandOperationState> values =
      <CommandOperationState>[
    COMMAND_OPERATION_STATE_UNSPECIFIED,
    COMMAND_OPERATION_STATE_PENDING,
    COMMAND_OPERATION_STATE_RUNNING,
    COMMAND_OPERATION_STATE_COMPLETED,
    COMMAND_OPERATION_STATE_FAILED,
    COMMAND_OPERATION_STATE_REJECTED,
    COMMAND_OPERATION_STATE_UNKNOWN,
  ];

  static final $core.List<CommandOperationState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static CommandOperationState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommandOperationState._(super.value, super.name);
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

class ArchiveRiskLevel extends $pb.ProtobufEnum {
  static const ArchiveRiskLevel ARCHIVE_RISK_LEVEL_UNSPECIFIED =
      ArchiveRiskLevel._(
          0, _omitEnumNames ? '' : 'ARCHIVE_RISK_LEVEL_UNSPECIFIED');
  static const ArchiveRiskLevel ARCHIVE_RISK_LEVEL_SAFE =
      ArchiveRiskLevel._(1, _omitEnumNames ? '' : 'ARCHIVE_RISK_LEVEL_SAFE');
  static const ArchiveRiskLevel ARCHIVE_RISK_LEVEL_NOTICE =
      ArchiveRiskLevel._(2, _omitEnumNames ? '' : 'ARCHIVE_RISK_LEVEL_NOTICE');
  static const ArchiveRiskLevel ARCHIVE_RISK_LEVEL_WARNING =
      ArchiveRiskLevel._(3, _omitEnumNames ? '' : 'ARCHIVE_RISK_LEVEL_WARNING');
  static const ArchiveRiskLevel ARCHIVE_RISK_LEVEL_DANGER =
      ArchiveRiskLevel._(4, _omitEnumNames ? '' : 'ARCHIVE_RISK_LEVEL_DANGER');

  static const $core.List<ArchiveRiskLevel> values = <ArchiveRiskLevel>[
    ARCHIVE_RISK_LEVEL_UNSPECIFIED,
    ARCHIVE_RISK_LEVEL_SAFE,
    ARCHIVE_RISK_LEVEL_NOTICE,
    ARCHIVE_RISK_LEVEL_WARNING,
    ARCHIVE_RISK_LEVEL_DANGER,
  ];

  static final $core.List<ArchiveRiskLevel?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ArchiveRiskLevel? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArchiveRiskLevel._(super.value, super.name);
}

class ArchiveWorktreeAction extends $pb.ProtobufEnum {
  static const ArchiveWorktreeAction ARCHIVE_WORKTREE_ACTION_UNSPECIFIED =
      ArchiveWorktreeAction._(
          0, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_ACTION_UNSPECIFIED');
  static const ArchiveWorktreeAction
      ARCHIVE_WORKTREE_ACTION_SNAPSHOT_AND_REMOVE = ArchiveWorktreeAction._(1,
          _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_ACTION_SNAPSHOT_AND_REMOVE');
  static const ArchiveWorktreeAction ARCHIVE_WORKTREE_ACTION_KEEP_WORKTREE =
      ArchiveWorktreeAction._(
          2, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_ACTION_KEEP_WORKTREE');
  static const ArchiveWorktreeAction
      ARCHIVE_WORKTREE_ACTION_FORCE_REMOVE_WITHOUT_SNAPSHOT =
      ArchiveWorktreeAction._(
          3,
          _omitEnumNames
              ? ''
              : 'ARCHIVE_WORKTREE_ACTION_FORCE_REMOVE_WITHOUT_SNAPSHOT');

  static const $core.List<ArchiveWorktreeAction> values =
      <ArchiveWorktreeAction>[
    ARCHIVE_WORKTREE_ACTION_UNSPECIFIED,
    ARCHIVE_WORKTREE_ACTION_SNAPSHOT_AND_REMOVE,
    ARCHIVE_WORKTREE_ACTION_KEEP_WORKTREE,
    ARCHIVE_WORKTREE_ACTION_FORCE_REMOVE_WITHOUT_SNAPSHOT,
  ];

  static final $core.List<ArchiveWorktreeAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ArchiveWorktreeAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArchiveWorktreeAction._(super.value, super.name);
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
  static const ArchiveWorktreeState
      ARCHIVE_WORKTREE_STATE_REMOVED_WITHOUT_SNAPSHOT = ArchiveWorktreeState._(
          3,
          _omitEnumNames
              ? ''
              : 'ARCHIVE_WORKTREE_STATE_REMOVED_WITHOUT_SNAPSHOT');
  static const ArchiveWorktreeState ARCHIVE_WORKTREE_STATE_SNAPSHOT_EXPIRED =
      ArchiveWorktreeState._(
          4, _omitEnumNames ? '' : 'ARCHIVE_WORKTREE_STATE_SNAPSHOT_EXPIRED');

  static const $core.List<ArchiveWorktreeState> values = <ArchiveWorktreeState>[
    ARCHIVE_WORKTREE_STATE_UNSPECIFIED,
    ARCHIVE_WORKTREE_STATE_PRESENT,
    ARCHIVE_WORKTREE_STATE_RECLAIMED,
    ARCHIVE_WORKTREE_STATE_REMOVED_WITHOUT_SNAPSHOT,
    ARCHIVE_WORKTREE_STATE_SNAPSHOT_EXPIRED,
  ];

  static final $core.List<ArchiveWorktreeState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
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

class ContinuationMode extends $pb.ProtobufEnum {
  static const ContinuationMode CONTINUATION_MODE_UNSPECIFIED =
      ContinuationMode._(
          0, _omitEnumNames ? '' : 'CONTINUATION_MODE_UNSPECIFIED');
  static const ContinuationMode CONTINUATION_MODE_FULL_TRANSCRIPT =
      ContinuationMode._(
          1, _omitEnumNames ? '' : 'CONTINUATION_MODE_FULL_TRANSCRIPT');
  static const ContinuationMode CONTINUATION_MODE_SUMMARY =
      ContinuationMode._(2, _omitEnumNames ? '' : 'CONTINUATION_MODE_SUMMARY');

  static const $core.List<ContinuationMode> values = <ContinuationMode>[
    CONTINUATION_MODE_UNSPECIFIED,
    CONTINUATION_MODE_FULL_TRANSCRIPT,
    CONTINUATION_MODE_SUMMARY,
  ];

  static final $core.List<ContinuationMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ContinuationMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContinuationMode._(super.value, super.name);
}

class ContinuationReason extends $pb.ProtobufEnum {
  static const ContinuationReason CONTINUATION_REASON_UNSPECIFIED =
      ContinuationReason._(
          0, _omitEnumNames ? '' : 'CONTINUATION_REASON_UNSPECIFIED');
  static const ContinuationReason CONTINUATION_REASON_CROSS_PROVIDER =
      ContinuationReason._(
          1, _omitEnumNames ? '' : 'CONTINUATION_REASON_CROSS_PROVIDER');
  static const ContinuationReason CONTINUATION_REASON_RECIPIENT_CHANGED =
      ContinuationReason._(
          2, _omitEnumNames ? '' : 'CONTINUATION_REASON_RECIPIENT_CHANGED');
  static const ContinuationReason CONTINUATION_REASON_CONTEXT_RESET_REQUIRED =
      ContinuationReason._(3,
          _omitEnumNames ? '' : 'CONTINUATION_REASON_CONTEXT_RESET_REQUIRED');

  static const $core.List<ContinuationReason> values = <ContinuationReason>[
    CONTINUATION_REASON_UNSPECIFIED,
    CONTINUATION_REASON_CROSS_PROVIDER,
    CONTINUATION_REASON_RECIPIENT_CHANGED,
    CONTINUATION_REASON_CONTEXT_RESET_REQUIRED,
  ];

  static final $core.List<ContinuationReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ContinuationReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContinuationReason._(super.value, super.name);
}

class ContinuationPhase extends $pb.ProtobufEnum {
  static const ContinuationPhase CONTINUATION_PHASE_UNSPECIFIED =
      ContinuationPhase._(
          0, _omitEnumNames ? '' : 'CONTINUATION_PHASE_UNSPECIFIED');
  static const ContinuationPhase CONTINUATION_PHASE_PREPARING =
      ContinuationPhase._(
          1, _omitEnumNames ? '' : 'CONTINUATION_PHASE_PREPARING');
  static const ContinuationPhase CONTINUATION_PHASE_OPENING_TARGET =
      ContinuationPhase._(
          2, _omitEnumNames ? '' : 'CONTINUATION_PHASE_OPENING_TARGET');
  static const ContinuationPhase CONTINUATION_PHASE_DISPATCHING =
      ContinuationPhase._(
          3, _omitEnumNames ? '' : 'CONTINUATION_PHASE_DISPATCHING');
  static const ContinuationPhase CONTINUATION_PHASE_COMMITTED =
      ContinuationPhase._(
          4, _omitEnumNames ? '' : 'CONTINUATION_PHASE_COMMITTED');
  static const ContinuationPhase CONTINUATION_PHASE_FAILED =
      ContinuationPhase._(5, _omitEnumNames ? '' : 'CONTINUATION_PHASE_FAILED');
  static const ContinuationPhase CONTINUATION_PHASE_CANCELLED =
      ContinuationPhase._(
          6, _omitEnumNames ? '' : 'CONTINUATION_PHASE_CANCELLED');
  static const ContinuationPhase CONTINUATION_PHASE_RECONCILE_REQUIRED =
      ContinuationPhase._(
          7, _omitEnumNames ? '' : 'CONTINUATION_PHASE_RECONCILE_REQUIRED');

  static const $core.List<ContinuationPhase> values = <ContinuationPhase>[
    CONTINUATION_PHASE_UNSPECIFIED,
    CONTINUATION_PHASE_PREPARING,
    CONTINUATION_PHASE_OPENING_TARGET,
    CONTINUATION_PHASE_DISPATCHING,
    CONTINUATION_PHASE_COMMITTED,
    CONTINUATION_PHASE_FAILED,
    CONTINUATION_PHASE_CANCELLED,
    CONTINUATION_PHASE_RECONCILE_REQUIRED,
  ];

  static final $core.List<ContinuationPhase?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static ContinuationPhase? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContinuationPhase._(super.value, super.name);
}

class ContinuationErrorCode extends $pb.ProtobufEnum {
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_UNSPECIFIED =
      ContinuationErrorCode._(
          0, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_UNSPECIFIED');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_SESSION_BUSY =
      ContinuationErrorCode._(
          1, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_SESSION_BUSY');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_QUEUE_NON_EMPTY =
      ContinuationErrorCode._(
          2, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_QUEUE_NON_EMPTY');
  static const ContinuationErrorCode
      CONTINUATION_ERROR_CODE_CONTROL_MODE_BLOCKED = ContinuationErrorCode._(3,
          _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_CONTROL_MODE_BLOCKED');
  static const ContinuationErrorCode
      CONTINUATION_ERROR_CODE_UNSUPPORTED_DRIVER = ContinuationErrorCode._(4,
          _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_UNSUPPORTED_DRIVER');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_AUTH_REQUIRED =
      ContinuationErrorCode._(
          5, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_AUTH_REQUIRED');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_MODEL_UNAVAILABLE =
      ContinuationErrorCode._(
          6, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_MODEL_UNAVAILABLE');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_BUDGET_EXCEEDED =
      ContinuationErrorCode._(
          7, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_BUDGET_EXCEEDED');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_HISTORY_DRIFT =
      ContinuationErrorCode._(
          8, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_HISTORY_DRIFT');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_PREVIEW_EXPIRED =
      ContinuationErrorCode._(
          9, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_PREVIEW_EXPIRED');
  static const ContinuationErrorCode
      CONTINUATION_ERROR_CODE_SUMMARY_UNCONFIGURED = ContinuationErrorCode._(10,
          _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_SUMMARY_UNCONFIGURED');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_SUMMARY_DRIFT =
      ContinuationErrorCode._(
          11, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_SUMMARY_DRIFT');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_SUMMARY_FAILED =
      ContinuationErrorCode._(
          12, _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_SUMMARY_FAILED');
  static const ContinuationErrorCode CONTINUATION_ERROR_CODE_RECONCILE_PENDING =
      ContinuationErrorCode._(13,
          _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_RECONCILE_PENDING');
  static const ContinuationErrorCode
      CONTINUATION_ERROR_CODE_IDEMPOTENCY_CONFLICT = ContinuationErrorCode._(14,
          _omitEnumNames ? '' : 'CONTINUATION_ERROR_CODE_IDEMPOTENCY_CONFLICT');

  static const $core.List<ContinuationErrorCode> values =
      <ContinuationErrorCode>[
    CONTINUATION_ERROR_CODE_UNSPECIFIED,
    CONTINUATION_ERROR_CODE_SESSION_BUSY,
    CONTINUATION_ERROR_CODE_QUEUE_NON_EMPTY,
    CONTINUATION_ERROR_CODE_CONTROL_MODE_BLOCKED,
    CONTINUATION_ERROR_CODE_UNSUPPORTED_DRIVER,
    CONTINUATION_ERROR_CODE_AUTH_REQUIRED,
    CONTINUATION_ERROR_CODE_MODEL_UNAVAILABLE,
    CONTINUATION_ERROR_CODE_BUDGET_EXCEEDED,
    CONTINUATION_ERROR_CODE_HISTORY_DRIFT,
    CONTINUATION_ERROR_CODE_PREVIEW_EXPIRED,
    CONTINUATION_ERROR_CODE_SUMMARY_UNCONFIGURED,
    CONTINUATION_ERROR_CODE_SUMMARY_DRIFT,
    CONTINUATION_ERROR_CODE_SUMMARY_FAILED,
    CONTINUATION_ERROR_CODE_RECONCILE_PENDING,
    CONTINUATION_ERROR_CODE_IDEMPOTENCY_CONFLICT,
  ];

  static final $core.List<ContinuationErrorCode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 14);
  static ContinuationErrorCode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContinuationErrorCode._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
