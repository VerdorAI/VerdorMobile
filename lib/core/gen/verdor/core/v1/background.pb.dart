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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'background.pbenum.dart';
import 'common.pbenum.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'background.pbenum.dart';

class TaskCapabilities extends $pb.GeneratedMessage {
  factory TaskCapabilities({
    $core.bool? canWriteInput,
    $core.bool? canResizeViewport,
    $core.bool? canStopDirectly,
    $core.bool? canRequestAgentStop,
  }) {
    final result = TaskCapabilities._();
    if (canWriteInput != null) result.canWriteInput = canWriteInput;
    if (canResizeViewport != null) result.canResizeViewport = canResizeViewport;
    if (canStopDirectly != null) result.canStopDirectly = canStopDirectly;
    if (canRequestAgentStop != null)
      result.canRequestAgentStop = canRequestAgentStop;
    return result;
  }

  TaskCapabilities._();

  factory TaskCapabilities.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskCapabilities()..mergeFromBuffer(data, registry);
  factory TaskCapabilities.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskCapabilities()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskCapabilities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TaskCapabilities.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'canWriteInput')
    ..aOB(2, _omitFieldNames ? '' : 'canResizeViewport')
    ..aOB(3, _omitFieldNames ? '' : 'canStopDirectly')
    ..aOB(4, _omitFieldNames ? '' : 'canRequestAgentStop')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskCapabilities clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskCapabilities copyWith(void Function(TaskCapabilities) updates) =>
      super.copyWith((message) => updates(message as TaskCapabilities))
          as TaskCapabilities;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskCapabilities() / TaskCapabilities.new instead')
  static TaskCapabilities create() => TaskCapabilities._();
  static $pb.GeneratedMessage $_createMessage() => TaskCapabilities._();
  @$core.override
  TaskCapabilities createEmptyInstance() => TaskCapabilities._();
  @$core.pragma('dart2js:noInline')
  static TaskCapabilities getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskCapabilities>(
          TaskCapabilities.$_createMessage);
  static TaskCapabilities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get canWriteInput => $_getBF(0);
  @$pb.TagNumber(1)
  set canWriteInput($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCanWriteInput() => $_has(0);
  @$pb.TagNumber(1)
  void clearCanWriteInput() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get canResizeViewport => $_getBF(1);
  @$pb.TagNumber(2)
  set canResizeViewport($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCanResizeViewport() => $_has(1);
  @$pb.TagNumber(2)
  void clearCanResizeViewport() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get canStopDirectly => $_getBF(2);
  @$pb.TagNumber(3)
  set canStopDirectly($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCanStopDirectly() => $_has(2);
  @$pb.TagNumber(3)
  void clearCanStopDirectly() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get canRequestAgentStop => $_getBF(3);
  @$pb.TagNumber(4)
  set canRequestAgentStop($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCanRequestAgentStop() => $_has(3);
  @$pb.TagNumber(4)
  void clearCanRequestAgentStop() => $_clearField(4);
}

class TaskScheduleMeta extends $pb.GeneratedMessage {
  factory TaskScheduleMeta({
    $core.String? kind,
    $core.String? expression,
    $core.String? timezone,
    $core.String? promptSummary,
    $core.bool? recurring,
    $core.bool? durable,
    $fixnum.Int64? nextFireUnixMs,
    $core.int? fireCount,
    $core.int? maxIterations,
    $core.String? automationId,
  }) {
    final result = TaskScheduleMeta._();
    if (kind != null) result.kind = kind;
    if (expression != null) result.expression = expression;
    if (timezone != null) result.timezone = timezone;
    if (promptSummary != null) result.promptSummary = promptSummary;
    if (recurring != null) result.recurring = recurring;
    if (durable != null) result.durable = durable;
    if (nextFireUnixMs != null) result.nextFireUnixMs = nextFireUnixMs;
    if (fireCount != null) result.fireCount = fireCount;
    if (maxIterations != null) result.maxIterations = maxIterations;
    if (automationId != null) result.automationId = automationId;
    return result;
  }

  TaskScheduleMeta._();

  factory TaskScheduleMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskScheduleMeta()..mergeFromBuffer(data, registry);
  factory TaskScheduleMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskScheduleMeta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskScheduleMeta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TaskScheduleMeta.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'expression')
    ..aOS(3, _omitFieldNames ? '' : 'timezone')
    ..aOS(4, _omitFieldNames ? '' : 'promptSummary')
    ..aOB(5, _omitFieldNames ? '' : 'recurring')
    ..aOB(6, _omitFieldNames ? '' : 'durable')
    ..aInt64(7, _omitFieldNames ? '' : 'nextFireUnixMs')
    ..aI(8, _omitFieldNames ? '' : 'fireCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'maxIterations',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(10, _omitFieldNames ? '' : 'automationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskScheduleMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskScheduleMeta copyWith(void Function(TaskScheduleMeta) updates) =>
      super.copyWith((message) => updates(message as TaskScheduleMeta))
          as TaskScheduleMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskScheduleMeta() / TaskScheduleMeta.new instead')
  static TaskScheduleMeta create() => TaskScheduleMeta._();
  static $pb.GeneratedMessage $_createMessage() => TaskScheduleMeta._();
  @$core.override
  TaskScheduleMeta createEmptyInstance() => TaskScheduleMeta._();
  @$core.pragma('dart2js:noInline')
  static TaskScheduleMeta getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskScheduleMeta>(
          TaskScheduleMeta.$_createMessage);
  static TaskScheduleMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get kind => $_getSZ(0);
  @$pb.TagNumber(1)
  set kind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get expression => $_getSZ(1);
  @$pb.TagNumber(2)
  set expression($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpression() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpression() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get timezone => $_getSZ(2);
  @$pb.TagNumber(3)
  set timezone($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimezone() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimezone() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get promptSummary => $_getSZ(3);
  @$pb.TagNumber(4)
  set promptSummary($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPromptSummary() => $_has(3);
  @$pb.TagNumber(4)
  void clearPromptSummary() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get recurring => $_getBF(4);
  @$pb.TagNumber(5)
  set recurring($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRecurring() => $_has(4);
  @$pb.TagNumber(5)
  void clearRecurring() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get durable => $_getBF(5);
  @$pb.TagNumber(6)
  set durable($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDurable() => $_has(5);
  @$pb.TagNumber(6)
  void clearDurable() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get nextFireUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set nextFireUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNextFireUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearNextFireUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get fireCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set fireCount($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFireCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearFireCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get maxIterations => $_getIZ(8);
  @$pb.TagNumber(9)
  set maxIterations($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaxIterations() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaxIterations() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get automationId => $_getSZ(9);
  @$pb.TagNumber(10)
  set automationId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAutomationId() => $_has(9);
  @$pb.TagNumber(10)
  void clearAutomationId() => $_clearField(10);
}

class TaskTimelineEvent extends $pb.GeneratedMessage {
  factory TaskTimelineEvent({
    $core.String? eventId,
    $core.String? kind,
    $core.String? summary,
    $core.String? detail,
    $core.String? linkedSessionId,
    $fixnum.Int64? timestampUnixMs,
  }) {
    final result = TaskTimelineEvent._();
    if (eventId != null) result.eventId = eventId;
    if (kind != null) result.kind = kind;
    if (summary != null) result.summary = summary;
    if (detail != null) result.detail = detail;
    if (linkedSessionId != null) result.linkedSessionId = linkedSessionId;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    return result;
  }

  TaskTimelineEvent._();

  factory TaskTimelineEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskTimelineEvent()..mergeFromBuffer(data, registry);
  factory TaskTimelineEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskTimelineEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskTimelineEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TaskTimelineEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'summary')
    ..aOS(4, _omitFieldNames ? '' : 'detail')
    ..aOS(5, _omitFieldNames ? '' : 'linkedSessionId')
    ..aInt64(6, _omitFieldNames ? '' : 'timestampUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskTimelineEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskTimelineEvent copyWith(void Function(TaskTimelineEvent) updates) =>
      super.copyWith((message) => updates(message as TaskTimelineEvent))
          as TaskTimelineEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskTimelineEvent() / TaskTimelineEvent.new instead')
  static TaskTimelineEvent create() => TaskTimelineEvent._();
  static $pb.GeneratedMessage $_createMessage() => TaskTimelineEvent._();
  @$core.override
  TaskTimelineEvent createEmptyInstance() => TaskTimelineEvent._();
  @$core.pragma('dart2js:noInline')
  static TaskTimelineEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskTimelineEvent>(
          TaskTimelineEvent.$_createMessage);
  static TaskTimelineEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get summary => $_getSZ(2);
  @$pb.TagNumber(3)
  set summary($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSummary() => $_has(2);
  @$pb.TagNumber(3)
  void clearSummary() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get detail => $_getSZ(3);
  @$pb.TagNumber(4)
  set detail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDetail() => $_has(3);
  @$pb.TagNumber(4)
  void clearDetail() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get linkedSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set linkedSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLinkedSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearLinkedSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get timestampUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimestampUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimestampUnixMs() => $_clearField(6);
}

class BackgroundTaskSummary extends $pb.GeneratedMessage {
  factory BackgroundTaskSummary({
    $core.String? taskId,
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $1.TaskScope? scope,
    $1.TaskStatus? status,
    $core.String? title,
    $core.String? kind,
    $core.String? command,
    $core.int? cols,
    $core.int? rows,
    $core.int? exitCode,
    $core.String? viewportOwnerClientId,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    TaskCategory? category,
    TaskLogFormat? logFormat,
    TaskCapabilities? capabilities,
    $core.String? sourceEngine,
    $core.String? externalTaskId,
    $core.String? toolCallId,
    $core.String? subagentId,
    $core.String? detectedLocalUrl,
    TaskScheduleMeta? scheduleMeta,
    $core.bool? hasExitCode_24,
    $core.bool? logTruncated,
    $fixnum.Int64? logSizeBytes,
    $fixnum.Int64? finishedUnixMs,
    $core.String? statusReason,
    $core.String? workingDir,
    QuickShellSource? quickShellSource,
    $core.bool? transcriptAvailable,
    $fixnum.Int64? transcriptSizeBytes,
    $core.int? transcriptTotalLines,
    $core.String? sourceMessageId,
    $core.int? sourceBlockIndex,
  }) {
    final result = BackgroundTaskSummary._();
    if (taskId != null) result.taskId = taskId;
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (scope != null) result.scope = scope;
    if (status != null) result.status = status;
    if (title != null) result.title = title;
    if (kind != null) result.kind = kind;
    if (command != null) result.command = command;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (exitCode != null) result.exitCode = exitCode;
    if (viewportOwnerClientId != null)
      result.viewportOwnerClientId = viewportOwnerClientId;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (category != null) result.category = category;
    if (logFormat != null) result.logFormat = logFormat;
    if (capabilities != null) result.capabilities = capabilities;
    if (sourceEngine != null) result.sourceEngine = sourceEngine;
    if (externalTaskId != null) result.externalTaskId = externalTaskId;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (subagentId != null) result.subagentId = subagentId;
    if (detectedLocalUrl != null) result.detectedLocalUrl = detectedLocalUrl;
    if (scheduleMeta != null) result.scheduleMeta = scheduleMeta;
    if (hasExitCode_24 != null) result.hasExitCode_24 = hasExitCode_24;
    if (logTruncated != null) result.logTruncated = logTruncated;
    if (logSizeBytes != null) result.logSizeBytes = logSizeBytes;
    if (finishedUnixMs != null) result.finishedUnixMs = finishedUnixMs;
    if (statusReason != null) result.statusReason = statusReason;
    if (workingDir != null) result.workingDir = workingDir;
    if (quickShellSource != null) result.quickShellSource = quickShellSource;
    if (transcriptAvailable != null)
      result.transcriptAvailable = transcriptAvailable;
    if (transcriptSizeBytes != null)
      result.transcriptSizeBytes = transcriptSizeBytes;
    if (transcriptTotalLines != null)
      result.transcriptTotalLines = transcriptTotalLines;
    if (sourceMessageId != null) result.sourceMessageId = sourceMessageId;
    if (sourceBlockIndex != null) result.sourceBlockIndex = sourceBlockIndex;
    return result;
  }

  BackgroundTaskSummary._();

  factory BackgroundTaskSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskSummary()..mergeFromBuffer(data, registry);
  factory BackgroundTaskSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundTaskSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.TaskScope>(4, _omitFieldNames ? '' : 'scope',
        enumValues: $1.TaskScope.values)
    ..aE<$1.TaskStatus>(5, _omitFieldNames ? '' : 'status',
        enumValues: $1.TaskStatus.values)
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..aOS(7, _omitFieldNames ? '' : 'kind')
    ..aOS(8, _omitFieldNames ? '' : 'command')
    ..aI(9, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'exitCode')
    ..aOS(12, _omitFieldNames ? '' : 'viewportOwnerClientId')
    ..aInt64(13, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(14, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aE<TaskCategory>(15, _omitFieldNames ? '' : 'category',
        enumValues: TaskCategory.values)
    ..aE<TaskLogFormat>(16, _omitFieldNames ? '' : 'logFormat',
        enumValues: TaskLogFormat.values)
    ..aOM<TaskCapabilities>(17, _omitFieldNames ? '' : 'capabilities',
        subBuilder: TaskCapabilities.$_createMessage)
    ..aOS(18, _omitFieldNames ? '' : 'sourceEngine')
    ..aOS(19, _omitFieldNames ? '' : 'externalTaskId')
    ..aOS(20, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(21, _omitFieldNames ? '' : 'subagentId')
    ..aOS(22, _omitFieldNames ? '' : 'detectedLocalUrl')
    ..aOM<TaskScheduleMeta>(23, _omitFieldNames ? '' : 'scheduleMeta',
        subBuilder: TaskScheduleMeta.$_createMessage)
    ..aOB(24, _omitFieldNames ? '' : 'hasExitCode')
    ..aOB(25, _omitFieldNames ? '' : 'logTruncated')
    ..a<$fixnum.Int64>(
        26, _omitFieldNames ? '' : 'logSizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(27, _omitFieldNames ? '' : 'finishedUnixMs')
    ..aOS(28, _omitFieldNames ? '' : 'statusReason')
    ..aOS(29, _omitFieldNames ? '' : 'workingDir')
    ..aE<QuickShellSource>(30, _omitFieldNames ? '' : 'quickShellSource',
        enumValues: QuickShellSource.values)
    ..aOB(31, _omitFieldNames ? '' : 'transcriptAvailable')
    ..a<$fixnum.Int64>(
        32, _omitFieldNames ? '' : 'transcriptSizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(33, _omitFieldNames ? '' : 'transcriptTotalLines',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(34, _omitFieldNames ? '' : 'sourceMessageId')
    ..aI(35, _omitFieldNames ? '' : 'sourceBlockIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskSummary copyWith(
          void Function(BackgroundTaskSummary) updates) =>
      super.copyWith((message) => updates(message as BackgroundTaskSummary))
          as BackgroundTaskSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundTaskSummary() / BackgroundTaskSummary.new instead')
  static BackgroundTaskSummary create() => BackgroundTaskSummary._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundTaskSummary._();
  @$core.override
  BackgroundTaskSummary createEmptyInstance() => BackgroundTaskSummary._();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskSummary>(
          BackgroundTaskSummary.$_createMessage);
  static BackgroundTaskSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.TaskScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope($1.TaskScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.TaskStatus get status => $_getN(4);
  @$pb.TagNumber(5)
  set status($1.TaskStatus value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get kind => $_getSZ(6);
  @$pb.TagNumber(7)
  set kind($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get command => $_getSZ(7);
  @$pb.TagNumber(8)
  set command($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCommand() => $_has(7);
  @$pb.TagNumber(8)
  void clearCommand() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get cols => $_getIZ(8);
  @$pb.TagNumber(9)
  set cols($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCols() => $_has(8);
  @$pb.TagNumber(9)
  void clearCols() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get rows => $_getIZ(9);
  @$pb.TagNumber(10)
  set rows($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasRows() => $_has(9);
  @$pb.TagNumber(10)
  void clearRows() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get exitCode => $_getIZ(10);
  @$pb.TagNumber(11)
  set exitCode($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasExitCode() => $_has(10);
  @$pb.TagNumber(11)
  void clearExitCode() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get viewportOwnerClientId => $_getSZ(11);
  @$pb.TagNumber(12)
  set viewportOwnerClientId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasViewportOwnerClientId() => $_has(11);
  @$pb.TagNumber(12)
  void clearViewportOwnerClientId() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get createdUnixMs => $_getI64(12);
  @$pb.TagNumber(13)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedUnixMs() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedUnixMs() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get updatedUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdatedUnixMs() => $_clearField(14);

  @$pb.TagNumber(15)
  TaskCategory get category => $_getN(14);
  @$pb.TagNumber(15)
  set category(TaskCategory value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasCategory() => $_has(14);
  @$pb.TagNumber(15)
  void clearCategory() => $_clearField(15);

  @$pb.TagNumber(16)
  TaskLogFormat get logFormat => $_getN(15);
  @$pb.TagNumber(16)
  set logFormat(TaskLogFormat value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasLogFormat() => $_has(15);
  @$pb.TagNumber(16)
  void clearLogFormat() => $_clearField(16);

  @$pb.TagNumber(17)
  TaskCapabilities get capabilities => $_getN(16);
  @$pb.TagNumber(17)
  set capabilities(TaskCapabilities value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasCapabilities() => $_has(16);
  @$pb.TagNumber(17)
  void clearCapabilities() => $_clearField(17);
  @$pb.TagNumber(17)
  TaskCapabilities ensureCapabilities() => $_ensure(16);

  @$pb.TagNumber(18)
  $core.String get sourceEngine => $_getSZ(17);
  @$pb.TagNumber(18)
  set sourceEngine($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasSourceEngine() => $_has(17);
  @$pb.TagNumber(18)
  void clearSourceEngine() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get externalTaskId => $_getSZ(18);
  @$pb.TagNumber(19)
  set externalTaskId($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasExternalTaskId() => $_has(18);
  @$pb.TagNumber(19)
  void clearExternalTaskId() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get toolCallId => $_getSZ(19);
  @$pb.TagNumber(20)
  set toolCallId($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasToolCallId() => $_has(19);
  @$pb.TagNumber(20)
  void clearToolCallId() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get subagentId => $_getSZ(20);
  @$pb.TagNumber(21)
  set subagentId($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasSubagentId() => $_has(20);
  @$pb.TagNumber(21)
  void clearSubagentId() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get detectedLocalUrl => $_getSZ(21);
  @$pb.TagNumber(22)
  set detectedLocalUrl($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasDetectedLocalUrl() => $_has(21);
  @$pb.TagNumber(22)
  void clearDetectedLocalUrl() => $_clearField(22);

  @$pb.TagNumber(23)
  TaskScheduleMeta get scheduleMeta => $_getN(22);
  @$pb.TagNumber(23)
  set scheduleMeta(TaskScheduleMeta value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasScheduleMeta() => $_has(22);
  @$pb.TagNumber(23)
  void clearScheduleMeta() => $_clearField(23);
  @$pb.TagNumber(23)
  TaskScheduleMeta ensureScheduleMeta() => $_ensure(22);

  @$pb.TagNumber(24)
  $core.bool get hasExitCode_24 => $_getBF(23);
  @$pb.TagNumber(24)
  set hasExitCode_24($core.bool value) => $_setBool(23, value);
  @$pb.TagNumber(24)
  $core.bool hasHasExitCode_24() => $_has(23);
  @$pb.TagNumber(24)
  void clearHasExitCode_24() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.bool get logTruncated => $_getBF(24);
  @$pb.TagNumber(25)
  set logTruncated($core.bool value) => $_setBool(24, value);
  @$pb.TagNumber(25)
  $core.bool hasLogTruncated() => $_has(24);
  @$pb.TagNumber(25)
  void clearLogTruncated() => $_clearField(25);

  @$pb.TagNumber(26)
  $fixnum.Int64 get logSizeBytes => $_getI64(25);
  @$pb.TagNumber(26)
  set logSizeBytes($fixnum.Int64 value) => $_setInt64(25, value);
  @$pb.TagNumber(26)
  $core.bool hasLogSizeBytes() => $_has(25);
  @$pb.TagNumber(26)
  void clearLogSizeBytes() => $_clearField(26);

  @$pb.TagNumber(27)
  $fixnum.Int64 get finishedUnixMs => $_getI64(26);
  @$pb.TagNumber(27)
  set finishedUnixMs($fixnum.Int64 value) => $_setInt64(26, value);
  @$pb.TagNumber(27)
  $core.bool hasFinishedUnixMs() => $_has(26);
  @$pb.TagNumber(27)
  void clearFinishedUnixMs() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.String get statusReason => $_getSZ(27);
  @$pb.TagNumber(28)
  set statusReason($core.String value) => $_setString(27, value);
  @$pb.TagNumber(28)
  $core.bool hasStatusReason() => $_has(27);
  @$pb.TagNumber(28)
  void clearStatusReason() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.String get workingDir => $_getSZ(28);
  @$pb.TagNumber(29)
  set workingDir($core.String value) => $_setString(28, value);
  @$pb.TagNumber(29)
  $core.bool hasWorkingDir() => $_has(28);
  @$pb.TagNumber(29)
  void clearWorkingDir() => $_clearField(29);

  @$pb.TagNumber(30)
  QuickShellSource get quickShellSource => $_getN(29);
  @$pb.TagNumber(30)
  set quickShellSource(QuickShellSource value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasQuickShellSource() => $_has(29);
  @$pb.TagNumber(30)
  void clearQuickShellSource() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.bool get transcriptAvailable => $_getBF(30);
  @$pb.TagNumber(31)
  set transcriptAvailable($core.bool value) => $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasTranscriptAvailable() => $_has(30);
  @$pb.TagNumber(31)
  void clearTranscriptAvailable() => $_clearField(31);

  @$pb.TagNumber(32)
  $fixnum.Int64 get transcriptSizeBytes => $_getI64(31);
  @$pb.TagNumber(32)
  set transcriptSizeBytes($fixnum.Int64 value) => $_setInt64(31, value);
  @$pb.TagNumber(32)
  $core.bool hasTranscriptSizeBytes() => $_has(31);
  @$pb.TagNumber(32)
  void clearTranscriptSizeBytes() => $_clearField(32);

  @$pb.TagNumber(33)
  $core.int get transcriptTotalLines => $_getIZ(32);
  @$pb.TagNumber(33)
  set transcriptTotalLines($core.int value) => $_setUnsignedInt32(32, value);
  @$pb.TagNumber(33)
  $core.bool hasTranscriptTotalLines() => $_has(32);
  @$pb.TagNumber(33)
  void clearTranscriptTotalLines() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.String get sourceMessageId => $_getSZ(33);
  @$pb.TagNumber(34)
  set sourceMessageId($core.String value) => $_setString(33, value);
  @$pb.TagNumber(34)
  $core.bool hasSourceMessageId() => $_has(33);
  @$pb.TagNumber(34)
  void clearSourceMessageId() => $_clearField(34);

  @$pb.TagNumber(35)
  $core.int get sourceBlockIndex => $_getIZ(34);
  @$pb.TagNumber(35)
  set sourceBlockIndex($core.int value) => $_setUnsignedInt32(34, value);
  @$pb.TagNumber(35)
  $core.bool hasSourceBlockIndex() => $_has(34);
  @$pb.TagNumber(35)
  void clearSourceBlockIndex() => $_clearField(35);
}

class CreateUserTerminalRequest extends $pb.GeneratedMessage {
  factory CreateUserTerminalRequest({
    $core.String? workspaceRoot,
    $core.String? shell,
    $core.int? cols,
    $core.int? rows,
    $core.String? title,
  }) {
    final result = CreateUserTerminalRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (shell != null) result.shell = shell;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (title != null) result.title = title;
    return result;
  }

  CreateUserTerminalRequest._();

  factory CreateUserTerminalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalRequest()..mergeFromBuffer(data, registry);
  factory CreateUserTerminalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateUserTerminalRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateUserTerminalRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'shell')
    ..aI(3, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalRequest copyWith(
          void Function(CreateUserTerminalRequest) updates) =>
      super.copyWith((message) => updates(message as CreateUserTerminalRequest))
          as CreateUserTerminalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateUserTerminalRequest() / CreateUserTerminalRequest.new instead')
  static CreateUserTerminalRequest create() => CreateUserTerminalRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateUserTerminalRequest._();
  @$core.override
  CreateUserTerminalRequest createEmptyInstance() =>
      CreateUserTerminalRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateUserTerminalRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUserTerminalRequest>(
          CreateUserTerminalRequest.$_createMessage);
  static CreateUserTerminalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shell => $_getSZ(1);
  @$pb.TagNumber(2)
  set shell($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShell() => $_has(1);
  @$pb.TagNumber(2)
  void clearShell() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get cols => $_getIZ(2);
  @$pb.TagNumber(3)
  set cols($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCols() => $_has(2);
  @$pb.TagNumber(3)
  void clearCols() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get rows => $_getIZ(3);
  @$pb.TagNumber(4)
  set rows($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRows() => $_has(3);
  @$pb.TagNumber(4)
  void clearRows() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);
}

class CreateUserTerminalResponse extends $pb.GeneratedMessage {
  factory CreateUserTerminalResponse({
    BackgroundTaskSummary? task,
  }) {
    final result = CreateUserTerminalResponse._();
    if (task != null) result.task = task;
    return result;
  }

  CreateUserTerminalResponse._();

  factory CreateUserTerminalResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalResponse()..mergeFromBuffer(data, registry);
  factory CreateUserTerminalResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateUserTerminalResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateUserTerminalResponse.$_createMessage)
    ..aOM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalResponse copyWith(
          void Function(CreateUserTerminalResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateUserTerminalResponse))
          as CreateUserTerminalResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateUserTerminalResponse() / CreateUserTerminalResponse.new instead')
  static CreateUserTerminalResponse create() => CreateUserTerminalResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateUserTerminalResponse._();
  @$core.override
  CreateUserTerminalResponse createEmptyInstance() =>
      CreateUserTerminalResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateUserTerminalResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUserTerminalResponse>(
          CreateUserTerminalResponse.$_createMessage);
  static CreateUserTerminalResponse? _defaultInstance;

  @$pb.TagNumber(1)
  BackgroundTaskSummary get task => $_getN(0);
  @$pb.TagNumber(1)
  set task(BackgroundTaskSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTask() => $_has(0);
  @$pb.TagNumber(1)
  void clearTask() => $_clearField(1);
  @$pb.TagNumber(1)
  BackgroundTaskSummary ensureTask() => $_ensure(0);
}

class ListBackgroundTasksRequest extends $pb.GeneratedMessage {
  factory ListBackgroundTasksRequest({
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $1.TaskScope? scope,
    $core.bool? includeHistorical,
    $core.bool? includeAutomations,
  }) {
    final result = ListBackgroundTasksRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (scope != null) result.scope = scope;
    if (includeHistorical != null) result.includeHistorical = includeHistorical;
    if (includeAutomations != null)
      result.includeAutomations = includeAutomations;
    return result;
  }

  ListBackgroundTasksRequest._();

  factory ListBackgroundTasksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksRequest()..mergeFromBuffer(data, registry);
  factory ListBackgroundTasksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBackgroundTasksRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListBackgroundTasksRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.TaskScope>(3, _omitFieldNames ? '' : 'scope',
        enumValues: $1.TaskScope.values)
    ..aOB(4, _omitFieldNames ? '' : 'includeHistorical')
    ..aOB(5, _omitFieldNames ? '' : 'includeAutomations')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksRequest copyWith(
          void Function(ListBackgroundTasksRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListBackgroundTasksRequest))
          as ListBackgroundTasksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListBackgroundTasksRequest() / ListBackgroundTasksRequest.new instead')
  static ListBackgroundTasksRequest create() => ListBackgroundTasksRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListBackgroundTasksRequest._();
  @$core.override
  ListBackgroundTasksRequest createEmptyInstance() =>
      ListBackgroundTasksRequest._();
  @$core.pragma('dart2js:noInline')
  static ListBackgroundTasksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBackgroundTasksRequest>(
          ListBackgroundTasksRequest.$_createMessage);
  static ListBackgroundTasksRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.TaskScope get scope => $_getN(2);
  @$pb.TagNumber(3)
  set scope($1.TaskScope value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get includeHistorical => $_getBF(3);
  @$pb.TagNumber(4)
  set includeHistorical($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeHistorical() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeHistorical() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get includeAutomations => $_getBF(4);
  @$pb.TagNumber(5)
  set includeAutomations($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIncludeAutomations() => $_has(4);
  @$pb.TagNumber(5)
  void clearIncludeAutomations() => $_clearField(5);
}

class ListBackgroundTasksResponse extends $pb.GeneratedMessage {
  factory ListBackgroundTasksResponse({
    $core.Iterable<BackgroundTaskSummary>? tasks,
  }) {
    final result = ListBackgroundTasksResponse._();
    if (tasks != null) result.tasks.addAll(tasks);
    return result;
  }

  ListBackgroundTasksResponse._();

  factory ListBackgroundTasksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksResponse()..mergeFromBuffer(data, registry);
  factory ListBackgroundTasksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBackgroundTasksResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListBackgroundTasksResponse.$_createMessage)
    ..pPM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'tasks',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksResponse copyWith(
          void Function(ListBackgroundTasksResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListBackgroundTasksResponse))
          as ListBackgroundTasksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListBackgroundTasksResponse() / ListBackgroundTasksResponse.new instead')
  static ListBackgroundTasksResponse create() =>
      ListBackgroundTasksResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListBackgroundTasksResponse._();
  @$core.override
  ListBackgroundTasksResponse createEmptyInstance() =>
      ListBackgroundTasksResponse._();
  @$core.pragma('dart2js:noInline')
  static ListBackgroundTasksResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBackgroundTasksResponse>(
          ListBackgroundTasksResponse.$_createMessage);
  static ListBackgroundTasksResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BackgroundTaskSummary> get tasks => $_getList(0);
}

class WatchBackgroundRequest extends $pb.GeneratedMessage {
  factory WatchBackgroundRequest({
    $core.String? taskId,
    $fixnum.Int64? afterOffset,
  }) {
    final result = WatchBackgroundRequest._();
    if (taskId != null) result.taskId = taskId;
    if (afterOffset != null) result.afterOffset = afterOffset;
    return result;
  }

  WatchBackgroundRequest._();

  factory WatchBackgroundRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchBackgroundRequest()..mergeFromBuffer(data, registry);
  factory WatchBackgroundRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchBackgroundRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchBackgroundRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchBackgroundRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'afterOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchBackgroundRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchBackgroundRequest copyWith(
          void Function(WatchBackgroundRequest) updates) =>
      super.copyWith((message) => updates(message as WatchBackgroundRequest))
          as WatchBackgroundRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchBackgroundRequest() / WatchBackgroundRequest.new instead')
  static WatchBackgroundRequest create() => WatchBackgroundRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchBackgroundRequest._();
  @$core.override
  WatchBackgroundRequest createEmptyInstance() => WatchBackgroundRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchBackgroundRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchBackgroundRequest>(
          WatchBackgroundRequest.$_createMessage);
  static WatchBackgroundRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get afterOffset => $_getI64(1);
  @$pb.TagNumber(2)
  set afterOffset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAfterOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearAfterOffset() => $_clearField(2);
}

enum BackgroundServerFrame_Event {
  ptyOutput,
  ptyResized,
  taskStateChanged,
  viewportOwnerChanged,
  heartbeat,
  taskTimelineEvent,
  notSet
}

class BackgroundServerFrame extends $pb.GeneratedMessage {
  factory BackgroundServerFrame({
    $core.String? taskId,
    $fixnum.Int64? offset,
    $fixnum.Int64? timestampUnixMs,
    PtyOutputEvent? ptyOutput,
    PtyResizedEvent? ptyResized,
    TaskStateChangedEvent? taskStateChanged,
    ViewportOwnerChangedEvent? viewportOwnerChanged,
    BackgroundHeartbeatEvent? heartbeat,
    TaskTimelineEvent? taskTimelineEvent,
  }) {
    final result = BackgroundServerFrame._();
    if (taskId != null) result.taskId = taskId;
    if (offset != null) result.offset = offset;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (ptyOutput != null) result.ptyOutput = ptyOutput;
    if (ptyResized != null) result.ptyResized = ptyResized;
    if (taskStateChanged != null) result.taskStateChanged = taskStateChanged;
    if (viewportOwnerChanged != null)
      result.viewportOwnerChanged = viewportOwnerChanged;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (taskTimelineEvent != null) result.taskTimelineEvent = taskTimelineEvent;
    return result;
  }

  BackgroundServerFrame._();

  factory BackgroundServerFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundServerFrame()..mergeFromBuffer(data, registry);
  factory BackgroundServerFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundServerFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BackgroundServerFrame_Event>
      _BackgroundServerFrame_EventByTag = {
    10: BackgroundServerFrame_Event.ptyOutput,
    11: BackgroundServerFrame_Event.ptyResized,
    12: BackgroundServerFrame_Event.taskStateChanged,
    13: BackgroundServerFrame_Event.viewportOwnerChanged,
    14: BackgroundServerFrame_Event.heartbeat,
    15: BackgroundServerFrame_Event.taskTimelineEvent,
    0: BackgroundServerFrame_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundServerFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundServerFrame.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14, 15])
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOM<PtyOutputEvent>(10, _omitFieldNames ? '' : 'ptyOutput',
        subBuilder: PtyOutputEvent.$_createMessage)
    ..aOM<PtyResizedEvent>(11, _omitFieldNames ? '' : 'ptyResized',
        subBuilder: PtyResizedEvent.$_createMessage)
    ..aOM<TaskStateChangedEvent>(12, _omitFieldNames ? '' : 'taskStateChanged',
        subBuilder: TaskStateChangedEvent.$_createMessage)
    ..aOM<ViewportOwnerChangedEvent>(
        13, _omitFieldNames ? '' : 'viewportOwnerChanged',
        subBuilder: ViewportOwnerChangedEvent.$_createMessage)
    ..aOM<BackgroundHeartbeatEvent>(14, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: BackgroundHeartbeatEvent.$_createMessage)
    ..aOM<TaskTimelineEvent>(15, _omitFieldNames ? '' : 'taskTimelineEvent',
        subBuilder: TaskTimelineEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundServerFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundServerFrame copyWith(
          void Function(BackgroundServerFrame) updates) =>
      super.copyWith((message) => updates(message as BackgroundServerFrame))
          as BackgroundServerFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundServerFrame() / BackgroundServerFrame.new instead')
  static BackgroundServerFrame create() => BackgroundServerFrame._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundServerFrame._();
  @$core.override
  BackgroundServerFrame createEmptyInstance() => BackgroundServerFrame._();
  @$core.pragma('dart2js:noInline')
  static BackgroundServerFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundServerFrame>(
          BackgroundServerFrame.$_createMessage);
  static BackgroundServerFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  BackgroundServerFrame_Event whichEvent() =>
      _BackgroundServerFrame_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timestampUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimestampUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimestampUnixMs() => $_clearField(3);

  @$pb.TagNumber(10)
  PtyOutputEvent get ptyOutput => $_getN(3);
  @$pb.TagNumber(10)
  set ptyOutput(PtyOutputEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPtyOutput() => $_has(3);
  @$pb.TagNumber(10)
  void clearPtyOutput() => $_clearField(10);
  @$pb.TagNumber(10)
  PtyOutputEvent ensurePtyOutput() => $_ensure(3);

  @$pb.TagNumber(11)
  PtyResizedEvent get ptyResized => $_getN(4);
  @$pb.TagNumber(11)
  set ptyResized(PtyResizedEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasPtyResized() => $_has(4);
  @$pb.TagNumber(11)
  void clearPtyResized() => $_clearField(11);
  @$pb.TagNumber(11)
  PtyResizedEvent ensurePtyResized() => $_ensure(4);

  @$pb.TagNumber(12)
  TaskStateChangedEvent get taskStateChanged => $_getN(5);
  @$pb.TagNumber(12)
  set taskStateChanged(TaskStateChangedEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasTaskStateChanged() => $_has(5);
  @$pb.TagNumber(12)
  void clearTaskStateChanged() => $_clearField(12);
  @$pb.TagNumber(12)
  TaskStateChangedEvent ensureTaskStateChanged() => $_ensure(5);

  @$pb.TagNumber(13)
  ViewportOwnerChangedEvent get viewportOwnerChanged => $_getN(6);
  @$pb.TagNumber(13)
  set viewportOwnerChanged(ViewportOwnerChangedEvent value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasViewportOwnerChanged() => $_has(6);
  @$pb.TagNumber(13)
  void clearViewportOwnerChanged() => $_clearField(13);
  @$pb.TagNumber(13)
  ViewportOwnerChangedEvent ensureViewportOwnerChanged() => $_ensure(6);

  @$pb.TagNumber(14)
  BackgroundHeartbeatEvent get heartbeat => $_getN(7);
  @$pb.TagNumber(14)
  set heartbeat(BackgroundHeartbeatEvent value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasHeartbeat() => $_has(7);
  @$pb.TagNumber(14)
  void clearHeartbeat() => $_clearField(14);
  @$pb.TagNumber(14)
  BackgroundHeartbeatEvent ensureHeartbeat() => $_ensure(7);

  @$pb.TagNumber(15)
  TaskTimelineEvent get taskTimelineEvent => $_getN(8);
  @$pb.TagNumber(15)
  set taskTimelineEvent(TaskTimelineEvent value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasTaskTimelineEvent() => $_has(8);
  @$pb.TagNumber(15)
  void clearTaskTimelineEvent() => $_clearField(15);
  @$pb.TagNumber(15)
  TaskTimelineEvent ensureTaskTimelineEvent() => $_ensure(8);
}

class PtyOutputEvent extends $pb.GeneratedMessage {
  factory PtyOutputEvent({
    $core.List<$core.int>? data,
  }) {
    final result = PtyOutputEvent._();
    if (data != null) result.data = data;
    return result;
  }

  PtyOutputEvent._();

  factory PtyOutputEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyOutputEvent()..mergeFromBuffer(data, registry);
  factory PtyOutputEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyOutputEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PtyOutputEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PtyOutputEvent.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyOutputEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyOutputEvent copyWith(void Function(PtyOutputEvent) updates) =>
      super.copyWith((message) => updates(message as PtyOutputEvent))
          as PtyOutputEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PtyOutputEvent() / PtyOutputEvent.new instead')
  static PtyOutputEvent create() => PtyOutputEvent._();
  static $pb.GeneratedMessage $_createMessage() => PtyOutputEvent._();
  @$core.override
  PtyOutputEvent createEmptyInstance() => PtyOutputEvent._();
  @$core.pragma('dart2js:noInline')
  static PtyOutputEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PtyOutputEvent>(
          PtyOutputEvent.$_createMessage);
  static PtyOutputEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);
}

class PtyResizedEvent extends $pb.GeneratedMessage {
  factory PtyResizedEvent({
    $core.int? cols,
    $core.int? rows,
    $core.String? ownerClientId,
  }) {
    final result = PtyResizedEvent._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (ownerClientId != null) result.ownerClientId = ownerClientId;
    return result;
  }

  PtyResizedEvent._();

  factory PtyResizedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyResizedEvent()..mergeFromBuffer(data, registry);
  factory PtyResizedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyResizedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PtyResizedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PtyResizedEvent.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'ownerClientId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyResizedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyResizedEvent copyWith(void Function(PtyResizedEvent) updates) =>
      super.copyWith((message) => updates(message as PtyResizedEvent))
          as PtyResizedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PtyResizedEvent() / PtyResizedEvent.new instead')
  static PtyResizedEvent create() => PtyResizedEvent._();
  static $pb.GeneratedMessage $_createMessage() => PtyResizedEvent._();
  @$core.override
  PtyResizedEvent createEmptyInstance() => PtyResizedEvent._();
  @$core.pragma('dart2js:noInline')
  static PtyResizedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PtyResizedEvent>(
          PtyResizedEvent.$_createMessage);
  static PtyResizedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ownerClientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set ownerClientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOwnerClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOwnerClientId() => $_clearField(3);
}

class TaskStateChangedEvent extends $pb.GeneratedMessage {
  factory TaskStateChangedEvent({
    $1.TaskStatus? status,
    $core.int? exitCode,
    $core.String? message,
  }) {
    final result = TaskStateChangedEvent._();
    if (status != null) result.status = status;
    if (exitCode != null) result.exitCode = exitCode;
    if (message != null) result.message = message;
    return result;
  }

  TaskStateChangedEvent._();

  factory TaskStateChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStateChangedEvent()..mergeFromBuffer(data, registry);
  factory TaskStateChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStateChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskStateChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TaskStateChangedEvent.$_createMessage)
    ..aE<$1.TaskStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.TaskStatus.values)
    ..aI(2, _omitFieldNames ? '' : 'exitCode')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStateChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStateChangedEvent copyWith(
          void Function(TaskStateChangedEvent) updates) =>
      super.copyWith((message) => updates(message as TaskStateChangedEvent))
          as TaskStateChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TaskStateChangedEvent() / TaskStateChangedEvent.new instead')
  static TaskStateChangedEvent create() => TaskStateChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() => TaskStateChangedEvent._();
  @$core.override
  TaskStateChangedEvent createEmptyInstance() => TaskStateChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static TaskStateChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskStateChangedEvent>(
          TaskStateChangedEvent.$_createMessage);
  static TaskStateChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $1.TaskStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($1.TaskStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get exitCode => $_getIZ(1);
  @$pb.TagNumber(2)
  set exitCode($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExitCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearExitCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class ViewportOwnerChangedEvent extends $pb.GeneratedMessage {
  factory ViewportOwnerChangedEvent({
    $core.String? ownerClientId,
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ViewportOwnerChangedEvent._();
    if (ownerClientId != null) result.ownerClientId = ownerClientId;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ViewportOwnerChangedEvent._();

  factory ViewportOwnerChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViewportOwnerChangedEvent()..mergeFromBuffer(data, registry);
  factory ViewportOwnerChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViewportOwnerChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ViewportOwnerChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ViewportOwnerChangedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ownerClientId')
    ..aI(2, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViewportOwnerChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViewportOwnerChangedEvent copyWith(
          void Function(ViewportOwnerChangedEvent) updates) =>
      super.copyWith((message) => updates(message as ViewportOwnerChangedEvent))
          as ViewportOwnerChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ViewportOwnerChangedEvent() / ViewportOwnerChangedEvent.new instead')
  static ViewportOwnerChangedEvent create() => ViewportOwnerChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ViewportOwnerChangedEvent._();
  @$core.override
  ViewportOwnerChangedEvent createEmptyInstance() =>
      ViewportOwnerChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static ViewportOwnerChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ViewportOwnerChangedEvent>(
          ViewportOwnerChangedEvent.$_createMessage);
  static ViewportOwnerChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ownerClientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set ownerClientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOwnerClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOwnerClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cols => $_getIZ(1);
  @$pb.TagNumber(2)
  set cols($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCols() => $_has(1);
  @$pb.TagNumber(2)
  void clearCols() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rows => $_getIZ(2);
  @$pb.TagNumber(3)
  set rows($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRows() => $_has(2);
  @$pb.TagNumber(3)
  void clearRows() => $_clearField(3);
}

class BackgroundHeartbeatEvent extends $pb.GeneratedMessage {
  factory BackgroundHeartbeatEvent({
    $core.String? daemonEpoch,
    $fixnum.Int64? latestOffset,
  }) {
    final result = BackgroundHeartbeatEvent._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (latestOffset != null) result.latestOffset = latestOffset;
    return result;
  }

  BackgroundHeartbeatEvent._();

  factory BackgroundHeartbeatEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundHeartbeatEvent()..mergeFromBuffer(data, registry);
  factory BackgroundHeartbeatEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundHeartbeatEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundHeartbeatEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundHeartbeatEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'latestOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundHeartbeatEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundHeartbeatEvent copyWith(
          void Function(BackgroundHeartbeatEvent) updates) =>
      super.copyWith((message) => updates(message as BackgroundHeartbeatEvent))
          as BackgroundHeartbeatEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundHeartbeatEvent() / BackgroundHeartbeatEvent.new instead')
  static BackgroundHeartbeatEvent create() => BackgroundHeartbeatEvent._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundHeartbeatEvent._();
  @$core.override
  BackgroundHeartbeatEvent createEmptyInstance() =>
      BackgroundHeartbeatEvent._();
  @$core.pragma('dart2js:noInline')
  static BackgroundHeartbeatEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundHeartbeatEvent>(
          BackgroundHeartbeatEvent.$_createMessage);
  static BackgroundHeartbeatEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latestOffset => $_getI64(1);
  @$pb.TagNumber(2)
  set latestOffset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestOffset() => $_clearField(2);
}

enum ControlBackgroundRequest_Action {
  writePtyInput,
  resizePty,
  claimViewport,
  killTask,
  notSet
}

class ControlBackgroundRequest extends $pb.GeneratedMessage {
  factory ControlBackgroundRequest({
    $core.String? taskId,
    WritePtyInputAction? writePtyInput,
    ResizePtyAction? resizePty,
    ClaimViewportAction? claimViewport,
    KillTaskAction? killTask,
  }) {
    final result = ControlBackgroundRequest._();
    if (taskId != null) result.taskId = taskId;
    if (writePtyInput != null) result.writePtyInput = writePtyInput;
    if (resizePty != null) result.resizePty = resizePty;
    if (claimViewport != null) result.claimViewport = claimViewport;
    if (killTask != null) result.killTask = killTask;
    return result;
  }

  ControlBackgroundRequest._();

  factory ControlBackgroundRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundRequest()..mergeFromBuffer(data, registry);
  factory ControlBackgroundRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ControlBackgroundRequest_Action>
      _ControlBackgroundRequest_ActionByTag = {
    10: ControlBackgroundRequest_Action.writePtyInput,
    11: ControlBackgroundRequest_Action.resizePty,
    12: ControlBackgroundRequest_Action.claimViewport,
    13: ControlBackgroundRequest_Action.killTask,
    0: ControlBackgroundRequest_Action.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlBackgroundRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ControlBackgroundRequest.$_createMessage)
    ..oo(0, [10, 11, 12, 13])
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOM<WritePtyInputAction>(10, _omitFieldNames ? '' : 'writePtyInput',
        subBuilder: WritePtyInputAction.$_createMessage)
    ..aOM<ResizePtyAction>(11, _omitFieldNames ? '' : 'resizePty',
        subBuilder: ResizePtyAction.$_createMessage)
    ..aOM<ClaimViewportAction>(12, _omitFieldNames ? '' : 'claimViewport',
        subBuilder: ClaimViewportAction.$_createMessage)
    ..aOM<KillTaskAction>(13, _omitFieldNames ? '' : 'killTask',
        subBuilder: KillTaskAction.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundRequest copyWith(
          void Function(ControlBackgroundRequest) updates) =>
      super.copyWith((message) => updates(message as ControlBackgroundRequest))
          as ControlBackgroundRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ControlBackgroundRequest() / ControlBackgroundRequest.new instead')
  static ControlBackgroundRequest create() => ControlBackgroundRequest._();
  static $pb.GeneratedMessage $_createMessage() => ControlBackgroundRequest._();
  @$core.override
  ControlBackgroundRequest createEmptyInstance() =>
      ControlBackgroundRequest._();
  @$core.pragma('dart2js:noInline')
  static ControlBackgroundRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ControlBackgroundRequest>(
          ControlBackgroundRequest.$_createMessage);
  static ControlBackgroundRequest? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  ControlBackgroundRequest_Action whichAction() =>
      _ControlBackgroundRequest_ActionByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  void clearAction() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(10)
  WritePtyInputAction get writePtyInput => $_getN(1);
  @$pb.TagNumber(10)
  set writePtyInput(WritePtyInputAction value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasWritePtyInput() => $_has(1);
  @$pb.TagNumber(10)
  void clearWritePtyInput() => $_clearField(10);
  @$pb.TagNumber(10)
  WritePtyInputAction ensureWritePtyInput() => $_ensure(1);

  @$pb.TagNumber(11)
  ResizePtyAction get resizePty => $_getN(2);
  @$pb.TagNumber(11)
  set resizePty(ResizePtyAction value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasResizePty() => $_has(2);
  @$pb.TagNumber(11)
  void clearResizePty() => $_clearField(11);
  @$pb.TagNumber(11)
  ResizePtyAction ensureResizePty() => $_ensure(2);

  @$pb.TagNumber(12)
  ClaimViewportAction get claimViewport => $_getN(3);
  @$pb.TagNumber(12)
  set claimViewport(ClaimViewportAction value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasClaimViewport() => $_has(3);
  @$pb.TagNumber(12)
  void clearClaimViewport() => $_clearField(12);
  @$pb.TagNumber(12)
  ClaimViewportAction ensureClaimViewport() => $_ensure(3);

  @$pb.TagNumber(13)
  KillTaskAction get killTask => $_getN(4);
  @$pb.TagNumber(13)
  set killTask(KillTaskAction value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasKillTask() => $_has(4);
  @$pb.TagNumber(13)
  void clearKillTask() => $_clearField(13);
  @$pb.TagNumber(13)
  KillTaskAction ensureKillTask() => $_ensure(4);
}

class WritePtyInputAction extends $pb.GeneratedMessage {
  factory WritePtyInputAction({
    $core.List<$core.int>? data,
  }) {
    final result = WritePtyInputAction._();
    if (data != null) result.data = data;
    return result;
  }

  WritePtyInputAction._();

  factory WritePtyInputAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WritePtyInputAction()..mergeFromBuffer(data, registry);
  factory WritePtyInputAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WritePtyInputAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WritePtyInputAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WritePtyInputAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritePtyInputAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritePtyInputAction copyWith(void Function(WritePtyInputAction) updates) =>
      super.copyWith((message) => updates(message as WritePtyInputAction))
          as WritePtyInputAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use WritePtyInputAction() / WritePtyInputAction.new instead')
  static WritePtyInputAction create() => WritePtyInputAction._();
  static $pb.GeneratedMessage $_createMessage() => WritePtyInputAction._();
  @$core.override
  WritePtyInputAction createEmptyInstance() => WritePtyInputAction._();
  @$core.pragma('dart2js:noInline')
  static WritePtyInputAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WritePtyInputAction>(
          WritePtyInputAction.$_createMessage);
  static WritePtyInputAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);
}

class ResizePtyAction extends $pb.GeneratedMessage {
  factory ResizePtyAction({
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ResizePtyAction._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ResizePtyAction._();

  factory ResizePtyAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResizePtyAction()..mergeFromBuffer(data, registry);
  factory ResizePtyAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResizePtyAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResizePtyAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResizePtyAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResizePtyAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResizePtyAction copyWith(void Function(ResizePtyAction) updates) =>
      super.copyWith((message) => updates(message as ResizePtyAction))
          as ResizePtyAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResizePtyAction() / ResizePtyAction.new instead')
  static ResizePtyAction create() => ResizePtyAction._();
  static $pb.GeneratedMessage $_createMessage() => ResizePtyAction._();
  @$core.override
  ResizePtyAction createEmptyInstance() => ResizePtyAction._();
  @$core.pragma('dart2js:noInline')
  static ResizePtyAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResizePtyAction>(
          ResizePtyAction.$_createMessage);
  static ResizePtyAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);
}

class ClaimViewportAction extends $pb.GeneratedMessage {
  factory ClaimViewportAction({
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ClaimViewportAction._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ClaimViewportAction._();

  factory ClaimViewportAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaimViewportAction()..mergeFromBuffer(data, registry);
  factory ClaimViewportAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaimViewportAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClaimViewportAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClaimViewportAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimViewportAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimViewportAction copyWith(void Function(ClaimViewportAction) updates) =>
      super.copyWith((message) => updates(message as ClaimViewportAction))
          as ClaimViewportAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ClaimViewportAction() / ClaimViewportAction.new instead')
  static ClaimViewportAction create() => ClaimViewportAction._();
  static $pb.GeneratedMessage $_createMessage() => ClaimViewportAction._();
  @$core.override
  ClaimViewportAction createEmptyInstance() => ClaimViewportAction._();
  @$core.pragma('dart2js:noInline')
  static ClaimViewportAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClaimViewportAction>(
          ClaimViewportAction.$_createMessage);
  static ClaimViewportAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);
}

class KillTaskAction extends $pb.GeneratedMessage {
  factory KillTaskAction({
    $core.bool? force,
  }) {
    final result = KillTaskAction._();
    if (force != null) result.force = force;
    return result;
  }

  KillTaskAction._();

  factory KillTaskAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KillTaskAction()..mergeFromBuffer(data, registry);
  factory KillTaskAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KillTaskAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KillTaskAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: KillTaskAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KillTaskAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KillTaskAction copyWith(void Function(KillTaskAction) updates) =>
      super.copyWith((message) => updates(message as KillTaskAction))
          as KillTaskAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KillTaskAction() / KillTaskAction.new instead')
  static KillTaskAction create() => KillTaskAction._();
  static $pb.GeneratedMessage $_createMessage() => KillTaskAction._();
  @$core.override
  KillTaskAction createEmptyInstance() => KillTaskAction._();
  @$core.pragma('dart2js:noInline')
  static KillTaskAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KillTaskAction>(
          KillTaskAction.$_createMessage);
  static KillTaskAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get force => $_getBF(0);
  @$pb.TagNumber(1)
  set force($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForce() => $_has(0);
  @$pb.TagNumber(1)
  void clearForce() => $_clearField(1);
}

class ControlBackgroundResponse extends $pb.GeneratedMessage {
  factory ControlBackgroundResponse({
    $core.bool? ok,
    $core.String? message,
    BackgroundTaskSummary? task,
  }) {
    final result = ControlBackgroundResponse._();
    if (ok != null) result.ok = ok;
    if (message != null) result.message = message;
    if (task != null) result.task = task;
    return result;
  }

  ControlBackgroundResponse._();

  factory ControlBackgroundResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundResponse()..mergeFromBuffer(data, registry);
  factory ControlBackgroundResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlBackgroundResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ControlBackgroundResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aOM<BackgroundTaskSummary>(3, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundResponse copyWith(
          void Function(ControlBackgroundResponse) updates) =>
      super.copyWith((message) => updates(message as ControlBackgroundResponse))
          as ControlBackgroundResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ControlBackgroundResponse() / ControlBackgroundResponse.new instead')
  static ControlBackgroundResponse create() => ControlBackgroundResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ControlBackgroundResponse._();
  @$core.override
  ControlBackgroundResponse createEmptyInstance() =>
      ControlBackgroundResponse._();
  @$core.pragma('dart2js:noInline')
  static ControlBackgroundResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ControlBackgroundResponse>(
          ControlBackgroundResponse.$_createMessage);
  static ControlBackgroundResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  BackgroundTaskSummary get task => $_getN(2);
  @$pb.TagNumber(3)
  set task(BackgroundTaskSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTask() => $_has(2);
  @$pb.TagNumber(3)
  void clearTask() => $_clearField(3);
  @$pb.TagNumber(3)
  BackgroundTaskSummary ensureTask() => $_ensure(2);
}

class GetBackgroundTaskHistoryRequest extends $pb.GeneratedMessage {
  factory GetBackgroundTaskHistoryRequest({
    $core.String? taskId,
    $fixnum.Int64? tailBytes,
    $fixnum.Int64? beforeOffset,
    $fixnum.Int64? afterOffset,
    $core.int? eventLimit,
  }) {
    final result = GetBackgroundTaskHistoryRequest._();
    if (taskId != null) result.taskId = taskId;
    if (tailBytes != null) result.tailBytes = tailBytes;
    if (beforeOffset != null) result.beforeOffset = beforeOffset;
    if (afterOffset != null) result.afterOffset = afterOffset;
    if (eventLimit != null) result.eventLimit = eventLimit;
    return result;
  }

  GetBackgroundTaskHistoryRequest._();

  factory GetBackgroundTaskHistoryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBackgroundTaskHistoryRequest()..mergeFromBuffer(data, registry);
  factory GetBackgroundTaskHistoryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBackgroundTaskHistoryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBackgroundTaskHistoryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetBackgroundTaskHistoryRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'tailBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'beforeOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'afterOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(5, _omitFieldNames ? '' : 'eventLimit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBackgroundTaskHistoryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBackgroundTaskHistoryRequest copyWith(
          void Function(GetBackgroundTaskHistoryRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetBackgroundTaskHistoryRequest))
          as GetBackgroundTaskHistoryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetBackgroundTaskHistoryRequest() / GetBackgroundTaskHistoryRequest.new instead')
  static GetBackgroundTaskHistoryRequest create() =>
      GetBackgroundTaskHistoryRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetBackgroundTaskHistoryRequest._();
  @$core.override
  GetBackgroundTaskHistoryRequest createEmptyInstance() =>
      GetBackgroundTaskHistoryRequest._();
  @$core.pragma('dart2js:noInline')
  static GetBackgroundTaskHistoryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBackgroundTaskHistoryRequest>(
          GetBackgroundTaskHistoryRequest.$_createMessage);
  static GetBackgroundTaskHistoryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get tailBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set tailBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTailBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearTailBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get beforeOffset => $_getI64(2);
  @$pb.TagNumber(3)
  set beforeOffset($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBeforeOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearBeforeOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get afterOffset => $_getI64(3);
  @$pb.TagNumber(4)
  set afterOffset($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAfterOffset() => $_has(3);
  @$pb.TagNumber(4)
  void clearAfterOffset() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get eventLimit => $_getIZ(4);
  @$pb.TagNumber(5)
  set eventLimit($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEventLimit() => $_has(4);
  @$pb.TagNumber(5)
  void clearEventLimit() => $_clearField(5);
}

class GetBackgroundTaskHistoryResponse extends $pb.GeneratedMessage {
  factory GetBackgroundTaskHistoryResponse({
    BackgroundTaskSummary? task,
    $core.List<$core.int>? logChunk,
    $fixnum.Int64? startOffset,
    $fixnum.Int64? endOffset,
    $fixnum.Int64? earliestAvailableOffset,
    $core.bool? hasMoreBefore,
    $core.Iterable<TaskTimelineEvent>? events,
  }) {
    final result = GetBackgroundTaskHistoryResponse._();
    if (task != null) result.task = task;
    if (logChunk != null) result.logChunk = logChunk;
    if (startOffset != null) result.startOffset = startOffset;
    if (endOffset != null) result.endOffset = endOffset;
    if (earliestAvailableOffset != null)
      result.earliestAvailableOffset = earliestAvailableOffset;
    if (hasMoreBefore != null) result.hasMoreBefore = hasMoreBefore;
    if (events != null) result.events.addAll(events);
    return result;
  }

  GetBackgroundTaskHistoryResponse._();

  factory GetBackgroundTaskHistoryResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBackgroundTaskHistoryResponse()..mergeFromBuffer(data, registry);
  factory GetBackgroundTaskHistoryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBackgroundTaskHistoryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBackgroundTaskHistoryResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetBackgroundTaskHistoryResponse.$_createMessage)
    ..aOM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'logChunk', $pb.PbFieldType.OY)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'startOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'endOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(5, _omitFieldNames ? '' : 'earliestAvailableOffset',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(6, _omitFieldNames ? '' : 'hasMoreBefore')
    ..pPM<TaskTimelineEvent>(7, _omitFieldNames ? '' : 'events',
        subBuilder: TaskTimelineEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBackgroundTaskHistoryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBackgroundTaskHistoryResponse copyWith(
          void Function(GetBackgroundTaskHistoryResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetBackgroundTaskHistoryResponse))
          as GetBackgroundTaskHistoryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetBackgroundTaskHistoryResponse() / GetBackgroundTaskHistoryResponse.new instead')
  static GetBackgroundTaskHistoryResponse create() =>
      GetBackgroundTaskHistoryResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetBackgroundTaskHistoryResponse._();
  @$core.override
  GetBackgroundTaskHistoryResponse createEmptyInstance() =>
      GetBackgroundTaskHistoryResponse._();
  @$core.pragma('dart2js:noInline')
  static GetBackgroundTaskHistoryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBackgroundTaskHistoryResponse>(
          GetBackgroundTaskHistoryResponse.$_createMessage);
  static GetBackgroundTaskHistoryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  BackgroundTaskSummary get task => $_getN(0);
  @$pb.TagNumber(1)
  set task(BackgroundTaskSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTask() => $_has(0);
  @$pb.TagNumber(1)
  void clearTask() => $_clearField(1);
  @$pb.TagNumber(1)
  BackgroundTaskSummary ensureTask() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get logChunk => $_getN(1);
  @$pb.TagNumber(2)
  set logChunk($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLogChunk() => $_has(1);
  @$pb.TagNumber(2)
  void clearLogChunk() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get startOffset => $_getI64(2);
  @$pb.TagNumber(3)
  set startOffset($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStartOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get endOffset => $_getI64(3);
  @$pb.TagNumber(4)
  set endOffset($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEndOffset() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndOffset() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get earliestAvailableOffset => $_getI64(4);
  @$pb.TagNumber(5)
  set earliestAvailableOffset($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEarliestAvailableOffset() => $_has(4);
  @$pb.TagNumber(5)
  void clearEarliestAvailableOffset() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get hasMoreBefore => $_getBF(5);
  @$pb.TagNumber(6)
  set hasMoreBefore($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHasMoreBefore() => $_has(5);
  @$pb.TagNumber(6)
  void clearHasMoreBefore() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<TaskTimelineEvent> get events => $_getList(6);
}

class DeleteBackgroundTaskHistoryRequest extends $pb.GeneratedMessage {
  factory DeleteBackgroundTaskHistoryRequest({
    $core.String? taskId,
  }) {
    final result = DeleteBackgroundTaskHistoryRequest._();
    if (taskId != null) result.taskId = taskId;
    return result;
  }

  DeleteBackgroundTaskHistoryRequest._();

  factory DeleteBackgroundTaskHistoryRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBackgroundTaskHistoryRequest()..mergeFromBuffer(data, registry);
  factory DeleteBackgroundTaskHistoryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBackgroundTaskHistoryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteBackgroundTaskHistoryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteBackgroundTaskHistoryRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBackgroundTaskHistoryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBackgroundTaskHistoryRequest copyWith(
          void Function(DeleteBackgroundTaskHistoryRequest) updates) =>
      super.copyWith((message) =>
              updates(message as DeleteBackgroundTaskHistoryRequest))
          as DeleteBackgroundTaskHistoryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteBackgroundTaskHistoryRequest() / DeleteBackgroundTaskHistoryRequest.new instead')
  static DeleteBackgroundTaskHistoryRequest create() =>
      DeleteBackgroundTaskHistoryRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteBackgroundTaskHistoryRequest._();
  @$core.override
  DeleteBackgroundTaskHistoryRequest createEmptyInstance() =>
      DeleteBackgroundTaskHistoryRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteBackgroundTaskHistoryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteBackgroundTaskHistoryRequest>(
          DeleteBackgroundTaskHistoryRequest.$_createMessage);
  static DeleteBackgroundTaskHistoryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);
}

class DeleteBackgroundTaskHistoryResponse extends $pb.GeneratedMessage {
  factory DeleteBackgroundTaskHistoryResponse({
    $core.bool? deleted,
    $core.String? taskId,
  }) {
    final result = DeleteBackgroundTaskHistoryResponse._();
    if (deleted != null) result.deleted = deleted;
    if (taskId != null) result.taskId = taskId;
    return result;
  }

  DeleteBackgroundTaskHistoryResponse._();

  factory DeleteBackgroundTaskHistoryResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBackgroundTaskHistoryResponse()..mergeFromBuffer(data, registry);
  factory DeleteBackgroundTaskHistoryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBackgroundTaskHistoryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteBackgroundTaskHistoryResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteBackgroundTaskHistoryResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOS(2, _omitFieldNames ? '' : 'taskId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBackgroundTaskHistoryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBackgroundTaskHistoryResponse copyWith(
          void Function(DeleteBackgroundTaskHistoryResponse) updates) =>
      super.copyWith((message) =>
              updates(message as DeleteBackgroundTaskHistoryResponse))
          as DeleteBackgroundTaskHistoryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteBackgroundTaskHistoryResponse() / DeleteBackgroundTaskHistoryResponse.new instead')
  static DeleteBackgroundTaskHistoryResponse create() =>
      DeleteBackgroundTaskHistoryResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteBackgroundTaskHistoryResponse._();
  @$core.override
  DeleteBackgroundTaskHistoryResponse createEmptyInstance() =>
      DeleteBackgroundTaskHistoryResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteBackgroundTaskHistoryResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeleteBackgroundTaskHistoryResponse>(
          DeleteBackgroundTaskHistoryResponse.$_createMessage);
  static DeleteBackgroundTaskHistoryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get taskId => $_getSZ(1);
  @$pb.TagNumber(2)
  set taskId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTaskId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTaskId() => $_clearField(2);
}

class RunQuickShellRequest extends $pb.GeneratedMessage {
  factory RunQuickShellRequest({
    $core.String? sessionId,
    $core.String? workingDir,
    $core.String? command,
    $core.String? shellHint,
    QuickShellSource? source,
    $core.String? sourceMessageId,
    $core.int? sourceBlockIndex,
    $core.int? cols,
    $core.int? rows,
    $core.String? workspaceRoot,
  }) {
    final result = RunQuickShellRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (workingDir != null) result.workingDir = workingDir;
    if (command != null) result.command = command;
    if (shellHint != null) result.shellHint = shellHint;
    if (source != null) result.source = source;
    if (sourceMessageId != null) result.sourceMessageId = sourceMessageId;
    if (sourceBlockIndex != null) result.sourceBlockIndex = sourceBlockIndex;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  RunQuickShellRequest._();

  factory RunQuickShellRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellRequest()..mergeFromBuffer(data, registry);
  factory RunQuickShellRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunQuickShellRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RunQuickShellRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'workingDir')
    ..aOS(3, _omitFieldNames ? '' : 'command')
    ..aOS(4, _omitFieldNames ? '' : 'shellHint')
    ..aE<QuickShellSource>(5, _omitFieldNames ? '' : 'source',
        enumValues: QuickShellSource.values)
    ..aOS(6, _omitFieldNames ? '' : 'sourceMessageId')
    ..aI(7, _omitFieldNames ? '' : 'sourceBlockIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(10, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellRequest copyWith(void Function(RunQuickShellRequest) updates) =>
      super.copyWith((message) => updates(message as RunQuickShellRequest))
          as RunQuickShellRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RunQuickShellRequest() / RunQuickShellRequest.new instead')
  static RunQuickShellRequest create() => RunQuickShellRequest._();
  static $pb.GeneratedMessage $_createMessage() => RunQuickShellRequest._();
  @$core.override
  RunQuickShellRequest createEmptyInstance() => RunQuickShellRequest._();
  @$core.pragma('dart2js:noInline')
  static RunQuickShellRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunQuickShellRequest>(
          RunQuickShellRequest.$_createMessage);
  static RunQuickShellRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workingDir => $_getSZ(1);
  @$pb.TagNumber(2)
  set workingDir($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkingDir() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkingDir() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get command => $_getSZ(2);
  @$pb.TagNumber(3)
  set command($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommand() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommand() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get shellHint => $_getSZ(3);
  @$pb.TagNumber(4)
  set shellHint($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasShellHint() => $_has(3);
  @$pb.TagNumber(4)
  void clearShellHint() => $_clearField(4);

  @$pb.TagNumber(5)
  QuickShellSource get source => $_getN(4);
  @$pb.TagNumber(5)
  set source(QuickShellSource value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearSource() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get sourceMessageId => $_getSZ(5);
  @$pb.TagNumber(6)
  set sourceMessageId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSourceMessageId() => $_has(5);
  @$pb.TagNumber(6)
  void clearSourceMessageId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get sourceBlockIndex => $_getIZ(6);
  @$pb.TagNumber(7)
  set sourceBlockIndex($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourceBlockIndex() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourceBlockIndex() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get cols => $_getIZ(7);
  @$pb.TagNumber(8)
  set cols($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCols() => $_has(7);
  @$pb.TagNumber(8)
  void clearCols() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get rows => $_getIZ(8);
  @$pb.TagNumber(9)
  set rows($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRows() => $_has(8);
  @$pb.TagNumber(9)
  void clearRows() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get workspaceRoot => $_getSZ(9);
  @$pb.TagNumber(10)
  set workspaceRoot($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasWorkspaceRoot() => $_has(9);
  @$pb.TagNumber(10)
  void clearWorkspaceRoot() => $_clearField(10);
}

class RunQuickShellResponse extends $pb.GeneratedMessage {
  factory RunQuickShellResponse({
    BackgroundTaskSummary? task,
  }) {
    final result = RunQuickShellResponse._();
    if (task != null) result.task = task;
    return result;
  }

  RunQuickShellResponse._();

  factory RunQuickShellResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellResponse()..mergeFromBuffer(data, registry);
  factory RunQuickShellResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunQuickShellResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RunQuickShellResponse.$_createMessage)
    ..aOM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellResponse copyWith(
          void Function(RunQuickShellResponse) updates) =>
      super.copyWith((message) => updates(message as RunQuickShellResponse))
          as RunQuickShellResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RunQuickShellResponse() / RunQuickShellResponse.new instead')
  static RunQuickShellResponse create() => RunQuickShellResponse._();
  static $pb.GeneratedMessage $_createMessage() => RunQuickShellResponse._();
  @$core.override
  RunQuickShellResponse createEmptyInstance() => RunQuickShellResponse._();
  @$core.pragma('dart2js:noInline')
  static RunQuickShellResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunQuickShellResponse>(
          RunQuickShellResponse.$_createMessage);
  static RunQuickShellResponse? _defaultInstance;

  @$pb.TagNumber(1)
  BackgroundTaskSummary get task => $_getN(0);
  @$pb.TagNumber(1)
  set task(BackgroundTaskSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTask() => $_has(0);
  @$pb.TagNumber(1)
  void clearTask() => $_clearField(1);
  @$pb.TagNumber(1)
  BackgroundTaskSummary ensureTask() => $_ensure(0);
}

class GetQuickShellTranscriptRequest extends $pb.GeneratedMessage {
  factory GetQuickShellTranscriptRequest({
    $core.String? taskId,
    $core.int? startLine,
    $core.int? endLine,
    $core.int? tailLines,
    $core.String? grep,
    $core.int? contextLines,
    $core.int? maxBytes,
  }) {
    final result = GetQuickShellTranscriptRequest._();
    if (taskId != null) result.taskId = taskId;
    if (startLine != null) result.startLine = startLine;
    if (endLine != null) result.endLine = endLine;
    if (tailLines != null) result.tailLines = tailLines;
    if (grep != null) result.grep = grep;
    if (contextLines != null) result.contextLines = contextLines;
    if (maxBytes != null) result.maxBytes = maxBytes;
    return result;
  }

  GetQuickShellTranscriptRequest._();

  factory GetQuickShellTranscriptRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetQuickShellTranscriptRequest()..mergeFromBuffer(data, registry);
  factory GetQuickShellTranscriptRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetQuickShellTranscriptRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetQuickShellTranscriptRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetQuickShellTranscriptRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aI(2, _omitFieldNames ? '' : 'startLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'endLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'tailLines', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'grep')
    ..aI(6, _omitFieldNames ? '' : 'contextLines',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetQuickShellTranscriptRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetQuickShellTranscriptRequest copyWith(
          void Function(GetQuickShellTranscriptRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetQuickShellTranscriptRequest))
          as GetQuickShellTranscriptRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetQuickShellTranscriptRequest() / GetQuickShellTranscriptRequest.new instead')
  static GetQuickShellTranscriptRequest create() =>
      GetQuickShellTranscriptRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetQuickShellTranscriptRequest._();
  @$core.override
  GetQuickShellTranscriptRequest createEmptyInstance() =>
      GetQuickShellTranscriptRequest._();
  @$core.pragma('dart2js:noInline')
  static GetQuickShellTranscriptRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetQuickShellTranscriptRequest>(
          GetQuickShellTranscriptRequest.$_createMessage);
  static GetQuickShellTranscriptRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get startLine => $_getIZ(1);
  @$pb.TagNumber(2)
  set startLine($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartLine() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartLine() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get endLine => $_getIZ(2);
  @$pb.TagNumber(3)
  set endLine($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndLine() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndLine() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get tailLines => $_getIZ(3);
  @$pb.TagNumber(4)
  set tailLines($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTailLines() => $_has(3);
  @$pb.TagNumber(4)
  void clearTailLines() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get grep => $_getSZ(4);
  @$pb.TagNumber(5)
  set grep($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGrep() => $_has(4);
  @$pb.TagNumber(5)
  void clearGrep() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get contextLines => $_getIZ(5);
  @$pb.TagNumber(6)
  set contextLines($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasContextLines() => $_has(5);
  @$pb.TagNumber(6)
  void clearContextLines() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get maxBytes => $_getIZ(6);
  @$pb.TagNumber(7)
  set maxBytes($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMaxBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearMaxBytes() => $_clearField(7);
}

class GetQuickShellTranscriptResponse extends $pb.GeneratedMessage {
  factory GetQuickShellTranscriptResponse({
    $core.String? taskId,
    $core.String? content,
    $core.int? startLine,
    $core.int? endLine,
    $core.int? totalLines,
    $fixnum.Int64? totalBytes,
    $core.bool? truncated,
    $core.bool? rawLogRolled,
    $core.bool? binaryOmitted,
    $core.String? transcriptDisplayPath,
  }) {
    final result = GetQuickShellTranscriptResponse._();
    if (taskId != null) result.taskId = taskId;
    if (content != null) result.content = content;
    if (startLine != null) result.startLine = startLine;
    if (endLine != null) result.endLine = endLine;
    if (totalLines != null) result.totalLines = totalLines;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (truncated != null) result.truncated = truncated;
    if (rawLogRolled != null) result.rawLogRolled = rawLogRolled;
    if (binaryOmitted != null) result.binaryOmitted = binaryOmitted;
    if (transcriptDisplayPath != null)
      result.transcriptDisplayPath = transcriptDisplayPath;
    return result;
  }

  GetQuickShellTranscriptResponse._();

  factory GetQuickShellTranscriptResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetQuickShellTranscriptResponse()..mergeFromBuffer(data, registry);
  factory GetQuickShellTranscriptResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetQuickShellTranscriptResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetQuickShellTranscriptResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetQuickShellTranscriptResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..aI(3, _omitFieldNames ? '' : 'startLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'endLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'totalLines', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(7, _omitFieldNames ? '' : 'truncated')
    ..aOB(8, _omitFieldNames ? '' : 'rawLogRolled')
    ..aOB(9, _omitFieldNames ? '' : 'binaryOmitted')
    ..aOS(10, _omitFieldNames ? '' : 'transcriptDisplayPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetQuickShellTranscriptResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetQuickShellTranscriptResponse copyWith(
          void Function(GetQuickShellTranscriptResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetQuickShellTranscriptResponse))
          as GetQuickShellTranscriptResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetQuickShellTranscriptResponse() / GetQuickShellTranscriptResponse.new instead')
  static GetQuickShellTranscriptResponse create() =>
      GetQuickShellTranscriptResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetQuickShellTranscriptResponse._();
  @$core.override
  GetQuickShellTranscriptResponse createEmptyInstance() =>
      GetQuickShellTranscriptResponse._();
  @$core.pragma('dart2js:noInline')
  static GetQuickShellTranscriptResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetQuickShellTranscriptResponse>(
          GetQuickShellTranscriptResponse.$_createMessage);
  static GetQuickShellTranscriptResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get startLine => $_getIZ(2);
  @$pb.TagNumber(3)
  set startLine($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStartLine() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartLine() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get endLine => $_getIZ(3);
  @$pb.TagNumber(4)
  set endLine($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEndLine() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndLine() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalLines => $_getIZ(4);
  @$pb.TagNumber(5)
  set totalLines($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalLines() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalLines() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get totalBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set totalBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get truncated => $_getBF(6);
  @$pb.TagNumber(7)
  set truncated($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTruncated() => $_has(6);
  @$pb.TagNumber(7)
  void clearTruncated() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get rawLogRolled => $_getBF(7);
  @$pb.TagNumber(8)
  set rawLogRolled($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRawLogRolled() => $_has(7);
  @$pb.TagNumber(8)
  void clearRawLogRolled() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get binaryOmitted => $_getBF(8);
  @$pb.TagNumber(9)
  set binaryOmitted($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBinaryOmitted() => $_has(8);
  @$pb.TagNumber(9)
  void clearBinaryOmitted() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get transcriptDisplayPath => $_getSZ(9);
  @$pb.TagNumber(10)
  set transcriptDisplayPath($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTranscriptDisplayPath() => $_has(9);
  @$pb.TagNumber(10)
  void clearTranscriptDisplayPath() => $_clearField(10);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
