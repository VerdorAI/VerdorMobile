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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'common.pbenum.dart';

/// HarnessCapabilities declares honest runtime capabilities of a harness.
class HarnessCapabilities extends $pb.GeneratedMessage {
  factory HarnessCapabilities({
    $core.bool? supportsSteer,
    $core.bool? supportsFollowUp,
    $core.bool? supportsApprovalRewrite,
    $core.bool? supportsCheckpointUndo,
    $core.bool? usesCoreModelCatalog,
    $core.bool? supportsSessionResume,
    $core.bool? supportsStreaming,
    $core.bool? supportsToolApproval,
    $core.bool? supportsSkillIsolation,
    $core.bool? supportsMcpOverride,
    $core.bool? supportsSessionFork,
    $core.bool? supportsQueueControl,
    $core.bool? supportsStructuredUiPrompt,
    $core.bool? supportsConversationRollback,
    $core.bool? daemonFollowUp,
    $core.bool? supportsCrossProviderContinuation,
    $core.bool? supportsNativeModelSwitch,
    SteerCapability? steerCapability,
    PromptImageCapability? promptImageCapability,
  }) {
    final result = HarnessCapabilities._();
    if (supportsSteer != null) result.supportsSteer = supportsSteer;
    if (supportsFollowUp != null) result.supportsFollowUp = supportsFollowUp;
    if (supportsApprovalRewrite != null)
      result.supportsApprovalRewrite = supportsApprovalRewrite;
    if (supportsCheckpointUndo != null)
      result.supportsCheckpointUndo = supportsCheckpointUndo;
    if (usesCoreModelCatalog != null)
      result.usesCoreModelCatalog = usesCoreModelCatalog;
    if (supportsSessionResume != null)
      result.supportsSessionResume = supportsSessionResume;
    if (supportsStreaming != null) result.supportsStreaming = supportsStreaming;
    if (supportsToolApproval != null)
      result.supportsToolApproval = supportsToolApproval;
    if (supportsSkillIsolation != null)
      result.supportsSkillIsolation = supportsSkillIsolation;
    if (supportsMcpOverride != null)
      result.supportsMcpOverride = supportsMcpOverride;
    if (supportsSessionFork != null)
      result.supportsSessionFork = supportsSessionFork;
    if (supportsQueueControl != null)
      result.supportsQueueControl = supportsQueueControl;
    if (supportsStructuredUiPrompt != null)
      result.supportsStructuredUiPrompt = supportsStructuredUiPrompt;
    if (supportsConversationRollback != null)
      result.supportsConversationRollback = supportsConversationRollback;
    if (daemonFollowUp != null) result.daemonFollowUp = daemonFollowUp;
    if (supportsCrossProviderContinuation != null)
      result.supportsCrossProviderContinuation =
          supportsCrossProviderContinuation;
    if (supportsNativeModelSwitch != null)
      result.supportsNativeModelSwitch = supportsNativeModelSwitch;
    if (steerCapability != null) result.steerCapability = steerCapability;
    if (promptImageCapability != null)
      result.promptImageCapability = promptImageCapability;
    return result;
  }

  HarnessCapabilities._();

