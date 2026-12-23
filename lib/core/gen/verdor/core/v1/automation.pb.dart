// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/automation.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'automation.pbenum.dart';
import 'common.pbenum.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'automation.pbenum.dart';

class AutomationTimeRuleConfig extends $pb.GeneratedMessage {
  factory AutomationTimeRuleConfig({
    AutomationTimeRuleKind? kind,
    $fixnum.Int64? atUnixMs,
    $fixnum.Int64? everySeconds,
    $core.String? cronExpr,
    $core.String? timezone,
  }) {
    final result = AutomationTimeRuleConfig._();
    if (kind != null) result.kind = kind;
    if (atUnixMs != null) result.atUnixMs = atUnixMs;
    if (everySeconds != null) result.everySeconds = everySeconds;
    if (cronExpr != null) result.cronExpr = cronExpr;
    if (timezone != null) result.timezone = timezone;
    return result;
  }

  AutomationTimeRuleConfig._();

  factory AutomationTimeRuleConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationTimeRuleConfig()..mergeFromBuffer(data, registry);
  factory AutomationTimeRuleConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationTimeRuleConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationTimeRuleConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationTimeRuleConfig.$_createMessage)
    ..aE<AutomationTimeRuleKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: AutomationTimeRuleKind.values)
    ..aInt64(2, _omitFieldNames ? '' : 'atUnixMs')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'everySeconds', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'cronExpr')
    ..aOS(5, _omitFieldNames ? '' : 'timezone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationTimeRuleConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationTimeRuleConfig copyWith(
          void Function(AutomationTimeRuleConfig) updates) =>
      super.copyWith((message) => updates(message as AutomationTimeRuleConfig))
          as AutomationTimeRuleConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationTimeRuleConfig() / AutomationTimeRuleConfig.new instead')
  static AutomationTimeRuleConfig create() => AutomationTimeRuleConfig._();
  static $pb.GeneratedMessage $_createMessage() => AutomationTimeRuleConfig._();
  @$core.override
  AutomationTimeRuleConfig createEmptyInstance() =>
      AutomationTimeRuleConfig._();
  @$core.pragma('dart2js:noInline')
  static AutomationTimeRuleConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationTimeRuleConfig>(
          AutomationTimeRuleConfig.$_createMessage);
  static AutomationTimeRuleConfig? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationTimeRuleKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(AutomationTimeRuleKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get atUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set atUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAtUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearAtUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get everySeconds => $_getI64(2);
  @$pb.TagNumber(3)
  set everySeconds($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEverySeconds() => $_has(2);
  @$pb.TagNumber(3)
  void clearEverySeconds() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cronExpr => $_getSZ(3);
  @$pb.TagNumber(4)
  set cronExpr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCronExpr() => $_has(3);
  @$pb.TagNumber(4)
  void clearCronExpr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get timezone => $_getSZ(4);
  @$pb.TagNumber(5)
  set timezone($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTimezone() => $_has(4);
  @$pb.TagNumber(5)
  void clearTimezone() => $_clearField(5);
}

class AutomationGitTriggerConfig extends $pb.GeneratedMessage {
  factory AutomationGitTriggerConfig({
    $core.String? repoId,
    $core.String? branch,
    $core.String? lastSeenOid,
  }) {
    final result = AutomationGitTriggerConfig._();
    if (repoId != null) result.repoId = repoId;
    if (branch != null) result.branch = branch;
    if (lastSeenOid != null) result.lastSeenOid = lastSeenOid;
    return result;
  }

  AutomationGitTriggerConfig._();

  factory AutomationGitTriggerConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationGitTriggerConfig()..mergeFromBuffer(data, registry);
  factory AutomationGitTriggerConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationGitTriggerConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationGitTriggerConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationGitTriggerConfig.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOS(2, _omitFieldNames ? '' : 'branch')
    ..aOS(3, _omitFieldNames ? '' : 'lastSeenOid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationGitTriggerConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationGitTriggerConfig copyWith(
          void Function(AutomationGitTriggerConfig) updates) =>
      super.copyWith(
              (message) => updates(message as AutomationGitTriggerConfig))
          as AutomationGitTriggerConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationGitTriggerConfig() / AutomationGitTriggerConfig.new instead')
  static AutomationGitTriggerConfig create() => AutomationGitTriggerConfig._();
  static $pb.GeneratedMessage $_createMessage() =>
      AutomationGitTriggerConfig._();
  @$core.override
  AutomationGitTriggerConfig createEmptyInstance() =>
      AutomationGitTriggerConfig._();
  @$core.pragma('dart2js:noInline')
  static AutomationGitTriggerConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationGitTriggerConfig>(
          AutomationGitTriggerConfig.$_createMessage);
  static AutomationGitTriggerConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get branch => $_getSZ(1);
  @$pb.TagNumber(2)
  set branch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBranch() => $_has(1);
  @$pb.TagNumber(2)
  void clearBranch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get lastSeenOid => $_getSZ(2);
  @$pb.TagNumber(3)
  set lastSeenOid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastSeenOid() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastSeenOid() => $_clearField(3);
}

class AutomationWebhookTriggerConfig extends $pb.GeneratedMessage {
  factory AutomationWebhookTriggerConfig({
    $core.bool? secretConfigured,
    $core.String? secretHint,
    $core.String? endpointPath,
    $fixnum.Int64? secretRotatedUnixMs,
  }) {
    final result = AutomationWebhookTriggerConfig._();
    if (secretConfigured != null) result.secretConfigured = secretConfigured;
    if (secretHint != null) result.secretHint = secretHint;
    if (endpointPath != null) result.endpointPath = endpointPath;
    if (secretRotatedUnixMs != null)
      result.secretRotatedUnixMs = secretRotatedUnixMs;
    return result;
  }

  AutomationWebhookTriggerConfig._();

  factory AutomationWebhookTriggerConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationWebhookTriggerConfig()..mergeFromBuffer(data, registry);
  factory AutomationWebhookTriggerConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationWebhookTriggerConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationWebhookTriggerConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationWebhookTriggerConfig.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'secretConfigured')
    ..aOS(2, _omitFieldNames ? '' : 'secretHint')
    ..aOS(3, _omitFieldNames ? '' : 'endpointPath')
    ..aInt64(4, _omitFieldNames ? '' : 'secretRotatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationWebhookTriggerConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationWebhookTriggerConfig copyWith(
          void Function(AutomationWebhookTriggerConfig) updates) =>
      super.copyWith(
              (message) => updates(message as AutomationWebhookTriggerConfig))
          as AutomationWebhookTriggerConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationWebhookTriggerConfig() / AutomationWebhookTriggerConfig.new instead')
  static AutomationWebhookTriggerConfig create() =>
      AutomationWebhookTriggerConfig._();
  static $pb.GeneratedMessage $_createMessage() =>
      AutomationWebhookTriggerConfig._();
  @$core.override
  AutomationWebhookTriggerConfig createEmptyInstance() =>
      AutomationWebhookTriggerConfig._();
  @$core.pragma('dart2js:noInline')
  static AutomationWebhookTriggerConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationWebhookTriggerConfig>(
          AutomationWebhookTriggerConfig.$_createMessage);
  static AutomationWebhookTriggerConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get secretConfigured => $_getBF(0);
  @$pb.TagNumber(1)
  set secretConfigured($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecretConfigured() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecretConfigured() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get secretHint => $_getSZ(1);
  @$pb.TagNumber(2)
  set secretHint($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSecretHint() => $_has(1);
  @$pb.TagNumber(2)
  void clearSecretHint() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get endpointPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set endpointPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndpointPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndpointPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get secretRotatedUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set secretRotatedUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSecretRotatedUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearSecretRotatedUnixMs() => $_clearField(4);
}

class AutomationScheduleInput extends $pb.GeneratedMessage {
  factory AutomationScheduleInput({
    $core.String? title,
    $core.bool? enabled,
    AutomationTriggerKind? triggerKind,
    AutomationTimeRuleConfig? timeRule,
    AutomationGitTriggerConfig? gitTrigger,
    AutomationSessionMode? sessionMode,
    $core.String? targetSessionId,
    $core.String? projectId,
    $core.String? workspaceRoot,
    $1.HarnessKind? harnessKind,
    $core.String? providerId,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.String? instructionText,
    $core.int? maxRetries,
    $core.String? busyPolicy,
    $core.String? accountId,
  }) {
    final result = AutomationScheduleInput._();
    if (title != null) result.title = title;
    if (enabled != null) result.enabled = enabled;
    if (triggerKind != null) result.triggerKind = triggerKind;
    if (timeRule != null) result.timeRule = timeRule;
    if (gitTrigger != null) result.gitTrigger = gitTrigger;
    if (sessionMode != null) result.sessionMode = sessionMode;
    if (targetSessionId != null) result.targetSessionId = targetSessionId;
    if (projectId != null) result.projectId = projectId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (providerId != null) result.providerId = providerId;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (instructionText != null) result.instructionText = instructionText;
    if (maxRetries != null) result.maxRetries = maxRetries;
    if (busyPolicy != null) result.busyPolicy = busyPolicy;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  AutomationScheduleInput._();

  factory AutomationScheduleInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationScheduleInput()..mergeFromBuffer(data, registry);
  factory AutomationScheduleInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationScheduleInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationScheduleInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationScheduleInput.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aE<AutomationTriggerKind>(3, _omitFieldNames ? '' : 'triggerKind',
        enumValues: AutomationTriggerKind.values)
    ..aOM<AutomationTimeRuleConfig>(4, _omitFieldNames ? '' : 'timeRule',
        subBuilder: AutomationTimeRuleConfig.$_createMessage)
    ..aOM<AutomationGitTriggerConfig>(5, _omitFieldNames ? '' : 'gitTrigger',
        subBuilder: AutomationGitTriggerConfig.$_createMessage)
    ..aE<AutomationSessionMode>(6, _omitFieldNames ? '' : 'sessionMode',
        enumValues: AutomationSessionMode.values)
    ..aOS(7, _omitFieldNames ? '' : 'targetSessionId')
    ..aOS(8, _omitFieldNames ? '' : 'projectId')
    ..aOS(9, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.HarnessKind>(10, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(11, _omitFieldNames ? '' : 'providerId')
    ..aOS(12, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(13, _omitFieldNames ? '' : 'modelId')
    ..aOS(14, _omitFieldNames ? '' : 'instructionText')
    ..aI(15, _omitFieldNames ? '' : 'maxRetries',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(16, _omitFieldNames ? '' : 'busyPolicy')
    ..aOS(17, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationScheduleInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationScheduleInput copyWith(
          void Function(AutomationScheduleInput) updates) =>
      super.copyWith((message) => updates(message as AutomationScheduleInput))
          as AutomationScheduleInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationScheduleInput() / AutomationScheduleInput.new instead')
  static AutomationScheduleInput create() => AutomationScheduleInput._();
  static $pb.GeneratedMessage $_createMessage() => AutomationScheduleInput._();
  @$core.override
  AutomationScheduleInput createEmptyInstance() => AutomationScheduleInput._();
  @$core.pragma('dart2js:noInline')
  static AutomationScheduleInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationScheduleInput>(
          AutomationScheduleInput.$_createMessage);
  static AutomationScheduleInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  AutomationTriggerKind get triggerKind => $_getN(2);
  @$pb.TagNumber(3)
  set triggerKind(AutomationTriggerKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTriggerKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearTriggerKind() => $_clearField(3);

  @$pb.TagNumber(4)
  AutomationTimeRuleConfig get timeRule => $_getN(3);
  @$pb.TagNumber(4)
  set timeRule(AutomationTimeRuleConfig value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTimeRule() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimeRule() => $_clearField(4);
  @$pb.TagNumber(4)
  AutomationTimeRuleConfig ensureTimeRule() => $_ensure(3);

  @$pb.TagNumber(5)
  AutomationGitTriggerConfig get gitTrigger => $_getN(4);
  @$pb.TagNumber(5)
  set gitTrigger(AutomationGitTriggerConfig value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasGitTrigger() => $_has(4);
  @$pb.TagNumber(5)
  void clearGitTrigger() => $_clearField(5);
  @$pb.TagNumber(5)
  AutomationGitTriggerConfig ensureGitTrigger() => $_ensure(4);

  @$pb.TagNumber(6)
  AutomationSessionMode get sessionMode => $_getN(5);
  @$pb.TagNumber(6)
  set sessionMode(AutomationSessionMode value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSessionMode() => $_has(5);
  @$pb.TagNumber(6)
  void clearSessionMode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get targetSessionId => $_getSZ(6);
  @$pb.TagNumber(7)
  set targetSessionId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetSessionId() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetSessionId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get projectId => $_getSZ(7);
  @$pb.TagNumber(8)
  set projectId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProjectId() => $_has(7);
  @$pb.TagNumber(8)
  void clearProjectId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get workspaceRoot => $_getSZ(8);
  @$pb.TagNumber(9)
  set workspaceRoot($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasWorkspaceRoot() => $_has(8);
  @$pb.TagNumber(9)
  void clearWorkspaceRoot() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.HarnessKind get harnessKind => $_getN(9);
  @$pb.TagNumber(10)
  set harnessKind($1.HarnessKind value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHarnessKind() => $_has(9);
  @$pb.TagNumber(10)
  void clearHarnessKind() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get providerId => $_getSZ(10);
  @$pb.TagNumber(11)
  set providerId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasProviderId() => $_has(10);
  @$pb.TagNumber(11)
  void clearProviderId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get modelProvider => $_getSZ(11);
  @$pb.TagNumber(12)
  set modelProvider($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasModelProvider() => $_has(11);
  @$pb.TagNumber(12)
  void clearModelProvider() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get modelId => $_getSZ(12);
  @$pb.TagNumber(13)
  set modelId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasModelId() => $_has(12);
  @$pb.TagNumber(13)
  void clearModelId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get instructionText => $_getSZ(13);
  @$pb.TagNumber(14)
  set instructionText($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasInstructionText() => $_has(13);
  @$pb.TagNumber(14)
  void clearInstructionText() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get maxRetries => $_getIZ(14);
  @$pb.TagNumber(15)
  set maxRetries($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasMaxRetries() => $_has(14);
  @$pb.TagNumber(15)
  void clearMaxRetries() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get busyPolicy => $_getSZ(15);
  @$pb.TagNumber(16)
  set busyPolicy($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasBusyPolicy() => $_has(15);
  @$pb.TagNumber(16)
  void clearBusyPolicy() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get accountId => $_getSZ(16);
  @$pb.TagNumber(17)
  set accountId($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasAccountId() => $_has(16);
  @$pb.TagNumber(17)
  void clearAccountId() => $_clearField(17);
}

class AutomationRunSummary extends $pb.GeneratedMessage {
  factory AutomationRunSummary({
    $core.String? runId,
    $core.String? scheduleId,
    $fixnum.Int64? scheduleRevision,
    AutomationTriggerKind? source,
    $core.String? triggerKey,
    $fixnum.Int64? scheduledUnixMs,
    $fixnum.Int64? triggeredUnixMs,
    AutomationRunState? state,
    $core.String? reasonCode,
    $core.String? reasonMessage,
    $core.String? sessionId,
    $core.String? turnId,
    $core.int? attemptNo,
    $core.int? maxRetries,
    $fixnum.Int64? retryUnixMs,
    $fixnum.Int64? startedUnixMs,
    $fixnum.Int64? finishedUnixMs,
    $fixnum.Int64? durationMs,
  }) {
    final result = AutomationRunSummary._();
    if (runId != null) result.runId = runId;
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (scheduleRevision != null) result.scheduleRevision = scheduleRevision;
    if (source != null) result.source = source;
    if (triggerKey != null) result.triggerKey = triggerKey;
    if (scheduledUnixMs != null) result.scheduledUnixMs = scheduledUnixMs;
    if (triggeredUnixMs != null) result.triggeredUnixMs = triggeredUnixMs;
    if (state != null) result.state = state;
    if (reasonCode != null) result.reasonCode = reasonCode;
    if (reasonMessage != null) result.reasonMessage = reasonMessage;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (attemptNo != null) result.attemptNo = attemptNo;
    if (maxRetries != null) result.maxRetries = maxRetries;
    if (retryUnixMs != null) result.retryUnixMs = retryUnixMs;
    if (startedUnixMs != null) result.startedUnixMs = startedUnixMs;
    if (finishedUnixMs != null) result.finishedUnixMs = finishedUnixMs;
    if (durationMs != null) result.durationMs = durationMs;
    return result;
  }

  AutomationRunSummary._();

  factory AutomationRunSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRunSummary()..mergeFromBuffer(data, registry);
  factory AutomationRunSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRunSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationRunSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationRunSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'runId')
    ..aOS(2, _omitFieldNames ? '' : 'scheduleId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'scheduleRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<AutomationTriggerKind>(4, _omitFieldNames ? '' : 'source',
        enumValues: AutomationTriggerKind.values)
    ..aOS(5, _omitFieldNames ? '' : 'triggerKey')
    ..aInt64(6, _omitFieldNames ? '' : 'scheduledUnixMs')
    ..aInt64(7, _omitFieldNames ? '' : 'triggeredUnixMs')
    ..aE<AutomationRunState>(8, _omitFieldNames ? '' : 'state',
        enumValues: AutomationRunState.values)
    ..aOS(9, _omitFieldNames ? '' : 'reasonCode')
    ..aOS(10, _omitFieldNames ? '' : 'reasonMessage')
    ..aOS(11, _omitFieldNames ? '' : 'sessionId')
    ..aOS(12, _omitFieldNames ? '' : 'turnId')
    ..aI(13, _omitFieldNames ? '' : 'attemptNo', fieldType: $pb.PbFieldType.OU3)
    ..aI(14, _omitFieldNames ? '' : 'maxRetries',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(15, _omitFieldNames ? '' : 'retryUnixMs')
    ..aInt64(16, _omitFieldNames ? '' : 'startedUnixMs')
    ..aInt64(17, _omitFieldNames ? '' : 'finishedUnixMs')
    ..aInt64(18, _omitFieldNames ? '' : 'durationMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRunSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRunSummary copyWith(void Function(AutomationRunSummary) updates) =>
      super.copyWith((message) => updates(message as AutomationRunSummary))
          as AutomationRunSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationRunSummary() / AutomationRunSummary.new instead')
  static AutomationRunSummary create() => AutomationRunSummary._();
  static $pb.GeneratedMessage $_createMessage() => AutomationRunSummary._();
  @$core.override
  AutomationRunSummary createEmptyInstance() => AutomationRunSummary._();
  @$core.pragma('dart2js:noInline')
  static AutomationRunSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationRunSummary>(
          AutomationRunSummary.$_createMessage);
  static AutomationRunSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get runId => $_getSZ(0);
  @$pb.TagNumber(1)
  set runId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRunId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRunId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scheduleId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scheduleId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScheduleId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScheduleId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get scheduleRevision => $_getI64(2);
  @$pb.TagNumber(3)
  set scheduleRevision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasScheduleRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearScheduleRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  AutomationTriggerKind get source => $_getN(3);
  @$pb.TagNumber(4)
  set source(AutomationTriggerKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSource() => $_has(3);
  @$pb.TagNumber(4)
  void clearSource() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get triggerKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set triggerKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTriggerKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearTriggerKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get scheduledUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set scheduledUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasScheduledUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearScheduledUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get triggeredUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set triggeredUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTriggeredUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearTriggeredUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  AutomationRunState get state => $_getN(7);
  @$pb.TagNumber(8)
  set state(AutomationRunState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasState() => $_has(7);
  @$pb.TagNumber(8)
  void clearState() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get reasonCode => $_getSZ(8);
  @$pb.TagNumber(9)
  set reasonCode($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasReasonCode() => $_has(8);
  @$pb.TagNumber(9)
  void clearReasonCode() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get reasonMessage => $_getSZ(9);
  @$pb.TagNumber(10)
  set reasonMessage($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReasonMessage() => $_has(9);
  @$pb.TagNumber(10)
  void clearReasonMessage() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get sessionId => $_getSZ(10);
  @$pb.TagNumber(11)
  set sessionId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSessionId() => $_has(10);
  @$pb.TagNumber(11)
  void clearSessionId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get turnId => $_getSZ(11);
  @$pb.TagNumber(12)
  set turnId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTurnId() => $_has(11);
  @$pb.TagNumber(12)
  void clearTurnId() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get attemptNo => $_getIZ(12);
  @$pb.TagNumber(13)
  set attemptNo($core.int value) => $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAttemptNo() => $_has(12);
  @$pb.TagNumber(13)
  void clearAttemptNo() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get maxRetries => $_getIZ(13);
  @$pb.TagNumber(14)
  set maxRetries($core.int value) => $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasMaxRetries() => $_has(13);
  @$pb.TagNumber(14)
  void clearMaxRetries() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get retryUnixMs => $_getI64(14);
  @$pb.TagNumber(15)
  set retryUnixMs($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasRetryUnixMs() => $_has(14);
  @$pb.TagNumber(15)
  void clearRetryUnixMs() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get startedUnixMs => $_getI64(15);
  @$pb.TagNumber(16)
  set startedUnixMs($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasStartedUnixMs() => $_has(15);
  @$pb.TagNumber(16)
  void clearStartedUnixMs() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get finishedUnixMs => $_getI64(16);
  @$pb.TagNumber(17)
  set finishedUnixMs($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(17)
  $core.bool hasFinishedUnixMs() => $_has(16);
  @$pb.TagNumber(17)
  void clearFinishedUnixMs() => $_clearField(17);

  @$pb.TagNumber(18)
  $fixnum.Int64 get durationMs => $_getI64(17);
  @$pb.TagNumber(18)
  set durationMs($fixnum.Int64 value) => $_setInt64(17, value);
  @$pb.TagNumber(18)
  $core.bool hasDurationMs() => $_has(17);
  @$pb.TagNumber(18)
  void clearDurationMs() => $_clearField(18);
}

class AutomationAttemptRecord extends $pb.GeneratedMessage {
  factory AutomationAttemptRecord({
    $core.String? runId,
    $core.int? attemptNo,
    $core.String? clientCmdId,
    $core.String? turnId,
    $core.String? state,
    $core.String? reasonCode,
    $core.String? reasonMessage,
    $fixnum.Int64? startedUnixMs,
    $fixnum.Int64? finishedUnixMs,
    $fixnum.Int64? durationMs,
  }) {
    final result = AutomationAttemptRecord._();
    if (runId != null) result.runId = runId;
    if (attemptNo != null) result.attemptNo = attemptNo;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (turnId != null) result.turnId = turnId;
    if (state != null) result.state = state;
    if (reasonCode != null) result.reasonCode = reasonCode;
    if (reasonMessage != null) result.reasonMessage = reasonMessage;
    if (startedUnixMs != null) result.startedUnixMs = startedUnixMs;
    if (finishedUnixMs != null) result.finishedUnixMs = finishedUnixMs;
    if (durationMs != null) result.durationMs = durationMs;
    return result;
  }

  AutomationAttemptRecord._();

  factory AutomationAttemptRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationAttemptRecord()..mergeFromBuffer(data, registry);
  factory AutomationAttemptRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationAttemptRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationAttemptRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationAttemptRecord.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'runId')
    ..aI(2, _omitFieldNames ? '' : 'attemptNo', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..aOS(5, _omitFieldNames ? '' : 'state')
    ..aOS(6, _omitFieldNames ? '' : 'reasonCode')
    ..aOS(7, _omitFieldNames ? '' : 'reasonMessage')
    ..aInt64(8, _omitFieldNames ? '' : 'startedUnixMs')
    ..aInt64(9, _omitFieldNames ? '' : 'finishedUnixMs')
    ..aInt64(10, _omitFieldNames ? '' : 'durationMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationAttemptRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationAttemptRecord copyWith(
          void Function(AutomationAttemptRecord) updates) =>
      super.copyWith((message) => updates(message as AutomationAttemptRecord))
          as AutomationAttemptRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationAttemptRecord() / AutomationAttemptRecord.new instead')
  static AutomationAttemptRecord create() => AutomationAttemptRecord._();
  static $pb.GeneratedMessage $_createMessage() => AutomationAttemptRecord._();
  @$core.override
  AutomationAttemptRecord createEmptyInstance() => AutomationAttemptRecord._();
  @$core.pragma('dart2js:noInline')
  static AutomationAttemptRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationAttemptRecord>(
          AutomationAttemptRecord.$_createMessage);
  static AutomationAttemptRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get runId => $_getSZ(0);
  @$pb.TagNumber(1)
  set runId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRunId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRunId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get attemptNo => $_getIZ(1);
  @$pb.TagNumber(2)
  set attemptNo($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAttemptNo() => $_has(1);
  @$pb.TagNumber(2)
  void clearAttemptNo() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientCmdId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientCmdId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientCmdId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientCmdId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get state => $_getSZ(4);
  @$pb.TagNumber(5)
  set state($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasState() => $_has(4);
  @$pb.TagNumber(5)
  void clearState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reasonCode => $_getSZ(5);
  @$pb.TagNumber(6)
  set reasonCode($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReasonCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearReasonCode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reasonMessage => $_getSZ(6);
  @$pb.TagNumber(7)
  set reasonMessage($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReasonMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearReasonMessage() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get startedUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set startedUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStartedUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearStartedUnixMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get finishedUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set finishedUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFinishedUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearFinishedUnixMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get durationMs => $_getI64(9);
  @$pb.TagNumber(10)
  set durationMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDurationMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearDurationMs() => $_clearField(10);
}

class AutomationRunDetail extends $pb.GeneratedMessage {
  factory AutomationRunDetail({
    AutomationRunSummary? run,
    $core.Iterable<AutomationAttemptRecord>? attempts,
  }) {
    final result = AutomationRunDetail._();
    if (run != null) result.run = run;
    if (attempts != null) result.attempts.addAll(attempts);
    return result;
  }

  AutomationRunDetail._();

  factory AutomationRunDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRunDetail()..mergeFromBuffer(data, registry);
  factory AutomationRunDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRunDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationRunDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationRunDetail.$_createMessage)
    ..aOM<AutomationRunSummary>(1, _omitFieldNames ? '' : 'run',
        subBuilder: AutomationRunSummary.$_createMessage)
    ..pPM<AutomationAttemptRecord>(2, _omitFieldNames ? '' : 'attempts',
        subBuilder: AutomationAttemptRecord.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRunDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRunDetail copyWith(void Function(AutomationRunDetail) updates) =>
      super.copyWith((message) => updates(message as AutomationRunDetail))
          as AutomationRunDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AutomationRunDetail() / AutomationRunDetail.new instead')
  static AutomationRunDetail create() => AutomationRunDetail._();
  static $pb.GeneratedMessage $_createMessage() => AutomationRunDetail._();
  @$core.override
  AutomationRunDetail createEmptyInstance() => AutomationRunDetail._();
  @$core.pragma('dart2js:noInline')
  static AutomationRunDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationRunDetail>(
          AutomationRunDetail.$_createMessage);
  static AutomationRunDetail? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRunSummary get run => $_getN(0);
  @$pb.TagNumber(1)
  set run(AutomationRunSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRun() => $_has(0);
  @$pb.TagNumber(1)
  void clearRun() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationRunSummary ensureRun() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<AutomationAttemptRecord> get attempts => $_getList(1);
}

class AutomationSchedule extends $pb.GeneratedMessage {
  factory AutomationSchedule({
    $core.String? scheduleId,
    $fixnum.Int64? revision,
    $core.bool? enabled,
    $core.String? title,
    AutomationTriggerKind? triggerKind,
    AutomationTimeRuleConfig? timeRule,
    AutomationGitTriggerConfig? gitTrigger,
    AutomationWebhookTriggerConfig? webhookTrigger,
    $fixnum.Int64? anchorUnixMs,
    $fixnum.Int64? nextUnixMs,
    AutomationSessionMode? sessionMode,
    $core.String? targetSessionId,
    $core.String? projectId,
    $core.String? workspaceRoot,
    $1.HarnessKind? harnessKind,
    $core.String? providerId,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.String? instructionText,
    $core.int? maxRetries,
    $core.String? busyPolicy,
    $core.Iterable<$fixnum.Int64>? upcomingUnixMs,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    AutomationRunSummary? latestRun,
    $core.String? accountId,
  }) {
    final result = AutomationSchedule._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (revision != null) result.revision = revision;
    if (enabled != null) result.enabled = enabled;
    if (title != null) result.title = title;
    if (triggerKind != null) result.triggerKind = triggerKind;
    if (timeRule != null) result.timeRule = timeRule;
    if (gitTrigger != null) result.gitTrigger = gitTrigger;
    if (webhookTrigger != null) result.webhookTrigger = webhookTrigger;
    if (anchorUnixMs != null) result.anchorUnixMs = anchorUnixMs;
    if (nextUnixMs != null) result.nextUnixMs = nextUnixMs;
    if (sessionMode != null) result.sessionMode = sessionMode;
    if (targetSessionId != null) result.targetSessionId = targetSessionId;
    if (projectId != null) result.projectId = projectId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (providerId != null) result.providerId = providerId;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (instructionText != null) result.instructionText = instructionText;
    if (maxRetries != null) result.maxRetries = maxRetries;
    if (busyPolicy != null) result.busyPolicy = busyPolicy;
    if (upcomingUnixMs != null) result.upcomingUnixMs.addAll(upcomingUnixMs);
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (latestRun != null) result.latestRun = latestRun;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  AutomationSchedule._();

  factory AutomationSchedule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationSchedule()..mergeFromBuffer(data, registry);
  factory AutomationSchedule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationSchedule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationSchedule',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationSchedule.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'enabled')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aE<AutomationTriggerKind>(5, _omitFieldNames ? '' : 'triggerKind',
        enumValues: AutomationTriggerKind.values)
    ..aOM<AutomationTimeRuleConfig>(6, _omitFieldNames ? '' : 'timeRule',
        subBuilder: AutomationTimeRuleConfig.$_createMessage)
    ..aOM<AutomationGitTriggerConfig>(7, _omitFieldNames ? '' : 'gitTrigger',
        subBuilder: AutomationGitTriggerConfig.$_createMessage)
    ..aOM<AutomationWebhookTriggerConfig>(
        8, _omitFieldNames ? '' : 'webhookTrigger',
        subBuilder: AutomationWebhookTriggerConfig.$_createMessage)
    ..aInt64(9, _omitFieldNames ? '' : 'anchorUnixMs')
    ..aInt64(10, _omitFieldNames ? '' : 'nextUnixMs')
    ..aE<AutomationSessionMode>(11, _omitFieldNames ? '' : 'sessionMode',
        enumValues: AutomationSessionMode.values)
    ..aOS(12, _omitFieldNames ? '' : 'targetSessionId')
    ..aOS(13, _omitFieldNames ? '' : 'projectId')
    ..aOS(14, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.HarnessKind>(15, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(16, _omitFieldNames ? '' : 'providerId')
    ..aOS(17, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(18, _omitFieldNames ? '' : 'modelId')
    ..aOS(19, _omitFieldNames ? '' : 'instructionText')
    ..aI(20, _omitFieldNames ? '' : 'maxRetries',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(21, _omitFieldNames ? '' : 'busyPolicy')
    ..p<$fixnum.Int64>(
        22, _omitFieldNames ? '' : 'upcomingUnixMs', $pb.PbFieldType.K6)
    ..aInt64(23, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(24, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOM<AutomationRunSummary>(25, _omitFieldNames ? '' : 'latestRun',
        subBuilder: AutomationRunSummary.$_createMessage)
    ..aOS(26, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationSchedule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationSchedule copyWith(void Function(AutomationSchedule) updates) =>
      super.copyWith((message) => updates(message as AutomationSchedule))
          as AutomationSchedule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AutomationSchedule() / AutomationSchedule.new instead')
  static AutomationSchedule create() => AutomationSchedule._();
  static $pb.GeneratedMessage $_createMessage() => AutomationSchedule._();
  @$core.override
  AutomationSchedule createEmptyInstance() => AutomationSchedule._();
  @$core.pragma('dart2js:noInline')
  static AutomationSchedule getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationSchedule>(
          AutomationSchedule.$_createMessage);
  static AutomationSchedule? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get enabled => $_getBF(2);
  @$pb.TagNumber(3)
  set enabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  AutomationTriggerKind get triggerKind => $_getN(4);
  @$pb.TagNumber(5)
  set triggerKind(AutomationTriggerKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTriggerKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearTriggerKind() => $_clearField(5);

  @$pb.TagNumber(6)
  AutomationTimeRuleConfig get timeRule => $_getN(5);
  @$pb.TagNumber(6)
  set timeRule(AutomationTimeRuleConfig value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeRule() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeRule() => $_clearField(6);
  @$pb.TagNumber(6)
  AutomationTimeRuleConfig ensureTimeRule() => $_ensure(5);

  @$pb.TagNumber(7)
  AutomationGitTriggerConfig get gitTrigger => $_getN(6);
  @$pb.TagNumber(7)
  set gitTrigger(AutomationGitTriggerConfig value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasGitTrigger() => $_has(6);
  @$pb.TagNumber(7)
  void clearGitTrigger() => $_clearField(7);
  @$pb.TagNumber(7)
  AutomationGitTriggerConfig ensureGitTrigger() => $_ensure(6);

  @$pb.TagNumber(8)
  AutomationWebhookTriggerConfig get webhookTrigger => $_getN(7);
  @$pb.TagNumber(8)
  set webhookTrigger(AutomationWebhookTriggerConfig value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasWebhookTrigger() => $_has(7);
  @$pb.TagNumber(8)
  void clearWebhookTrigger() => $_clearField(8);
  @$pb.TagNumber(8)
  AutomationWebhookTriggerConfig ensureWebhookTrigger() => $_ensure(7);

  @$pb.TagNumber(9)
  $fixnum.Int64 get anchorUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set anchorUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAnchorUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearAnchorUnixMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get nextUnixMs => $_getI64(9);
  @$pb.TagNumber(10)
  set nextUnixMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasNextUnixMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearNextUnixMs() => $_clearField(10);

  @$pb.TagNumber(11)
  AutomationSessionMode get sessionMode => $_getN(10);
  @$pb.TagNumber(11)
  set sessionMode(AutomationSessionMode value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSessionMode() => $_has(10);
  @$pb.TagNumber(11)
  void clearSessionMode() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get targetSessionId => $_getSZ(11);
  @$pb.TagNumber(12)
  set targetSessionId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTargetSessionId() => $_has(11);
  @$pb.TagNumber(12)
  void clearTargetSessionId() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get projectId => $_getSZ(12);
  @$pb.TagNumber(13)
  set projectId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasProjectId() => $_has(12);
  @$pb.TagNumber(13)
  void clearProjectId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get workspaceRoot => $_getSZ(13);
  @$pb.TagNumber(14)
  set workspaceRoot($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasWorkspaceRoot() => $_has(13);
  @$pb.TagNumber(14)
  void clearWorkspaceRoot() => $_clearField(14);

  @$pb.TagNumber(15)
  $1.HarnessKind get harnessKind => $_getN(14);
  @$pb.TagNumber(15)
  set harnessKind($1.HarnessKind value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasHarnessKind() => $_has(14);
  @$pb.TagNumber(15)
  void clearHarnessKind() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get providerId => $_getSZ(15);
  @$pb.TagNumber(16)
  set providerId($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasProviderId() => $_has(15);
  @$pb.TagNumber(16)
  void clearProviderId() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get modelProvider => $_getSZ(16);
  @$pb.TagNumber(17)
  set modelProvider($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasModelProvider() => $_has(16);
  @$pb.TagNumber(17)
  void clearModelProvider() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get modelId => $_getSZ(17);
  @$pb.TagNumber(18)
  set modelId($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasModelId() => $_has(17);
  @$pb.TagNumber(18)
  void clearModelId() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get instructionText => $_getSZ(18);
  @$pb.TagNumber(19)
  set instructionText($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasInstructionText() => $_has(18);
  @$pb.TagNumber(19)
  void clearInstructionText() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.int get maxRetries => $_getIZ(19);
  @$pb.TagNumber(20)
  set maxRetries($core.int value) => $_setUnsignedInt32(19, value);
  @$pb.TagNumber(20)
  $core.bool hasMaxRetries() => $_has(19);
  @$pb.TagNumber(20)
  void clearMaxRetries() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get busyPolicy => $_getSZ(20);
  @$pb.TagNumber(21)
  set busyPolicy($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasBusyPolicy() => $_has(20);
  @$pb.TagNumber(21)
  void clearBusyPolicy() => $_clearField(21);

  @$pb.TagNumber(22)
  $pb.PbList<$fixnum.Int64> get upcomingUnixMs => $_getList(21);

  @$pb.TagNumber(23)
  $fixnum.Int64 get createdUnixMs => $_getI64(22);
  @$pb.TagNumber(23)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(22, value);
  @$pb.TagNumber(23)
  $core.bool hasCreatedUnixMs() => $_has(22);
  @$pb.TagNumber(23)
  void clearCreatedUnixMs() => $_clearField(23);

  @$pb.TagNumber(24)
  $fixnum.Int64 get updatedUnixMs => $_getI64(23);
  @$pb.TagNumber(24)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(23, value);
  @$pb.TagNumber(24)
  $core.bool hasUpdatedUnixMs() => $_has(23);
  @$pb.TagNumber(24)
  void clearUpdatedUnixMs() => $_clearField(24);

  @$pb.TagNumber(25)
  AutomationRunSummary get latestRun => $_getN(24);
  @$pb.TagNumber(25)
  set latestRun(AutomationRunSummary value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasLatestRun() => $_has(24);
  @$pb.TagNumber(25)
  void clearLatestRun() => $_clearField(25);
  @$pb.TagNumber(25)
  AutomationRunSummary ensureLatestRun() => $_ensure(24);

  @$pb.TagNumber(26)
  $core.String get accountId => $_getSZ(25);
  @$pb.TagNumber(26)
  set accountId($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasAccountId() => $_has(25);
  @$pb.TagNumber(26)
  void clearAccountId() => $_clearField(26);
}

class ListAutomationsRequest extends $pb.GeneratedMessage {
  factory ListAutomationsRequest({
    $core.String? projectId,
    AutomationTriggerKind? triggerKind,
  }) {
    final result = ListAutomationsRequest._();
    if (projectId != null) result.projectId = projectId;
    if (triggerKind != null) result.triggerKind = triggerKind;
    return result;
  }

  ListAutomationsRequest._();

  factory ListAutomationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationsRequest()..mergeFromBuffer(data, registry);
  factory ListAutomationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAutomationsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListAutomationsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aE<AutomationTriggerKind>(2, _omitFieldNames ? '' : 'triggerKind',
        enumValues: AutomationTriggerKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationsRequest copyWith(
          void Function(ListAutomationsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAutomationsRequest))
          as ListAutomationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAutomationsRequest() / ListAutomationsRequest.new instead')
  static ListAutomationsRequest create() => ListAutomationsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListAutomationsRequest._();
  @$core.override
  ListAutomationsRequest createEmptyInstance() => ListAutomationsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListAutomationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAutomationsRequest>(
          ListAutomationsRequest.$_createMessage);
  static ListAutomationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  AutomationTriggerKind get triggerKind => $_getN(1);
  @$pb.TagNumber(2)
  set triggerKind(AutomationTriggerKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTriggerKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearTriggerKind() => $_clearField(2);
}

class ListAutomationsResponse extends $pb.GeneratedMessage {
  factory ListAutomationsResponse({
    $core.Iterable<AutomationSchedule>? schedules,
    $core.bool? automationEnabled,
    $core.bool? webhookEnabled,
    $core.String? webhookListenAddr,
    $core.int? activeRunCount,
    $core.int? maxConcurrentRuns,
  }) {
    final result = ListAutomationsResponse._();
    if (schedules != null) result.schedules.addAll(schedules);
    if (automationEnabled != null) result.automationEnabled = automationEnabled;
    if (webhookEnabled != null) result.webhookEnabled = webhookEnabled;
    if (webhookListenAddr != null) result.webhookListenAddr = webhookListenAddr;
    if (activeRunCount != null) result.activeRunCount = activeRunCount;
    if (maxConcurrentRuns != null) result.maxConcurrentRuns = maxConcurrentRuns;
    return result;
  }

  ListAutomationsResponse._();

  factory ListAutomationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationsResponse()..mergeFromBuffer(data, registry);
  factory ListAutomationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAutomationsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListAutomationsResponse.$_createMessage)
    ..pPM<AutomationSchedule>(1, _omitFieldNames ? '' : 'schedules',
        subBuilder: AutomationSchedule.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'automationEnabled')
    ..aOB(3, _omitFieldNames ? '' : 'webhookEnabled')
    ..aOS(4, _omitFieldNames ? '' : 'webhookListenAddr')
    ..aI(5, _omitFieldNames ? '' : 'activeRunCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'maxConcurrentRuns',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationsResponse copyWith(
          void Function(ListAutomationsResponse) updates) =>
      super.copyWith((message) => updates(message as ListAutomationsResponse))
          as ListAutomationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAutomationsResponse() / ListAutomationsResponse.new instead')
  static ListAutomationsResponse create() => ListAutomationsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListAutomationsResponse._();
  @$core.override
  ListAutomationsResponse createEmptyInstance() => ListAutomationsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListAutomationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAutomationsResponse>(
          ListAutomationsResponse.$_createMessage);
  static ListAutomationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AutomationSchedule> get schedules => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get automationEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set automationEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAutomationEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearAutomationEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get webhookEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set webhookEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWebhookEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearWebhookEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get webhookListenAddr => $_getSZ(3);
  @$pb.TagNumber(4)
  set webhookListenAddr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWebhookListenAddr() => $_has(3);
  @$pb.TagNumber(4)
  void clearWebhookListenAddr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get activeRunCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set activeRunCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActiveRunCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearActiveRunCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get maxConcurrentRuns => $_getIZ(5);
  @$pb.TagNumber(6)
  set maxConcurrentRuns($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxConcurrentRuns() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxConcurrentRuns() => $_clearField(6);
}

class GetAutomationRequest extends $pb.GeneratedMessage {
  factory GetAutomationRequest({
    $core.String? scheduleId,
  }) {
    final result = GetAutomationRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    return result;
  }

  GetAutomationRequest._();

  factory GetAutomationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRequest()..mergeFromBuffer(data, registry);
  factory GetAutomationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAutomationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetAutomationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRequest copyWith(void Function(GetAutomationRequest) updates) =>
      super.copyWith((message) => updates(message as GetAutomationRequest))
          as GetAutomationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAutomationRequest() / GetAutomationRequest.new instead')
  static GetAutomationRequest create() => GetAutomationRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetAutomationRequest._();
  @$core.override
  GetAutomationRequest createEmptyInstance() => GetAutomationRequest._();
  @$core.pragma('dart2js:noInline')
  static GetAutomationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAutomationRequest>(
          GetAutomationRequest.$_createMessage);
  static GetAutomationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);
}

class GetAutomationResponse extends $pb.GeneratedMessage {
  factory GetAutomationResponse({
    AutomationSchedule? schedule,
  }) {
    final result = GetAutomationResponse._();
    if (schedule != null) result.schedule = schedule;
    return result;
  }

  GetAutomationResponse._();

  factory GetAutomationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationResponse()..mergeFromBuffer(data, registry);
  factory GetAutomationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAutomationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetAutomationResponse.$_createMessage)
    ..aOM<AutomationSchedule>(1, _omitFieldNames ? '' : 'schedule',
        subBuilder: AutomationSchedule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationResponse copyWith(
          void Function(GetAutomationResponse) updates) =>
      super.copyWith((message) => updates(message as GetAutomationResponse))
          as GetAutomationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAutomationResponse() / GetAutomationResponse.new instead')
  static GetAutomationResponse create() => GetAutomationResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetAutomationResponse._();
  @$core.override
  GetAutomationResponse createEmptyInstance() => GetAutomationResponse._();
  @$core.pragma('dart2js:noInline')
  static GetAutomationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAutomationResponse>(
          GetAutomationResponse.$_createMessage);
  static GetAutomationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationSchedule get schedule => $_getN(0);
  @$pb.TagNumber(1)
  set schedule(AutomationSchedule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSchedule() => $_has(0);
  @$pb.TagNumber(1)
  void clearSchedule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationSchedule ensureSchedule() => $_ensure(0);
}

class CreateAutomationRequest extends $pb.GeneratedMessage {
  factory CreateAutomationRequest({
    AutomationScheduleInput? input,
  }) {
    final result = CreateAutomationRequest._();
    if (input != null) result.input = input;
    return result;
  }

  CreateAutomationRequest._();

  factory CreateAutomationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateAutomationRequest()..mergeFromBuffer(data, registry);
  factory CreateAutomationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateAutomationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateAutomationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateAutomationRequest.$_createMessage)
    ..aOM<AutomationScheduleInput>(1, _omitFieldNames ? '' : 'input',
        subBuilder: AutomationScheduleInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateAutomationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateAutomationRequest copyWith(
          void Function(CreateAutomationRequest) updates) =>
      super.copyWith((message) => updates(message as CreateAutomationRequest))
          as CreateAutomationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateAutomationRequest() / CreateAutomationRequest.new instead')
  static CreateAutomationRequest create() => CreateAutomationRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateAutomationRequest._();
  @$core.override
  CreateAutomationRequest createEmptyInstance() => CreateAutomationRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateAutomationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateAutomationRequest>(
          CreateAutomationRequest.$_createMessage);
  static CreateAutomationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationScheduleInput get input => $_getN(0);
  @$pb.TagNumber(1)
  set input(AutomationScheduleInput value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInput() => $_has(0);
  @$pb.TagNumber(1)
  void clearInput() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationScheduleInput ensureInput() => $_ensure(0);
}

class CreateAutomationResponse extends $pb.GeneratedMessage {
  factory CreateAutomationResponse({
    AutomationSchedule? schedule,
    $core.String? webhookSecret,
  }) {
    final result = CreateAutomationResponse._();
    if (schedule != null) result.schedule = schedule;
    if (webhookSecret != null) result.webhookSecret = webhookSecret;
    return result;
  }

  CreateAutomationResponse._();

  factory CreateAutomationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateAutomationResponse()..mergeFromBuffer(data, registry);
  factory CreateAutomationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateAutomationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateAutomationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateAutomationResponse.$_createMessage)
    ..aOM<AutomationSchedule>(1, _omitFieldNames ? '' : 'schedule',
        subBuilder: AutomationSchedule.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'webhookSecret')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateAutomationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateAutomationResponse copyWith(
          void Function(CreateAutomationResponse) updates) =>
      super.copyWith((message) => updates(message as CreateAutomationResponse))
          as CreateAutomationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateAutomationResponse() / CreateAutomationResponse.new instead')
  static CreateAutomationResponse create() => CreateAutomationResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateAutomationResponse._();
  @$core.override
  CreateAutomationResponse createEmptyInstance() =>
      CreateAutomationResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateAutomationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateAutomationResponse>(
          CreateAutomationResponse.$_createMessage);
  static CreateAutomationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationSchedule get schedule => $_getN(0);
  @$pb.TagNumber(1)
  set schedule(AutomationSchedule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSchedule() => $_has(0);
  @$pb.TagNumber(1)
  void clearSchedule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationSchedule ensureSchedule() => $_ensure(0);

  /// One-time plaintext webhook secret returned only at creation time for webhook-triggered schedules.
  @$pb.TagNumber(2)
  $core.String get webhookSecret => $_getSZ(1);
  @$pb.TagNumber(2)
  set webhookSecret($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWebhookSecret() => $_has(1);
  @$pb.TagNumber(2)
  void clearWebhookSecret() => $_clearField(2);
}

class UpdateAutomationRequest extends $pb.GeneratedMessage {
  factory UpdateAutomationRequest({
    $core.String? scheduleId,
    $fixnum.Int64? expectedRevision,
    AutomationScheduleInput? input,
  }) {
    final result = UpdateAutomationRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    if (input != null) result.input = input;
    return result;
  }

  UpdateAutomationRequest._();

  factory UpdateAutomationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAutomationRequest()..mergeFromBuffer(data, registry);
  factory UpdateAutomationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAutomationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAutomationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateAutomationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<AutomationScheduleInput>(3, _omitFieldNames ? '' : 'input',
        subBuilder: AutomationScheduleInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAutomationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAutomationRequest copyWith(
          void Function(UpdateAutomationRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateAutomationRequest))
          as UpdateAutomationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateAutomationRequest() / UpdateAutomationRequest.new instead')
  static UpdateAutomationRequest create() => UpdateAutomationRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateAutomationRequest._();
  @$core.override
  UpdateAutomationRequest createEmptyInstance() => UpdateAutomationRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateAutomationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAutomationRequest>(
          UpdateAutomationRequest.$_createMessage);
  static UpdateAutomationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  AutomationScheduleInput get input => $_getN(2);
  @$pb.TagNumber(3)
  set input(AutomationScheduleInput value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInput() => $_has(2);
  @$pb.TagNumber(3)
  void clearInput() => $_clearField(3);
  @$pb.TagNumber(3)
  AutomationScheduleInput ensureInput() => $_ensure(2);
}

class UpdateAutomationResponse extends $pb.GeneratedMessage {
  factory UpdateAutomationResponse({
    AutomationSchedule? schedule,
  }) {
    final result = UpdateAutomationResponse._();
    if (schedule != null) result.schedule = schedule;
    return result;
  }

  UpdateAutomationResponse._();

  factory UpdateAutomationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAutomationResponse()..mergeFromBuffer(data, registry);
  factory UpdateAutomationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAutomationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAutomationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateAutomationResponse.$_createMessage)
    ..aOM<AutomationSchedule>(1, _omitFieldNames ? '' : 'schedule',
        subBuilder: AutomationSchedule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAutomationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAutomationResponse copyWith(
          void Function(UpdateAutomationResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateAutomationResponse))
          as UpdateAutomationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateAutomationResponse() / UpdateAutomationResponse.new instead')
  static UpdateAutomationResponse create() => UpdateAutomationResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateAutomationResponse._();
  @$core.override
  UpdateAutomationResponse createEmptyInstance() =>
      UpdateAutomationResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateAutomationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAutomationResponse>(
          UpdateAutomationResponse.$_createMessage);
  static UpdateAutomationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationSchedule get schedule => $_getN(0);
  @$pb.TagNumber(1)
  set schedule(AutomationSchedule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSchedule() => $_has(0);
  @$pb.TagNumber(1)
  void clearSchedule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationSchedule ensureSchedule() => $_ensure(0);
}

class DeleteAutomationRequest extends $pb.GeneratedMessage {
  factory DeleteAutomationRequest({
    $core.String? scheduleId,
    $fixnum.Int64? expectedRevision,
  }) {
    final result = DeleteAutomationRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    return result;
  }

  DeleteAutomationRequest._();

  factory DeleteAutomationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAutomationRequest()..mergeFromBuffer(data, registry);
  factory DeleteAutomationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAutomationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAutomationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteAutomationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAutomationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAutomationRequest copyWith(
          void Function(DeleteAutomationRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteAutomationRequest))
          as DeleteAutomationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteAutomationRequest() / DeleteAutomationRequest.new instead')
  static DeleteAutomationRequest create() => DeleteAutomationRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteAutomationRequest._();
  @$core.override
  DeleteAutomationRequest createEmptyInstance() => DeleteAutomationRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteAutomationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAutomationRequest>(
          DeleteAutomationRequest.$_createMessage);
  static DeleteAutomationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);
}

class DeleteAutomationResponse extends $pb.GeneratedMessage {
  factory DeleteAutomationResponse({
    $core.bool? deleted,
    $core.String? scheduleId,
  }) {
    final result = DeleteAutomationResponse._();
    if (deleted != null) result.deleted = deleted;
    if (scheduleId != null) result.scheduleId = scheduleId;
    return result;
  }

  DeleteAutomationResponse._();

  factory DeleteAutomationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAutomationResponse()..mergeFromBuffer(data, registry);
  factory DeleteAutomationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAutomationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAutomationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteAutomationResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOS(2, _omitFieldNames ? '' : 'scheduleId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAutomationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAutomationResponse copyWith(
          void Function(DeleteAutomationResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteAutomationResponse))
          as DeleteAutomationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteAutomationResponse() / DeleteAutomationResponse.new instead')
  static DeleteAutomationResponse create() => DeleteAutomationResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteAutomationResponse._();
  @$core.override
  DeleteAutomationResponse createEmptyInstance() =>
      DeleteAutomationResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteAutomationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAutomationResponse>(
          DeleteAutomationResponse.$_createMessage);
  static DeleteAutomationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scheduleId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scheduleId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScheduleId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScheduleId() => $_clearField(2);
}

class PreviewAutomationScheduleRequest extends $pb.GeneratedMessage {
  factory PreviewAutomationScheduleRequest({
    AutomationTimeRuleConfig? timeRule,
    $core.int? count,
  }) {
    final result = PreviewAutomationScheduleRequest._();
    if (timeRule != null) result.timeRule = timeRule;
    if (count != null) result.count = count;
    return result;
  }

  PreviewAutomationScheduleRequest._();

  factory PreviewAutomationScheduleRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewAutomationScheduleRequest()..mergeFromBuffer(data, registry);
  factory PreviewAutomationScheduleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewAutomationScheduleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewAutomationScheduleRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewAutomationScheduleRequest.$_createMessage)
    ..aOM<AutomationTimeRuleConfig>(1, _omitFieldNames ? '' : 'timeRule',
        subBuilder: AutomationTimeRuleConfig.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'count', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewAutomationScheduleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewAutomationScheduleRequest copyWith(
          void Function(PreviewAutomationScheduleRequest) updates) =>
      super.copyWith(
              (message) => updates(message as PreviewAutomationScheduleRequest))
          as PreviewAutomationScheduleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PreviewAutomationScheduleRequest() / PreviewAutomationScheduleRequest.new instead')
  static PreviewAutomationScheduleRequest create() =>
      PreviewAutomationScheduleRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      PreviewAutomationScheduleRequest._();
  @$core.override
  PreviewAutomationScheduleRequest createEmptyInstance() =>
      PreviewAutomationScheduleRequest._();
  @$core.pragma('dart2js:noInline')
  static PreviewAutomationScheduleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewAutomationScheduleRequest>(
          PreviewAutomationScheduleRequest.$_createMessage);
  static PreviewAutomationScheduleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationTimeRuleConfig get timeRule => $_getN(0);
  @$pb.TagNumber(1)
  set timeRule(AutomationTimeRuleConfig value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTimeRule() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimeRule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationTimeRuleConfig ensureTimeRule() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get count => $_getIZ(1);
  @$pb.TagNumber(2)
  set count($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearCount() => $_clearField(2);
}

class PreviewAutomationScheduleResponse extends $pb.GeneratedMessage {
  factory PreviewAutomationScheduleResponse({
    $core.bool? valid,
    $core.String? errorMessage,
    $core.Iterable<$fixnum.Int64>? upcomingUnixMs,
    $core.Iterable<$core.String>? timezoneOffsets,
  }) {
    final result = PreviewAutomationScheduleResponse._();
    if (valid != null) result.valid = valid;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (upcomingUnixMs != null) result.upcomingUnixMs.addAll(upcomingUnixMs);
    if (timezoneOffsets != null) result.timezoneOffsets.addAll(timezoneOffsets);
    return result;
  }

  PreviewAutomationScheduleResponse._();

  factory PreviewAutomationScheduleResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewAutomationScheduleResponse()..mergeFromBuffer(data, registry);
  factory PreviewAutomationScheduleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewAutomationScheduleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewAutomationScheduleResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewAutomationScheduleResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'valid')
    ..aOS(2, _omitFieldNames ? '' : 'errorMessage')
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'upcomingUnixMs', $pb.PbFieldType.K6)
    ..pPS(4, _omitFieldNames ? '' : 'timezoneOffsets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewAutomationScheduleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewAutomationScheduleResponse copyWith(
          void Function(PreviewAutomationScheduleResponse) updates) =>
      super.copyWith((message) =>
              updates(message as PreviewAutomationScheduleResponse))
          as PreviewAutomationScheduleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PreviewAutomationScheduleResponse() / PreviewAutomationScheduleResponse.new instead')
  static PreviewAutomationScheduleResponse create() =>
      PreviewAutomationScheduleResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      PreviewAutomationScheduleResponse._();
  @$core.override
  PreviewAutomationScheduleResponse createEmptyInstance() =>
      PreviewAutomationScheduleResponse._();
  @$core.pragma('dart2js:noInline')
  static PreviewAutomationScheduleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewAutomationScheduleResponse>(
          PreviewAutomationScheduleResponse.$_createMessage);
  static PreviewAutomationScheduleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get valid => $_getBF(0);
  @$pb.TagNumber(1)
  set valid($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValid() => $_has(0);
  @$pb.TagNumber(1)
  void clearValid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get errorMessage => $_getSZ(1);
  @$pb.TagNumber(2)
  set errorMessage($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasErrorMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearErrorMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get upcomingUnixMs => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get timezoneOffsets => $_getList(3);
}

class RunAutomationRequest extends $pb.GeneratedMessage {
  factory RunAutomationRequest({
    $core.String? scheduleId,
    $core.String? requestId,
    $fixnum.Int64? expectedRevision,
  }) {
    final result = RunAutomationRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (requestId != null) result.requestId = requestId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    return result;
  }

  RunAutomationRequest._();

  factory RunAutomationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunAutomationRequest()..mergeFromBuffer(data, registry);
  factory RunAutomationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunAutomationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunAutomationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RunAutomationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..aOS(2, _omitFieldNames ? '' : 'requestId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunAutomationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunAutomationRequest copyWith(void Function(RunAutomationRequest) updates) =>
      super.copyWith((message) => updates(message as RunAutomationRequest))
          as RunAutomationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RunAutomationRequest() / RunAutomationRequest.new instead')
  static RunAutomationRequest create() => RunAutomationRequest._();
  static $pb.GeneratedMessage $_createMessage() => RunAutomationRequest._();
  @$core.override
  RunAutomationRequest createEmptyInstance() => RunAutomationRequest._();
  @$core.pragma('dart2js:noInline')
  static RunAutomationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunAutomationRequest>(
          RunAutomationRequest.$_createMessage);
  static RunAutomationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get requestId => $_getSZ(1);
  @$pb.TagNumber(2)
  set requestId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRequestId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRequestId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedRevision => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedRevision() => $_clearField(3);
}

class RunAutomationResponse extends $pb.GeneratedMessage {
  factory RunAutomationResponse({
    AutomationRunSummary? run,
    $core.bool? deduplicated,
  }) {
    final result = RunAutomationResponse._();
    if (run != null) result.run = run;
    if (deduplicated != null) result.deduplicated = deduplicated;
    return result;
  }

  RunAutomationResponse._();

  factory RunAutomationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunAutomationResponse()..mergeFromBuffer(data, registry);
  factory RunAutomationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunAutomationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunAutomationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RunAutomationResponse.$_createMessage)
    ..aOM<AutomationRunSummary>(1, _omitFieldNames ? '' : 'run',
        subBuilder: AutomationRunSummary.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'deduplicated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunAutomationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunAutomationResponse copyWith(
          void Function(RunAutomationResponse) updates) =>
      super.copyWith((message) => updates(message as RunAutomationResponse))
          as RunAutomationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RunAutomationResponse() / RunAutomationResponse.new instead')
  static RunAutomationResponse create() => RunAutomationResponse._();
  static $pb.GeneratedMessage $_createMessage() => RunAutomationResponse._();
  @$core.override
  RunAutomationResponse createEmptyInstance() => RunAutomationResponse._();
  @$core.pragma('dart2js:noInline')
  static RunAutomationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunAutomationResponse>(
          RunAutomationResponse.$_createMessage);
  static RunAutomationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRunSummary get run => $_getN(0);
  @$pb.TagNumber(1)
  set run(AutomationRunSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRun() => $_has(0);
  @$pb.TagNumber(1)
  void clearRun() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationRunSummary ensureRun() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get deduplicated => $_getBF(1);
  @$pb.TagNumber(2)
  set deduplicated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeduplicated() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeduplicated() => $_clearField(2);
}

class ListAutomationRunsRequest extends $pb.GeneratedMessage {
  factory ListAutomationRunsRequest({
    $core.String? scheduleId,
    $core.int? limit,
    $core.String? cursor,
  }) {
    final result = ListAutomationRunsRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (limit != null) result.limit = limit;
    if (cursor != null) result.cursor = cursor;
    return result;
  }

  ListAutomationRunsRequest._();

  factory ListAutomationRunsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationRunsRequest()..mergeFromBuffer(data, registry);
  factory ListAutomationRunsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationRunsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAutomationRunsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListAutomationRunsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..aI(2, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'cursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationRunsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationRunsRequest copyWith(
          void Function(ListAutomationRunsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAutomationRunsRequest))
          as ListAutomationRunsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAutomationRunsRequest() / ListAutomationRunsRequest.new instead')
  static ListAutomationRunsRequest create() => ListAutomationRunsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListAutomationRunsRequest._();
  @$core.override
  ListAutomationRunsRequest createEmptyInstance() =>
      ListAutomationRunsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListAutomationRunsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAutomationRunsRequest>(
          ListAutomationRunsRequest.$_createMessage);
  static ListAutomationRunsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set cursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearCursor() => $_clearField(3);
}

class ListAutomationRunsResponse extends $pb.GeneratedMessage {
  factory ListAutomationRunsResponse({
    $core.Iterable<AutomationRunSummary>? runs,
    $core.String? nextCursor,
  }) {
    final result = ListAutomationRunsResponse._();
    if (runs != null) result.runs.addAll(runs);
    if (nextCursor != null) result.nextCursor = nextCursor;
    return result;
  }

  ListAutomationRunsResponse._();

  factory ListAutomationRunsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationRunsResponse()..mergeFromBuffer(data, registry);
  factory ListAutomationRunsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAutomationRunsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAutomationRunsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListAutomationRunsResponse.$_createMessage)
    ..pPM<AutomationRunSummary>(1, _omitFieldNames ? '' : 'runs',
        subBuilder: AutomationRunSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextCursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationRunsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAutomationRunsResponse copyWith(
          void Function(ListAutomationRunsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListAutomationRunsResponse))
          as ListAutomationRunsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAutomationRunsResponse() / ListAutomationRunsResponse.new instead')
  static ListAutomationRunsResponse create() => ListAutomationRunsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListAutomationRunsResponse._();
  @$core.override
  ListAutomationRunsResponse createEmptyInstance() =>
      ListAutomationRunsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListAutomationRunsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAutomationRunsResponse>(
          ListAutomationRunsResponse.$_createMessage);
  static ListAutomationRunsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AutomationRunSummary> get runs => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextCursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextCursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextCursor() => $_clearField(2);
}

class GetAutomationRunRequest extends $pb.GeneratedMessage {
  factory GetAutomationRunRequest({
    $core.String? runId,
  }) {
    final result = GetAutomationRunRequest._();
    if (runId != null) result.runId = runId;
    return result;
  }

  GetAutomationRunRequest._();

  factory GetAutomationRunRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRunRequest()..mergeFromBuffer(data, registry);
  factory GetAutomationRunRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRunRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAutomationRunRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetAutomationRunRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'runId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRunRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRunRequest copyWith(
          void Function(GetAutomationRunRequest) updates) =>
      super.copyWith((message) => updates(message as GetAutomationRunRequest))
          as GetAutomationRunRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAutomationRunRequest() / GetAutomationRunRequest.new instead')
  static GetAutomationRunRequest create() => GetAutomationRunRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetAutomationRunRequest._();
  @$core.override
  GetAutomationRunRequest createEmptyInstance() => GetAutomationRunRequest._();
  @$core.pragma('dart2js:noInline')
  static GetAutomationRunRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAutomationRunRequest>(
          GetAutomationRunRequest.$_createMessage);
  static GetAutomationRunRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get runId => $_getSZ(0);
  @$pb.TagNumber(1)
  set runId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRunId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRunId() => $_clearField(1);
}

class GetAutomationRunResponse extends $pb.GeneratedMessage {
  factory GetAutomationRunResponse({
    AutomationRunDetail? detail,
  }) {
    final result = GetAutomationRunResponse._();
    if (detail != null) result.detail = detail;
    return result;
  }

  GetAutomationRunResponse._();

  factory GetAutomationRunResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRunResponse()..mergeFromBuffer(data, registry);
  factory GetAutomationRunResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAutomationRunResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAutomationRunResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetAutomationRunResponse.$_createMessage)
    ..aOM<AutomationRunDetail>(1, _omitFieldNames ? '' : 'detail',
        subBuilder: AutomationRunDetail.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRunResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAutomationRunResponse copyWith(
          void Function(GetAutomationRunResponse) updates) =>
      super.copyWith((message) => updates(message as GetAutomationRunResponse))
          as GetAutomationRunResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAutomationRunResponse() / GetAutomationRunResponse.new instead')
  static GetAutomationRunResponse create() => GetAutomationRunResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetAutomationRunResponse._();
  @$core.override
  GetAutomationRunResponse createEmptyInstance() =>
      GetAutomationRunResponse._();
  @$core.pragma('dart2js:noInline')
  static GetAutomationRunResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAutomationRunResponse>(
          GetAutomationRunResponse.$_createMessage);
  static GetAutomationRunResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRunDetail get detail => $_getN(0);
  @$pb.TagNumber(1)
  set detail(AutomationRunDetail value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetail() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetail() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationRunDetail ensureDetail() => $_ensure(0);
}

class RotateAutomationWebhookSecretRequest extends $pb.GeneratedMessage {
  factory RotateAutomationWebhookSecretRequest({
    $core.String? scheduleId,
    $fixnum.Int64? expectedRevision,
  }) {
    final result = RotateAutomationWebhookSecretRequest._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    return result;
  }

  RotateAutomationWebhookSecretRequest._();

  factory RotateAutomationWebhookSecretRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateAutomationWebhookSecretRequest()..mergeFromBuffer(data, registry);
  factory RotateAutomationWebhookSecretRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateAutomationWebhookSecretRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RotateAutomationWebhookSecretRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RotateAutomationWebhookSecretRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateAutomationWebhookSecretRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateAutomationWebhookSecretRequest copyWith(
          void Function(RotateAutomationWebhookSecretRequest) updates) =>
      super.copyWith((message) =>
              updates(message as RotateAutomationWebhookSecretRequest))
          as RotateAutomationWebhookSecretRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RotateAutomationWebhookSecretRequest() / RotateAutomationWebhookSecretRequest.new instead')
  static RotateAutomationWebhookSecretRequest create() =>
      RotateAutomationWebhookSecretRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RotateAutomationWebhookSecretRequest._();
  @$core.override
  RotateAutomationWebhookSecretRequest createEmptyInstance() =>
      RotateAutomationWebhookSecretRequest._();
  @$core.pragma('dart2js:noInline')
  static RotateAutomationWebhookSecretRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RotateAutomationWebhookSecretRequest>(
          RotateAutomationWebhookSecretRequest.$_createMessage);
  static RotateAutomationWebhookSecretRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);
}

class RotateAutomationWebhookSecretResponse extends $pb.GeneratedMessage {
  factory RotateAutomationWebhookSecretResponse({
    AutomationSchedule? schedule,
    $core.String? webhookSecret,
  }) {
    final result = RotateAutomationWebhookSecretResponse._();
    if (schedule != null) result.schedule = schedule;
    if (webhookSecret != null) result.webhookSecret = webhookSecret;
    return result;
  }

  RotateAutomationWebhookSecretResponse._();

  factory RotateAutomationWebhookSecretResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateAutomationWebhookSecretResponse()..mergeFromBuffer(data, registry);
  factory RotateAutomationWebhookSecretResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateAutomationWebhookSecretResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RotateAutomationWebhookSecretResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance:
          RotateAutomationWebhookSecretResponse.$_createMessage)
    ..aOM<AutomationSchedule>(1, _omitFieldNames ? '' : 'schedule',
        subBuilder: AutomationSchedule.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'webhookSecret')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateAutomationWebhookSecretResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateAutomationWebhookSecretResponse copyWith(
          void Function(RotateAutomationWebhookSecretResponse) updates) =>
      super.copyWith((message) =>
              updates(message as RotateAutomationWebhookSecretResponse))
          as RotateAutomationWebhookSecretResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RotateAutomationWebhookSecretResponse() / RotateAutomationWebhookSecretResponse.new instead')
  static RotateAutomationWebhookSecretResponse create() =>
      RotateAutomationWebhookSecretResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RotateAutomationWebhookSecretResponse._();
  @$core.override
  RotateAutomationWebhookSecretResponse createEmptyInstance() =>
      RotateAutomationWebhookSecretResponse._();
  @$core.pragma('dart2js:noInline')
  static RotateAutomationWebhookSecretResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RotateAutomationWebhookSecretResponse>(
          RotateAutomationWebhookSecretResponse.$_createMessage);
  static RotateAutomationWebhookSecretResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationSchedule get schedule => $_getN(0);
  @$pb.TagNumber(1)
  set schedule(AutomationSchedule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSchedule() => $_has(0);
  @$pb.TagNumber(1)
  void clearSchedule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationSchedule ensureSchedule() => $_ensure(0);

  /// One-time plaintext secret returned only on rotation; never echoed again.
  @$pb.TagNumber(2)
  $core.String get webhookSecret => $_getSZ(1);
  @$pb.TagNumber(2)
  set webhookSecret($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWebhookSecret() => $_has(1);
  @$pb.TagNumber(2)
  void clearWebhookSecret() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