  factory HarnessCapabilities.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCapabilities()..mergeFromBuffer(data, registry);
  factory HarnessCapabilities.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCapabilities()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessCapabilities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessCapabilities.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'supportsSteer')
    ..aOB(2, _omitFieldNames ? '' : 'supportsFollowUp')
    ..aOB(3, _omitFieldNames ? '' : 'supportsApprovalRewrite')
    ..aOB(4, _omitFieldNames ? '' : 'supportsCheckpointUndo')
    ..aOB(5, _omitFieldNames ? '' : 'usesCoreModelCatalog')
    ..aOB(6, _omitFieldNames ? '' : 'supportsSessionResume')
    ..aOB(7, _omitFieldNames ? '' : 'supportsStreaming')
    ..aOB(8, _omitFieldNames ? '' : 'supportsToolApproval')
    ..aOB(9, _omitFieldNames ? '' : 'supportsSkillIsolation')
    ..aOB(10, _omitFieldNames ? '' : 'supportsMcpOverride')
    ..aOB(11, _omitFieldNames ? '' : 'supportsSessionFork')
    ..aOB(12, _omitFieldNames ? '' : 'supportsQueueControl')
    ..aOB(13, _omitFieldNames ? '' : 'supportsStructuredUiPrompt')
    ..aOB(16, _omitFieldNames ? '' : 'supportsConversationRollback')
    ..aOB(17, _omitFieldNames ? '' : 'daemonFollowUp')
    ..aOB(18, _omitFieldNames ? '' : 'supportsCrossProviderContinuation')
    ..aOB(19, _omitFieldNames ? '' : 'supportsNativeModelSwitch')
    ..aE<SteerCapability>(20, _omitFieldNames ? '' : 'steerCapability',
        enumValues: SteerCapability.values)
    ..aE<PromptImageCapability>(
        22, _omitFieldNames ? '' : 'promptImageCapability',
        enumValues: PromptImageCapability.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCapabilities clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCapabilities copyWith(void Function(HarnessCapabilities) updates) =>
      super.copyWith((message) => updates(message as HarnessCapabilities))
          as HarnessCapabilities;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use HarnessCapabilities() / HarnessCapabilities.new instead')
  static HarnessCapabilities create() => HarnessCapabilities._();
  static $pb.GeneratedMessage $_createMessage() => HarnessCapabilities._();
  @$core.override
  HarnessCapabilities createEmptyInstance() => HarnessCapabilities._();
  @$core.pragma('dart2js:noInline')
  static HarnessCapabilities getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessCapabilities>(
          HarnessCapabilities.$_createMessage);
  static HarnessCapabilities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get supportsSteer => $_getBF(0);
  @$pb.TagNumber(1)
  set supportsSteer($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSupportsSteer() => $_has(0);
  @$pb.TagNumber(1)
  void clearSupportsSteer() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get supportsFollowUp => $_getBF(1);
  @$pb.TagNumber(2)
  set supportsFollowUp($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSupportsFollowUp() => $_has(1);
  @$pb.TagNumber(2)
  void clearSupportsFollowUp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get supportsApprovalRewrite => $_getBF(2);
  @$pb.TagNumber(3)
  set supportsApprovalRewrite($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSupportsApprovalRewrite() => $_has(2);
  @$pb.TagNumber(3)
  void clearSupportsApprovalRewrite() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get supportsCheckpointUndo => $_getBF(3);
  @$pb.TagNumber(4)
  set supportsCheckpointUndo($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSupportsCheckpointUndo() => $_has(3);
  @$pb.TagNumber(4)
  void clearSupportsCheckpointUndo() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get usesCoreModelCatalog => $_getBF(4);
  @$pb.TagNumber(5)
  set usesCoreModelCatalog($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUsesCoreModelCatalog() => $_has(4);
  @$pb.TagNumber(5)
  void clearUsesCoreModelCatalog() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get supportsSessionResume => $_getBF(5);
  @$pb.TagNumber(6)
  set supportsSessionResume($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSupportsSessionResume() => $_has(5);
  @$pb.TagNumber(6)
  void clearSupportsSessionResume() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get supportsStreaming => $_getBF(6);
  @$pb.TagNumber(7)
  set supportsStreaming($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSupportsStreaming() => $_has(6);
  @$pb.TagNumber(7)
  void clearSupportsStreaming() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get supportsToolApproval => $_getBF(7);
  @$pb.TagNumber(8)
  set supportsToolApproval($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupportsToolApproval() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupportsToolApproval() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get supportsSkillIsolation => $_getBF(8);
  @$pb.TagNumber(9)
  set supportsSkillIsolation($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSupportsSkillIsolation() => $_has(8);
  @$pb.TagNumber(9)
  void clearSupportsSkillIsolation() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get supportsMcpOverride => $_getBF(9);
  @$pb.TagNumber(10)
  set supportsMcpOverride($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSupportsMcpOverride() => $_has(9);
  @$pb.TagNumber(10)
  void clearSupportsMcpOverride() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get supportsSessionFork => $_getBF(10);
  @$pb.TagNumber(11)
  set supportsSessionFork($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSupportsSessionFork() => $_has(10);
  @$pb.TagNumber(11)
  void clearSupportsSessionFork() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get supportsQueueControl => $_getBF(11);
  @$pb.TagNumber(12)
  set supportsQueueControl($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSupportsQueueControl() => $_has(11);
  @$pb.TagNumber(12)
  void clearSupportsQueueControl() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get supportsStructuredUiPrompt => $_getBF(12);
  @$pb.TagNumber(13)
  set supportsStructuredUiPrompt($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSupportsStructuredUiPrompt() => $_has(12);
  @$pb.TagNumber(13)
  void clearSupportsStructuredUiPrompt() => $_clearField(13);

  /// Field 16 is reserved for zero-loss conversation rollback (design/0040).
  @$pb.TagNumber(16)
  $core.bool get supportsConversationRollback => $_getBF(13);
  @$pb.TagNumber(16)
  set supportsConversationRollback($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(16)
  $core.bool hasSupportsConversationRollback() => $_has(13);
  @$pb.TagNumber(16)
  void clearSupportsConversationRollback() => $_clearField(16);

  /// Follow-ups are held by the session actor until the entire turn completes.
  @$pb.TagNumber(17)
  $core.bool get daemonFollowUp => $_getBF(14);
  @$pb.TagNumber(17)
  set daemonFollowUp($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(17)
  $core.bool hasDaemonFollowUp() => $_has(14);
  @$pb.TagNumber(17)
  void clearDaemonFollowUp() => $_clearField(17);

  /// Field 18..19 reserved for cross-provider continuation (design/0050).
  @$pb.TagNumber(18)
  $core.bool get supportsCrossProviderContinuation => $_getBF(15);
  @$pb.TagNumber(18)
  set supportsCrossProviderContinuation($core.bool value) =>
      $_setBool(15, value);
  @$pb.TagNumber(18)
  $core.bool hasSupportsCrossProviderContinuation() => $_has(15);
  @$pb.TagNumber(18)
  void clearSupportsCrossProviderContinuation() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get supportsNativeModelSwitch => $_getBF(16);
  @$pb.TagNumber(19)
  set supportsNativeModelSwitch($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(19)
  $core.bool hasSupportsNativeModelSwitch() => $_has(16);
  @$pb.TagNumber(19)
  void clearSupportsNativeModelSwitch() => $_clearField(19);

  /// Explicit 4-tier steer capability classification (BUG 0096).
  @$pb.TagNumber(20)
  SteerCapability get steerCapability => $_getN(17);
  @$pb.TagNumber(20)
  set steerCapability(SteerCapability value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasSteerCapability() => $_has(17);
  @$pb.TagNumber(20)
  void clearSteerCapability() => $_clearField(20);

  /// Field 21 is reserved for ephemeral completion (design/0092).
  /// Honest tri-state runtime support for inline image prompt input (BUG 0206).
  @$pb.TagNumber(22)
  PromptImageCapability get promptImageCapability => $_getN(18);
  @$pb.TagNumber(22)
  set promptImageCapability(PromptImageCapability value) =>
      $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasPromptImageCapability() => $_has(18);
  @$pb.TagNumber(22)
  void clearPromptImageCapability() => $_clearField(22);
}

/// HarnessAuthMethod describes an advertised ACP authentication method.
class HarnessAuthMethod extends $pb.GeneratedMessage {
  factory HarnessAuthMethod({
    $core.String? id,
    $core.String? name,
    $core.String? description,
    $core.String? type,
  }) {
    final result = HarnessAuthMethod._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (type != null) result.type = type;
    return result;
  }

  HarnessAuthMethod._();

  factory HarnessAuthMethod.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessAuthMethod()..mergeFromBuffer(data, registry);
  factory HarnessAuthMethod.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessAuthMethod()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessAuthMethod',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessAuthMethod.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessAuthMethod clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessAuthMethod copyWith(void Function(HarnessAuthMethod) updates) =>
      super.copyWith((message) => updates(message as HarnessAuthMethod))
          as HarnessAuthMethod;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HarnessAuthMethod() / HarnessAuthMethod.new instead')
  static HarnessAuthMethod create() => HarnessAuthMethod._();
  static $pb.GeneratedMessage $_createMessage() => HarnessAuthMethod._();
  @$core.override
  HarnessAuthMethod createEmptyInstance() => HarnessAuthMethod._();
  @$core.pragma('dart2js:noInline')
  static HarnessAuthMethod getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HarnessAuthMethod>(
          HarnessAuthMethod.$_createMessage);
  static HarnessAuthMethod? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);
}

/// HarnessAccountSummary exposes redacted non-secret metadata for one configured harness account.
class HarnessAccountSummary extends $pb.GeneratedMessage {
  factory HarnessAccountSummary({
    $core.String? accountId,
    $core.String? providerId,
    $core.String? label,
    HarnessAccountKind? kind,
    $core.String? authMode,
    $core.bool? enabled,
    $core.bool? isDefault,
    HarnessAuthState? authState,
    $core.String? maskedIdentity,
    $core.String? planLabel,
    $core.Iterable<HarnessAuthMethod>? authMethods,
    $core.bool? supportsLogout,
    $core.Iterable<$core.String>? envKeys,
    $core.String? authHint,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? lastUsedUnixMs,
  }) {
    final result = HarnessAccountSummary._();
    if (accountId != null) result.accountId = accountId;
    if (providerId != null) result.providerId = providerId;
    if (label != null) result.label = label;
    if (kind != null) result.kind = kind;
    if (authMode != null) result.authMode = authMode;
    if (enabled != null) result.enabled = enabled;
    if (isDefault != null) result.isDefault = isDefault;
    if (authState != null) result.authState = authState;
    if (maskedIdentity != null) result.maskedIdentity = maskedIdentity;
    if (planLabel != null) result.planLabel = planLabel;
    if (authMethods != null) result.authMethods.addAll(authMethods);
    if (supportsLogout != null) result.supportsLogout = supportsLogout;
    if (envKeys != null) result.envKeys.addAll(envKeys);
    if (authHint != null) result.authHint = authHint;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (lastUsedUnixMs != null) result.lastUsedUnixMs = lastUsedUnixMs;
    return result;
  }

  HarnessAccountSummary._();

  factory HarnessAccountSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessAccountSummary()..mergeFromBuffer(data, registry);
  factory HarnessAccountSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessAccountSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessAccountSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessAccountSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'accountId')
    ..aOS(2, _omitFieldNames ? '' : 'providerId')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aE<HarnessAccountKind>(4, _omitFieldNames ? '' : 'kind',
        enumValues: HarnessAccountKind.values)
    ..aOS(5, _omitFieldNames ? '' : 'authMode')
    ..aOB(6, _omitFieldNames ? '' : 'enabled')
    ..aOB(7, _omitFieldNames ? '' : 'isDefault')
    ..aE<HarnessAuthState>(8, _omitFieldNames ? '' : 'authState',
        enumValues: HarnessAuthState.values)
    ..aOS(9, _omitFieldNames ? '' : 'maskedIdentity')
    ..aOS(10, _omitFieldNames ? '' : 'planLabel')
    ..pPM<HarnessAuthMethod>(11, _omitFieldNames ? '' : 'authMethods',
        subBuilder: HarnessAuthMethod.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'supportsLogout')
    ..pPS(13, _omitFieldNames ? '' : 'envKeys')
    ..aOS(14, _omitFieldNames ? '' : 'authHint')
    ..aInt64(15, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(16, _omitFieldNames ? '' : 'lastUsedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessAccountSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessAccountSummary copyWith(
          void Function(HarnessAccountSummary) updates) =>
      super.copyWith((message) => updates(message as HarnessAccountSummary))
          as HarnessAccountSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessAccountSummary() / HarnessAccountSummary.new instead')
  static HarnessAccountSummary create() => HarnessAccountSummary._();
  static $pb.GeneratedMessage $_createMessage() => HarnessAccountSummary._();
  @$core.override
  HarnessAccountSummary createEmptyInstance() => HarnessAccountSummary._();
  @$core.pragma('dart2js:noInline')
  static HarnessAccountSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessAccountSummary>(
          HarnessAccountSummary.$_createMessage);
  static HarnessAccountSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accountId => $_getSZ(0);
  @$pb.TagNumber(1)
  set accountId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccountId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccountId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  HarnessAccountKind get kind => $_getN(3);
  @$pb.TagNumber(4)
  set kind(HarnessAccountKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authMode => $_getSZ(4);
  @$pb.TagNumber(5)
  set authMode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get enabled => $_getBF(5);
  @$pb.TagNumber(6)
  set enabled($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEnabled() => $_has(5);
  @$pb.TagNumber(6)
  void clearEnabled() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isDefault => $_getBF(6);
  @$pb.TagNumber(7)
  set isDefault($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsDefault() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsDefault() => $_clearField(7);

  @$pb.TagNumber(8)
  HarnessAuthState get authState => $_getN(7);
  @$pb.TagNumber(8)
  set authState(HarnessAuthState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthState() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuthState() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get maskedIdentity => $_getSZ(8);
  @$pb.TagNumber(9)
  set maskedIdentity($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaskedIdentity() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaskedIdentity() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get planLabel => $_getSZ(9);
  @$pb.TagNumber(10)
  set planLabel($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPlanLabel() => $_has(9);
  @$pb.TagNumber(10)
  void clearPlanLabel() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<HarnessAuthMethod> get authMethods => $_getList(10);

  @$pb.TagNumber(12)
  $core.bool get supportsLogout => $_getBF(11);
  @$pb.TagNumber(12)
  set supportsLogout($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSupportsLogout() => $_has(11);
  @$pb.TagNumber(12)
  void clearSupportsLogout() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<$core.String> get envKeys => $_getList(12);

  @$pb.TagNumber(14)
  $core.String get authHint => $_getSZ(13);
  @$pb.TagNumber(14)
  set authHint($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAuthHint() => $_has(13);
  @$pb.TagNumber(14)
  void clearAuthHint() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get createdUnixMs => $_getI64(14);
  @$pb.TagNumber(15)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCreatedUnixMs() => $_has(14);
  @$pb.TagNumber(15)
  void clearCreatedUnixMs() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get lastUsedUnixMs => $_getI64(15);
  @$pb.TagNumber(16)
  set lastUsedUnixMs($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasLastUsedUnixMs() => $_has(15);
  @$pb.TagNumber(16)
  void clearLastUsedUnixMs() => $_clearField(16);
}

/// HarnessInfo describes an available or probed harness driver on this Daemon node.
class HarnessInfo extends $pb.GeneratedMessage {
  factory HarnessInfo({
    HarnessKind? kind,
    $core.String? id,
    $core.String? displayName,
    $core.bool? available,
    $core.String? version,
    $core.String? unavailableReason,
    HarnessCapabilities? capabilities,
    $core.String? protocol,
    HarnessGroup? group,
    HarnessCatalogTier? tier,
    $core.String? iconKey,
    HarnessInstallState? installState,
    HarnessAuthState? authState,
    $core.Iterable<HarnessAuthMethod>? authMethods,
    $core.bool? supportsLogout,
    $core.bool? isCustom,
    $core.String? installHint,
    $core.String? homepageUrl,
    $core.bool? supportsOnDemandLaunch,
    $core.String? onDemandRunner,
    $core.String? resolvedBinary,
    $core.String? installedSource,
    $core.bool? supportsManagedInstall,
    $core.String? managedVersion,
    $core.String? latestRegistryVersion,
    $core.bool? hasSystemBinary,
    HarnessMultiAccountSupport? multiAccountSupport,
    $core.String? defaultAccountId,
    $core.Iterable<HarnessAccountSummary>? accounts,
  }) {
    final result = HarnessInfo._();
    if (kind != null) result.kind = kind;
    if (id != null) result.id = id;
    if (displayName != null) result.displayName = displayName;
    if (available != null) result.available = available;
    if (version != null) result.version = version;
    if (unavailableReason != null) result.unavailableReason = unavailableReason;
    if (capabilities != null) result.capabilities = capabilities;
    if (protocol != null) result.protocol = protocol;
    if (group != null) result.group = group;
    if (tier != null) result.tier = tier;
    if (iconKey != null) result.iconKey = iconKey;
    if (installState != null) result.installState = installState;
    if (authState != null) result.authState = authState;
    if (authMethods != null) result.authMethods.addAll(authMethods);
    if (supportsLogout != null) result.supportsLogout = supportsLogout;
    if (isCustom != null) result.isCustom = isCustom;
    if (installHint != null) result.installHint = installHint;
    if (homepageUrl != null) result.homepageUrl = homepageUrl;
    if (supportsOnDemandLaunch != null)
      result.supportsOnDemandLaunch = supportsOnDemandLaunch;
    if (onDemandRunner != null) result.onDemandRunner = onDemandRunner;
    if (resolvedBinary != null) result.resolvedBinary = resolvedBinary;
    if (installedSource != null) result.installedSource = installedSource;
    if (supportsManagedInstall != null)
      result.supportsManagedInstall = supportsManagedInstall;
    if (managedVersion != null) result.managedVersion = managedVersion;
    if (latestRegistryVersion != null)
      result.latestRegistryVersion = latestRegistryVersion;
    if (hasSystemBinary != null) result.hasSystemBinary = hasSystemBinary;
    if (multiAccountSupport != null)
      result.multiAccountSupport = multiAccountSupport;
    if (defaultAccountId != null) result.defaultAccountId = defaultAccountId;
    if (accounts != null) result.accounts.addAll(accounts);
    return result;
  }

  HarnessInfo._();

  factory HarnessInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessInfo()..mergeFromBuffer(data, registry);
  factory HarnessInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessInfo.$_createMessage)
    ..aE<HarnessKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: HarnessKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'displayName')
    ..aOB(4, _omitFieldNames ? '' : 'available')
    ..aOS(5, _omitFieldNames ? '' : 'version')
    ..aOS(6, _omitFieldNames ? '' : 'unavailableReason')
    ..aOM<HarnessCapabilities>(7, _omitFieldNames ? '' : 'capabilities',
        subBuilder: HarnessCapabilities.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'protocol')
    ..aE<HarnessGroup>(9, _omitFieldNames ? '' : 'group',
        enumValues: HarnessGroup.values)
    ..aE<HarnessCatalogTier>(10, _omitFieldNames ? '' : 'tier',
        enumValues: HarnessCatalogTier.values)
    ..aOS(11, _omitFieldNames ? '' : 'iconKey')
    ..aE<HarnessInstallState>(12, _omitFieldNames ? '' : 'installState',
        enumValues: HarnessInstallState.values)
    ..aE<HarnessAuthState>(13, _omitFieldNames ? '' : 'authState',
        enumValues: HarnessAuthState.values)
    ..pPM<HarnessAuthMethod>(14, _omitFieldNames ? '' : 'authMethods',
        subBuilder: HarnessAuthMethod.$_createMessage)
    ..aOB(15, _omitFieldNames ? '' : 'supportsLogout')
    ..aOB(16, _omitFieldNames ? '' : 'isCustom')
    ..aOS(17, _omitFieldNames ? '' : 'installHint')
    ..aOS(18, _omitFieldNames ? '' : 'homepageUrl')
    ..aOB(19, _omitFieldNames ? '' : 'supportsOnDemandLaunch')
    ..aOS(20, _omitFieldNames ? '' : 'onDemandRunner')
    ..aOS(21, _omitFieldNames ? '' : 'resolvedBinary')
    ..aOS(22, _omitFieldNames ? '' : 'installedSource')
    ..aOB(23, _omitFieldNames ? '' : 'supportsManagedInstall')
    ..aOS(24, _omitFieldNames ? '' : 'managedVersion')
    ..aOS(25, _omitFieldNames ? '' : 'latestRegistryVersion')
    ..aOB(26, _omitFieldNames ? '' : 'hasSystemBinary')
    ..aE<HarnessMultiAccountSupport>(
        27, _omitFieldNames ? '' : 'multiAccountSupport',
        enumValues: HarnessMultiAccountSupport.values)
    ..aOS(28, _omitFieldNames ? '' : 'defaultAccountId')
    ..pPM<HarnessAccountSummary>(29, _omitFieldNames ? '' : 'accounts',
        subBuilder: HarnessAccountSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessInfo copyWith(void Function(HarnessInfo) updates) =>
      super.copyWith((message) => updates(message as HarnessInfo))
          as HarnessInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HarnessInfo() / HarnessInfo.new instead')
  static HarnessInfo create() => HarnessInfo._();
  static $pb.GeneratedMessage $_createMessage() => HarnessInfo._();
  @$core.override
  HarnessInfo createEmptyInstance() => HarnessInfo._();
  @$core.pragma('dart2js:noInline')
  static HarnessInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HarnessInfo>(
          HarnessInfo.$_createMessage);
  static HarnessInfo? _defaultInstance;

  @$pb.TagNumber(1)
  HarnessKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(HarnessKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get available => $_getBF(3);
  @$pb.TagNumber(4)
  set available($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAvailable() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvailable() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get version => $_getSZ(4);
  @$pb.TagNumber(5)
  set version($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get unavailableReason => $_getSZ(5);
  @$pb.TagNumber(6)
  set unavailableReason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnavailableReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnavailableReason() => $_clearField(6);

  @$pb.TagNumber(7)
  HarnessCapabilities get capabilities => $_getN(6);
  @$pb.TagNumber(7)
  set capabilities(HarnessCapabilities value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCapabilities() => $_has(6);
  @$pb.TagNumber(7)
  void clearCapabilities() => $_clearField(7);
  @$pb.TagNumber(7)
  HarnessCapabilities ensureCapabilities() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get protocol => $_getSZ(7);
  @$pb.TagNumber(8)
  set protocol($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProtocol() => $_has(7);
  @$pb.TagNumber(8)
  void clearProtocol() => $_clearField(8);

  @$pb.TagNumber(9)
  HarnessGroup get group => $_getN(8);
  @$pb.TagNumber(9)
  set group(HarnessGroup value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasGroup() => $_has(8);
  @$pb.TagNumber(9)
  void clearGroup() => $_clearField(9);

  @$pb.TagNumber(10)
  HarnessCatalogTier get tier => $_getN(9);
  @$pb.TagNumber(10)
  set tier(HarnessCatalogTier value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasTier() => $_has(9);
  @$pb.TagNumber(10)
  void clearTier() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get iconKey => $_getSZ(10);
  @$pb.TagNumber(11)
  set iconKey($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIconKey() => $_has(10);
  @$pb.TagNumber(11)
  void clearIconKey() => $_clearField(11);

  @$pb.TagNumber(12)
  HarnessInstallState get installState => $_getN(11);
  @$pb.TagNumber(12)
  set installState(HarnessInstallState value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasInstallState() => $_has(11);
  @$pb.TagNumber(12)
  void clearInstallState() => $_clearField(12);

  @$pb.TagNumber(13)
  HarnessAuthState get authState => $_getN(12);
  @$pb.TagNumber(13)
  set authState(HarnessAuthState value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasAuthState() => $_has(12);
  @$pb.TagNumber(13)
  void clearAuthState() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<HarnessAuthMethod> get authMethods => $_getList(13);

  @$pb.TagNumber(15)
  $core.bool get supportsLogout => $_getBF(14);
  @$pb.TagNumber(15)
  set supportsLogout($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSupportsLogout() => $_has(14);
  @$pb.TagNumber(15)
  void clearSupportsLogout() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get isCustom => $_getBF(15);
  @$pb.TagNumber(16)
  set isCustom($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasIsCustom() => $_has(15);
  @$pb.TagNumber(16)
  void clearIsCustom() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get installHint => $_getSZ(16);
  @$pb.TagNumber(17)
  set installHint($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasInstallHint() => $_has(16);
  @$pb.TagNumber(17)
  void clearInstallHint() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get homepageUrl => $_getSZ(17);
  @$pb.TagNumber(18)
  set homepageUrl($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasHomepageUrl() => $_has(17);
  @$pb.TagNumber(18)
  void clearHomepageUrl() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get supportsOnDemandLaunch => $_getBF(18);
  @$pb.TagNumber(19)
  set supportsOnDemandLaunch($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasSupportsOnDemandLaunch() => $_has(18);
  @$pb.TagNumber(19)
  void clearSupportsOnDemandLaunch() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get onDemandRunner => $_getSZ(19);
  @$pb.TagNumber(20)
  set onDemandRunner($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasOnDemandRunner() => $_has(19);
  @$pb.TagNumber(20)
  void clearOnDemandRunner() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get resolvedBinary => $_getSZ(20);
  @$pb.TagNumber(21)
  set resolvedBinary($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasResolvedBinary() => $_has(20);
  @$pb.TagNumber(21)
  void clearResolvedBinary() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get installedSource => $_getSZ(21);
  @$pb.TagNumber(22)
  set installedSource($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasInstalledSource() => $_has(21);
  @$pb.TagNumber(22)
  void clearInstalledSource() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.bool get supportsManagedInstall => $_getBF(22);
  @$pb.TagNumber(23)
  set supportsManagedInstall($core.bool value) => $_setBool(22, value);
  @$pb.TagNumber(23)
  $core.bool hasSupportsManagedInstall() => $_has(22);
  @$pb.TagNumber(23)
  void clearSupportsManagedInstall() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get managedVersion => $_getSZ(23);
  @$pb.TagNumber(24)
  set managedVersion($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasManagedVersion() => $_has(23);
  @$pb.TagNumber(24)
  void clearManagedVersion() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get latestRegistryVersion => $_getSZ(24);
  @$pb.TagNumber(25)
  set latestRegistryVersion($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasLatestRegistryVersion() => $_has(24);
  @$pb.TagNumber(25)
  void clearLatestRegistryVersion() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.bool get hasSystemBinary => $_getBF(25);
  @$pb.TagNumber(26)
  set hasSystemBinary($core.bool value) => $_setBool(25, value);
  @$pb.TagNumber(26)
  $core.bool hasHasSystemBinary() => $_has(25);
  @$pb.TagNumber(26)
  void clearHasSystemBinary() => $_clearField(26);

  @$pb.TagNumber(27)
  HarnessMultiAccountSupport get multiAccountSupport => $_getN(26);
  @$pb.TagNumber(27)
  set multiAccountSupport(HarnessMultiAccountSupport value) =>
      $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasMultiAccountSupport() => $_has(26);
  @$pb.TagNumber(27)
  void clearMultiAccountSupport() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.String get defaultAccountId => $_getSZ(27);
  @$pb.TagNumber(28)
  set defaultAccountId($core.String value) => $_setString(27, value);
  @$pb.TagNumber(28)
  $core.bool hasDefaultAccountId() => $_has(27);
  @$pb.TagNumber(28)
  void clearDefaultAccountId() => $_clearField(28);

  @$pb.TagNumber(29)
  $pb.PbList<HarnessAccountSummary> get accounts => $_getList(28);
}

/// SessionAsyncWaitSummary summarizes active turn-blocking asynchronous waiters while foreground output is quiescent.
class SessionAsyncWaitSummary extends $pb.GeneratedMessage {
  factory SessionAsyncWaitSummary({
    $core.int? activeSubagentCount,
    $core.int? activeScheduleCount,
    $core.int? activeCommandCount,
    $core.String? primarySubagentId,
    $core.String? primaryTaskId,
    $core.String? primaryTitle,
    $fixnum.Int64? waitingSinceUnixMs,
  }) {
    final result = SessionAsyncWaitSummary._();
    if (activeSubagentCount != null)
      result.activeSubagentCount = activeSubagentCount;
    if (activeScheduleCount != null)
      result.activeScheduleCount = activeScheduleCount;
    if (activeCommandCount != null)
      result.activeCommandCount = activeCommandCount;
    if (primarySubagentId != null) result.primarySubagentId = primarySubagentId;
    if (primaryTaskId != null) result.primaryTaskId = primaryTaskId;
    if (primaryTitle != null) result.primaryTitle = primaryTitle;
    if (waitingSinceUnixMs != null)
      result.waitingSinceUnixMs = waitingSinceUnixMs;
    return result;
  }

  SessionAsyncWaitSummary._();

  factory SessionAsyncWaitSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionAsyncWaitSummary()..mergeFromBuffer(data, registry);
  factory SessionAsyncWaitSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionAsyncWaitSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionAsyncWaitSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionAsyncWaitSummary.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'activeSubagentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'activeScheduleCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'activeCommandCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'primarySubagentId')
    ..aOS(5, _omitFieldNames ? '' : 'primaryTaskId')
    ..aOS(6, _omitFieldNames ? '' : 'primaryTitle')
    ..aInt64(7, _omitFieldNames ? '' : 'waitingSinceUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionAsyncWaitSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionAsyncWaitSummary copyWith(
          void Function(SessionAsyncWaitSummary) updates) =>
      super.copyWith((message) => updates(message as SessionAsyncWaitSummary))
          as SessionAsyncWaitSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionAsyncWaitSummary() / SessionAsyncWaitSummary.new instead')
  static SessionAsyncWaitSummary create() => SessionAsyncWaitSummary._();
  static $pb.GeneratedMessage $_createMessage() => SessionAsyncWaitSummary._();
  @$core.override
  SessionAsyncWaitSummary createEmptyInstance() => SessionAsyncWaitSummary._();
  @$core.pragma('dart2js:noInline')
  static SessionAsyncWaitSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionAsyncWaitSummary>(
          SessionAsyncWaitSummary.$_createMessage);
  static SessionAsyncWaitSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activeSubagentCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set activeSubagentCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActiveSubagentCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearActiveSubagentCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get activeScheduleCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set activeScheduleCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveScheduleCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveScheduleCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get activeCommandCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set activeCommandCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActiveCommandCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearActiveCommandCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get primarySubagentId => $_getSZ(3);
  @$pb.TagNumber(4)
  set primarySubagentId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPrimarySubagentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrimarySubagentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get primaryTaskId => $_getSZ(4);
  @$pb.TagNumber(5)
  set primaryTaskId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPrimaryTaskId() => $_has(4);
  @$pb.TagNumber(5)
  void clearPrimaryTaskId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get primaryTitle => $_getSZ(5);
  @$pb.TagNumber(6)
  set primaryTitle($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPrimaryTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearPrimaryTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get waitingSinceUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set waitingSinceUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWaitingSinceUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearWaitingSinceUnixMs() => $_clearField(7);
}

/// InstructionSnapshotMeta carries non-sensitive metadata of a resolved instruction snapshot.
class InstructionSnapshotMeta extends $pb.GeneratedMessage {
  factory InstructionSnapshotMeta({
    InstructionSource? source,
    $core.String? path,
    $core.String? sha256,
    $fixnum.Int64? byteSize,
  }) {
    final result = InstructionSnapshotMeta._();
    if (source != null) result.source = source;
    if (path != null) result.path = path;
    if (sha256 != null) result.sha256 = sha256;
    if (byteSize != null) result.byteSize = byteSize;
    return result;
  }

  InstructionSnapshotMeta._();

  factory InstructionSnapshotMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstructionSnapshotMeta()..mergeFromBuffer(data, registry);
  factory InstructionSnapshotMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstructionSnapshotMeta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstructionSnapshotMeta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstructionSnapshotMeta.$_createMessage)
    ..aE<InstructionSource>(1, _omitFieldNames ? '' : 'source',
        enumValues: InstructionSource.values)
    ..aOS(2, _omitFieldNames ? '' : 'path')
    ..aOS(3, _omitFieldNames ? '' : 'sha256')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'byteSize', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstructionSnapshotMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstructionSnapshotMeta copyWith(
          void Function(InstructionSnapshotMeta) updates) =>
      super.copyWith((message) => updates(message as InstructionSnapshotMeta))
          as InstructionSnapshotMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstructionSnapshotMeta() / InstructionSnapshotMeta.new instead')
  static InstructionSnapshotMeta create() => InstructionSnapshotMeta._();
  static $pb.GeneratedMessage $_createMessage() => InstructionSnapshotMeta._();
  @$core.override
  InstructionSnapshotMeta createEmptyInstance() => InstructionSnapshotMeta._();
  @$core.pragma('dart2js:noInline')
  static InstructionSnapshotMeta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstructionSnapshotMeta>(
          InstructionSnapshotMeta.$_createMessage);
  static InstructionSnapshotMeta? _defaultInstance;

  @$pb.TagNumber(1)
  InstructionSource get source => $_getN(0);
  @$pb.TagNumber(1)
  set source(InstructionSource value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get path => $_getSZ(1);
  @$pb.TagNumber(2)
  set path($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sha256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set sha256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSha256() => $_has(2);
  @$pb.TagNumber(3)
  void clearSha256() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get byteSize => $_getI64(3);
  @$pb.TagNumber(4)
  set byteSize($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasByteSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearByteSize() => $_clearField(4);
}

/// UsageMetrics captures normalized token and cost usage across harnesses.
class UsageMetrics extends $pb.GeneratedMessage {
  factory UsageMetrics({
    $fixnum.Int64? inputTokens,
    $fixnum.Int64? outputTokens,
    $fixnum.Int64? cacheReadTokens,
    $fixnum.Int64? cacheWriteTokens,
    $core.double? costUsd,
    $fixnum.Int64? thoughtTokens,
  }) {
    final result = UsageMetrics._();
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (cacheReadTokens != null) result.cacheReadTokens = cacheReadTokens;
    if (cacheWriteTokens != null) result.cacheWriteTokens = cacheWriteTokens;
    if (costUsd != null) result.costUsd = costUsd;
    if (thoughtTokens != null) result.thoughtTokens = thoughtTokens;
    return result;
  }

  UsageMetrics._();

  factory UsageMetrics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageMetrics()..mergeFromBuffer(data, registry);
  factory UsageMetrics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageMetrics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageMetrics',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UsageMetrics.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'inputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'outputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'cacheReadTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'cacheWriteTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aD(5, _omitFieldNames ? '' : 'costUsd')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'thoughtTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageMetrics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageMetrics copyWith(void Function(UsageMetrics) updates) =>
      super.copyWith((message) => updates(message as UsageMetrics))
          as UsageMetrics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageMetrics() / UsageMetrics.new instead')
  static UsageMetrics create() => UsageMetrics._();
  static $pb.GeneratedMessage $_createMessage() => UsageMetrics._();
  @$core.override
  UsageMetrics createEmptyInstance() => UsageMetrics._();
  @$core.pragma('dart2js:noInline')
  static UsageMetrics getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageMetrics>(
          UsageMetrics.$_createMessage);
  static UsageMetrics? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get inputTokens => $_getI64(0);
  @$pb.TagNumber(1)
  set inputTokens($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInputTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearInputTokens() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get outputTokens => $_getI64(1);
  @$pb.TagNumber(2)
  set outputTokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutputTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutputTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get cacheReadTokens => $_getI64(2);
  @$pb.TagNumber(3)
  set cacheReadTokens($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCacheReadTokens() => $_has(2);
  @$pb.TagNumber(3)
  void clearCacheReadTokens() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get cacheWriteTokens => $_getI64(3);
  @$pb.TagNumber(4)
  set cacheWriteTokens($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCacheWriteTokens() => $_has(3);
  @$pb.TagNumber(4)
  void clearCacheWriteTokens() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get costUsd => $_getN(4);
  @$pb.TagNumber(5)
  set costUsd($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCostUsd() => $_has(4);
  @$pb.TagNumber(5)
  void clearCostUsd() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get thoughtTokens => $_getI64(5);
  @$pb.TagNumber(6)
  set thoughtTokens($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasThoughtTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearThoughtTokens() => $_clearField(6);
}

/// SessionConfigChoice describes one selectable choice in a select-type config option.
class SessionConfigChoice extends $pb.GeneratedMessage {
  factory SessionConfigChoice({
    $core.String? value,
    $core.String? label,
    $core.String? description,
    $core.String? group,
    $core.Iterable<SessionConfigChoice>? effortChoices,
    $core.String? defaultEffort,
    $core.bool? effortProbed,
  }) {
    final result = SessionConfigChoice._();
    if (value != null) result.value = value;
    if (label != null) result.label = label;
    if (description != null) result.description = description;
    if (group != null) result.group = group;
    if (effortChoices != null) result.effortChoices.addAll(effortChoices);
    if (defaultEffort != null) result.defaultEffort = defaultEffort;
    if (effortProbed != null) result.effortProbed = effortProbed;
    return result;
  }

  SessionConfigChoice._();

  factory SessionConfigChoice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionConfigChoice()..mergeFromBuffer(data, registry);
  factory SessionConfigChoice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionConfigChoice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionConfigChoice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionConfigChoice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'value')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'group')
    ..pPM<SessionConfigChoice>(5, _omitFieldNames ? '' : 'effortChoices',
        subBuilder: SessionConfigChoice.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'defaultEffort')
    ..aOB(7, _omitFieldNames ? '' : 'effortProbed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionConfigChoice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionConfigChoice copyWith(void Function(SessionConfigChoice) updates) =>
      super.copyWith((message) => updates(message as SessionConfigChoice))
          as SessionConfigChoice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SessionConfigChoice() / SessionConfigChoice.new instead')
  static SessionConfigChoice create() => SessionConfigChoice._();
  static $pb.GeneratedMessage $_createMessage() => SessionConfigChoice._();
  @$core.override
  SessionConfigChoice createEmptyInstance() => SessionConfigChoice._();
  @$core.pragma('dart2js:noInline')
  static SessionConfigChoice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionConfigChoice>(
          SessionConfigChoice.$_createMessage);
  static SessionConfigChoice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get value => $_getSZ(0);
  @$pb.TagNumber(1)
  set value($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get group => $_getSZ(3);
  @$pb.TagNumber(4)
  set group($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGroup() => $_has(3);
  @$pb.TagNumber(4)
  void clearGroup() => $_clearField(4);

  /// Optional model-scoped effort/thinking choices reported by the harness for this model choice.
  @$pb.TagNumber(5)
  $pb.PbList<SessionConfigChoice> get effortChoices => $_getList(4);

  /// Optional default effort value for this model choice when effort_choices is populated.
  @$pb.TagNumber(6)
  $core.String get defaultEffort => $_getSZ(5);
  @$pb.TagNumber(6)
  set defaultEffort($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDefaultEffort() => $_has(5);
  @$pb.TagNumber(6)
  void clearDefaultEffort() => $_clearField(6);

  /// Distinguishes "harness explicitly reported effort capability (empty effort_choices means unsupported)"
  /// from "not probed/unknown".
  @$pb.TagNumber(7)
  $core.bool get effortProbed => $_getBF(6);
  @$pb.TagNumber(7)
  set effortProbed($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEffortProbed() => $_has(6);
  @$pb.TagNumber(7)
  void clearEffortProbed() => $_clearField(7);
}

/// SessionConfigOption describes a runtime-hydrated session configuration item (e.g., model, thought_level, speed, mode).
class SessionConfigOption extends $pb.GeneratedMessage {
  factory SessionConfigOption({
    $core.String? id,
    $core.String? name,
    $core.String? description,
    $core.String? category,
    $core.String? kind,
    $core.String? currentValue,
    $core.Iterable<SessionConfigChoice>? choices,
    $core.bool? currentBool,
  }) {
    final result = SessionConfigOption._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (category != null) result.category = category;
    if (kind != null) result.kind = kind;
    if (currentValue != null) result.currentValue = currentValue;
    if (choices != null) result.choices.addAll(choices);
    if (currentBool != null) result.currentBool = currentBool;
    return result;
  }

  SessionConfigOption._();

  factory SessionConfigOption.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionConfigOption()..mergeFromBuffer(data, registry);
  factory SessionConfigOption.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionConfigOption()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionConfigOption',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionConfigOption.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'category')
    ..aOS(5, _omitFieldNames ? '' : 'kind')
    ..aOS(6, _omitFieldNames ? '' : 'currentValue')
    ..pPM<SessionConfigChoice>(7, _omitFieldNames ? '' : 'choices',
        subBuilder: SessionConfigChoice.$_createMessage)
    ..aOB(8, _omitFieldNames ? '' : 'currentBool')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionConfigOption clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionConfigOption copyWith(void Function(SessionConfigOption) updates) =>
      super.copyWith((message) => updates(message as SessionConfigOption))
          as SessionConfigOption;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SessionConfigOption() / SessionConfigOption.new instead')
  static SessionConfigOption create() => SessionConfigOption._();
  static $pb.GeneratedMessage $_createMessage() => SessionConfigOption._();
  @$core.override
  SessionConfigOption createEmptyInstance() => SessionConfigOption._();
  @$core.pragma('dart2js:noInline')
  static SessionConfigOption getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionConfigOption>(
          SessionConfigOption.$_createMessage);
  static SessionConfigOption? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get category => $_getSZ(3);
  @$pb.TagNumber(4)
  set category($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCategory() => $_has(3);
  @$pb.TagNumber(4)
  void clearCategory() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get kind => $_getSZ(4);
  @$pb.TagNumber(5)
  set kind($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearKind() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get currentValue => $_getSZ(5);
  @$pb.TagNumber(6)
  set currentValue($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCurrentValue() => $_has(5);
  @$pb.TagNumber(6)
  void clearCurrentValue() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<SessionConfigChoice> get choices => $_getList(6);

  @$pb.TagNumber(8)
  $core.bool get currentBool => $_getBF(7);
  @$pb.TagNumber(8)
  set currentBool($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCurrentBool() => $_has(7);
  @$pb.TagNumber(8)
  void clearCurrentBool() => $_clearField(8);
}

class SlashCommandInfo extends $pb.GeneratedMessage {
  factory SlashCommandInfo({
    $core.String? name,
    $core.String? description,
    $core.String? usage,
    $core.bool? available,
    $core.String? unavailableReason,
    $core.String? source,
  }) {
    final result = SlashCommandInfo._();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (usage != null) result.usage = usage;
    if (available != null) result.available = available;
    if (unavailableReason != null) result.unavailableReason = unavailableReason;
    if (source != null) result.source = source;
    return result;
  }

  SlashCommandInfo._();

  factory SlashCommandInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommandInfo()..mergeFromBuffer(data, registry);
  factory SlashCommandInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommandInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SlashCommandInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SlashCommandInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'usage')
    ..aOB(4, _omitFieldNames ? '' : 'available')
    ..aOS(5, _omitFieldNames ? '' : 'unavailableReason')
    ..aOS(6, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommandInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommandInfo copyWith(void Function(SlashCommandInfo) updates) =>
      super.copyWith((message) => updates(message as SlashCommandInfo))
          as SlashCommandInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SlashCommandInfo() / SlashCommandInfo.new instead')
  static SlashCommandInfo create() => SlashCommandInfo._();
  static $pb.GeneratedMessage $_createMessage() => SlashCommandInfo._();
  @$core.override
  SlashCommandInfo createEmptyInstance() => SlashCommandInfo._();
  @$core.pragma('dart2js:noInline')
  static SlashCommandInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SlashCommandInfo>(
          SlashCommandInfo.$_createMessage);
  static SlashCommandInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get usage => $_getSZ(2);
  @$pb.TagNumber(3)
  set usage($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUsage() => $_has(2);
  @$pb.TagNumber(3)
  void clearUsage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get available => $_getBF(3);
  @$pb.TagNumber(4)
  set available($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAvailable() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvailable() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get unavailableReason => $_getSZ(4);
  @$pb.TagNumber(5)
  set unavailableReason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnavailableReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnavailableReason() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get source => $_getSZ(5);
  @$pb.TagNumber(6)
  set source($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearSource() => $_clearField(6);
}

/// StreamRecoveryInfo carries authoritative replay window completeness and resync negotiation metadata.
class StreamRecoveryInfo extends $pb.GeneratedMessage {
  factory StreamRecoveryInfo({
    $core.String? daemonEpoch,
    $fixnum.Int64? earliestAvailableSeq,
    $fixnum.Int64? latestSeq,
    $core.bool? replayComplete,
    $core.bool? snapshotRequired,
  }) {
    final result = StreamRecoveryInfo._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (earliestAvailableSeq != null)
      result.earliestAvailableSeq = earliestAvailableSeq;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (replayComplete != null) result.replayComplete = replayComplete;
    if (snapshotRequired != null) result.snapshotRequired = snapshotRequired;
    return result;
  }

  StreamRecoveryInfo._();

  factory StreamRecoveryInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamRecoveryInfo()..mergeFromBuffer(data, registry);
  factory StreamRecoveryInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamRecoveryInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StreamRecoveryInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StreamRecoveryInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'earliestAvailableSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'replayComplete')
    ..aOB(5, _omitFieldNames ? '' : 'snapshotRequired')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamRecoveryInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamRecoveryInfo copyWith(void Function(StreamRecoveryInfo) updates) =>
      super.copyWith((message) => updates(message as StreamRecoveryInfo))
          as StreamRecoveryInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StreamRecoveryInfo() / StreamRecoveryInfo.new instead')
  static StreamRecoveryInfo create() => StreamRecoveryInfo._();
  static $pb.GeneratedMessage $_createMessage() => StreamRecoveryInfo._();
  @$core.override
  StreamRecoveryInfo createEmptyInstance() => StreamRecoveryInfo._();
  @$core.pragma('dart2js:noInline')
  static StreamRecoveryInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StreamRecoveryInfo>(
          StreamRecoveryInfo.$_createMessage);
  static StreamRecoveryInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get earliestAvailableSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set earliestAvailableSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEarliestAvailableSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearEarliestAvailableSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get latestSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set latestSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatestSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatestSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get replayComplete => $_getBF(3);
  @$pb.TagNumber(4)
  set replayComplete($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplayComplete() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplayComplete() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get snapshotRequired => $_getBF(4);
  @$pb.TagNumber(5)
  set snapshotRequired($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSnapshotRequired() => $_has(4);
  @$pb.TagNumber(5)
  void clearSnapshotRequired() => $_clearField(5);
}

/// MarketplaceLiveMetrics summarizes currently effective capabilities, pending approvals,
/// and deduplicated shadows for Settings -> Marketplace and immediate rescan results (design/0087).
class MarketplaceLiveMetrics extends $pb.GeneratedMessage {
  factory MarketplaceLiveMetrics({
    $core.int? activePlugins,
    $core.int? activeMcps,
    $core.int? activeSkills,
    $core.int? activeMarkets,
    $core.int? pendingApprovals,
    $core.int? suppressedDuplicates,
    $fixnum.Int64? lastScannedUnixMs,
  }) {
    final result = MarketplaceLiveMetrics._();
    if (activePlugins != null) result.activePlugins = activePlugins;
    if (activeMcps != null) result.activeMcps = activeMcps;
    if (activeSkills != null) result.activeSkills = activeSkills;
    if (activeMarkets != null) result.activeMarkets = activeMarkets;
    if (pendingApprovals != null) result.pendingApprovals = pendingApprovals;
    if (suppressedDuplicates != null)
      result.suppressedDuplicates = suppressedDuplicates;
    if (lastScannedUnixMs != null) result.lastScannedUnixMs = lastScannedUnixMs;
    return result;
  }

  MarketplaceLiveMetrics._();

  factory MarketplaceLiveMetrics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceLiveMetrics()..mergeFromBuffer(data, registry);
  factory MarketplaceLiveMetrics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceLiveMetrics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketplaceLiveMetrics',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketplaceLiveMetrics.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'activePlugins',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'activeMcps', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'activeSkills',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'activeMarkets',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'pendingApprovals',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'suppressedDuplicates',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(7, _omitFieldNames ? '' : 'lastScannedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceLiveMetrics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceLiveMetrics copyWith(
          void Function(MarketplaceLiveMetrics) updates) =>
      super.copyWith((message) => updates(message as MarketplaceLiveMetrics))
          as MarketplaceLiveMetrics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketplaceLiveMetrics() / MarketplaceLiveMetrics.new instead')
  static MarketplaceLiveMetrics create() => MarketplaceLiveMetrics._();
  static $pb.GeneratedMessage $_createMessage() => MarketplaceLiveMetrics._();
  @$core.override
  MarketplaceLiveMetrics createEmptyInstance() => MarketplaceLiveMetrics._();
  @$core.pragma('dart2js:noInline')
  static MarketplaceLiveMetrics getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketplaceLiveMetrics>(
          MarketplaceLiveMetrics.$_createMessage);
  static MarketplaceLiveMetrics? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activePlugins => $_getIZ(0);
  @$pb.TagNumber(1)
  set activePlugins($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActivePlugins() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivePlugins() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get activeMcps => $_getIZ(1);
  @$pb.TagNumber(2)
  set activeMcps($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveMcps() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveMcps() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get activeSkills => $_getIZ(2);
  @$pb.TagNumber(3)
  set activeSkills($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActiveSkills() => $_has(2);
  @$pb.TagNumber(3)
  void clearActiveSkills() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get activeMarkets => $_getIZ(3);
  @$pb.TagNumber(4)
  set activeMarkets($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActiveMarkets() => $_has(3);
  @$pb.TagNumber(4)
  void clearActiveMarkets() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get pendingApprovals => $_getIZ(4);
  @$pb.TagNumber(5)
  set pendingApprovals($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPendingApprovals() => $_has(4);
  @$pb.TagNumber(5)
  void clearPendingApprovals() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get suppressedDuplicates => $_getIZ(5);
  @$pb.TagNumber(6)
  set suppressedDuplicates($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSuppressedDuplicates() => $_has(5);
  @$pb.TagNumber(6)
  void clearSuppressedDuplicates() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastScannedUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastScannedUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastScannedUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastScannedUnixMs() => $_clearField(7);
}

/// SessionEditDiffSummary carries session-scoped uncommitted net line diff totals
/// against each edited file's first-edit-before baseline inside Git workspaces (design/0098).
/// Settled sessions zero out additions/deletions/files_changed while retaining updated_unix_ms
/// so clients can merge across streams monotonically without resurrecting settled diffs.
class SessionEditDiffSummary extends $pb.GeneratedMessage {
  factory SessionEditDiffSummary({
    $core.int? additions,
    $core.int? deletions,
    $core.int? filesChanged,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = SessionEditDiffSummary._();
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (filesChanged != null) result.filesChanged = filesChanged;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  SessionEditDiffSummary._();

  factory SessionEditDiffSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionEditDiffSummary()..mergeFromBuffer(data, registry);
  factory SessionEditDiffSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionEditDiffSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionEditDiffSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionEditDiffSummary.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'filesChanged',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(4, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionEditDiffSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionEditDiffSummary copyWith(
          void Function(SessionEditDiffSummary) updates) =>
      super.copyWith((message) => updates(message as SessionEditDiffSummary))
          as SessionEditDiffSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionEditDiffSummary() / SessionEditDiffSummary.new instead')
  static SessionEditDiffSummary create() => SessionEditDiffSummary._();
  static $pb.GeneratedMessage $_createMessage() => SessionEditDiffSummary._();
  @$core.override
  SessionEditDiffSummary createEmptyInstance() => SessionEditDiffSummary._();
  @$core.pragma('dart2js:noInline')
  static SessionEditDiffSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionEditDiffSummary>(
          SessionEditDiffSummary.$_createMessage);
  static SessionEditDiffSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get additions => $_getIZ(0);
  @$pb.TagNumber(1)
  set additions($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAdditions() => $_has(0);
  @$pb.TagNumber(1)
  void clearAdditions() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deletions => $_getIZ(1);
  @$pb.TagNumber(2)
  set deletions($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeletions() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeletions() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get filesChanged => $_getIZ(2);
  @$pb.TagNumber(3)
  set filesChanged($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFilesChanged() => $_has(2);
  @$pb.TagNumber(3)
  void clearFilesChanged() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get updatedUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUpdatedUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearUpdatedUnixMs() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
