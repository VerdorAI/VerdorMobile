// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/usage.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $1;
import 'usage.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'usage.pbenum.dart';

/// QuotaWindow describes one sliding or calendar rate-limit window (e.g., 5-hour or 7-day plan limit).
class QuotaWindow extends $pb.GeneratedMessage {
  factory QuotaWindow({
    $core.String? windowId,
    $core.String? label,
    $core.String? scopeModel,
    $core.double? usedPercent,
    $core.int? windowDurationMins,
    $fixnum.Int64? resetsAtUnixMs,
    QuotaPacingState? pacing,
    $core.bool? isPrimary,
    $core.double? usedValue,
    $core.double? limitValue,
    $core.String? unit,
    $core.String? groupId,
    $core.Iterable<$core.String>? applicableModelIds,
    $fixnum.Int64? observedAtUnixMs,
  }) {
    final result = QuotaWindow._();
    if (windowId != null) result.windowId = windowId;
    if (label != null) result.label = label;
    if (scopeModel != null) result.scopeModel = scopeModel;
    if (usedPercent != null) result.usedPercent = usedPercent;
    if (windowDurationMins != null)
      result.windowDurationMins = windowDurationMins;
    if (resetsAtUnixMs != null) result.resetsAtUnixMs = resetsAtUnixMs;
    if (pacing != null) result.pacing = pacing;
    if (isPrimary != null) result.isPrimary = isPrimary;
    if (usedValue != null) result.usedValue = usedValue;
    if (limitValue != null) result.limitValue = limitValue;
    if (unit != null) result.unit = unit;
    if (groupId != null) result.groupId = groupId;
    if (applicableModelIds != null)
      result.applicableModelIds.addAll(applicableModelIds);
    if (observedAtUnixMs != null) result.observedAtUnixMs = observedAtUnixMs;
    return result;
  }

  QuotaWindow._();

  factory QuotaWindow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuotaWindow()..mergeFromBuffer(data, registry);
  factory QuotaWindow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuotaWindow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuotaWindow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QuotaWindow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'windowId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'scopeModel')
    ..aD(4, _omitFieldNames ? '' : 'usedPercent')
    ..aI(5, _omitFieldNames ? '' : 'windowDurationMins',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(6, _omitFieldNames ? '' : 'resetsAtUnixMs')
    ..aE<QuotaPacingState>(7, _omitFieldNames ? '' : 'pacing',
        enumValues: QuotaPacingState.values)
    ..aOB(8, _omitFieldNames ? '' : 'isPrimary')
    ..aD(9, _omitFieldNames ? '' : 'usedValue')
    ..aD(10, _omitFieldNames ? '' : 'limitValue')
    ..aOS(11, _omitFieldNames ? '' : 'unit')
    ..aOS(12, _omitFieldNames ? '' : 'groupId')
    ..pPS(13, _omitFieldNames ? '' : 'applicableModelIds')
    ..aInt64(14, _omitFieldNames ? '' : 'observedAtUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuotaWindow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuotaWindow copyWith(void Function(QuotaWindow) updates) =>
      super.copyWith((message) => updates(message as QuotaWindow))
          as QuotaWindow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QuotaWindow() / QuotaWindow.new instead')
  static QuotaWindow create() => QuotaWindow._();
  static $pb.GeneratedMessage $_createMessage() => QuotaWindow._();
  @$core.override
  QuotaWindow createEmptyInstance() => QuotaWindow._();
  @$core.pragma('dart2js:noInline')
  static QuotaWindow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QuotaWindow>(
          QuotaWindow.$_createMessage);
  static QuotaWindow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get windowId => $_getSZ(0);
  @$pb.TagNumber(1)
  set windowId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWindowId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWindowId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get scopeModel => $_getSZ(2);
  @$pb.TagNumber(3)
  set scopeModel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasScopeModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearScopeModel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get usedPercent => $_getN(3);
  @$pb.TagNumber(4)
  set usedPercent($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUsedPercent() => $_has(3);
  @$pb.TagNumber(4)
  void clearUsedPercent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get windowDurationMins => $_getIZ(4);
  @$pb.TagNumber(5)
  set windowDurationMins($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWindowDurationMins() => $_has(4);
  @$pb.TagNumber(5)
  void clearWindowDurationMins() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get resetsAtUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set resetsAtUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasResetsAtUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearResetsAtUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  QuotaPacingState get pacing => $_getN(6);
  @$pb.TagNumber(7)
  set pacing(QuotaPacingState value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPacing() => $_has(6);
  @$pb.TagNumber(7)
  void clearPacing() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isPrimary => $_getBF(7);
  @$pb.TagNumber(8)
  set isPrimary($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsPrimary() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsPrimary() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get usedValue => $_getN(8);
  @$pb.TagNumber(9)
  set usedValue($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUsedValue() => $_has(8);
  @$pb.TagNumber(9)
  void clearUsedValue() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get limitValue => $_getN(9);
  @$pb.TagNumber(10)
  set limitValue($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLimitValue() => $_has(9);
  @$pb.TagNumber(10)
  void clearLimitValue() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get unit => $_getSZ(10);
  @$pb.TagNumber(11)
  set unit($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUnit() => $_has(10);
  @$pb.TagNumber(11)
  void clearUnit() => $_clearField(11);

  /// Stable model-group identifier; empty only for confirmed account-wide shared windows.
  @$pb.TagNumber(12)
  $core.String get groupId => $_getSZ(11);
  @$pb.TagNumber(12)
  set groupId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasGroupId() => $_has(11);
  @$pb.TagNumber(12)
  void clearGroupId() => $_clearField(12);

  /// Explicit model IDs or aliases governed by this window; empty when group mapping is unconfirmed.
  @$pb.TagNumber(13)
  $pb.PbList<$core.String> get applicableModelIds => $_getList(12);

  /// Independent observation timestamp (Unix ms) so single-window patches never extend sibling windows.
  @$pb.TagNumber(14)
  $fixnum.Int64 get observedAtUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set observedAtUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasObservedAtUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearObservedAtUnixMs() => $_clearField(14);
}

/// ExtraUsageInfo captures optional overage spending or credit balance reported alongside plan windows.
class ExtraUsageInfo extends $pb.GeneratedMessage {
  factory ExtraUsageInfo({
    $core.bool? enabled,
    $core.double? usedAmount,
    $core.double? limitAmount,
    $core.String? currency,
    $core.double? remainingCredits,
  }) {
    final result = ExtraUsageInfo._();
    if (enabled != null) result.enabled = enabled;
    if (usedAmount != null) result.usedAmount = usedAmount;
    if (limitAmount != null) result.limitAmount = limitAmount;
    if (currency != null) result.currency = currency;
    if (remainingCredits != null) result.remainingCredits = remainingCredits;
    return result;
  }

  ExtraUsageInfo._();

  factory ExtraUsageInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExtraUsageInfo()..mergeFromBuffer(data, registry);
  factory ExtraUsageInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExtraUsageInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExtraUsageInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExtraUsageInfo.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aD(2, _omitFieldNames ? '' : 'usedAmount')
    ..aD(3, _omitFieldNames ? '' : 'limitAmount')
    ..aOS(4, _omitFieldNames ? '' : 'currency')
    ..aD(5, _omitFieldNames ? '' : 'remainingCredits')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExtraUsageInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExtraUsageInfo copyWith(void Function(ExtraUsageInfo) updates) =>
      super.copyWith((message) => updates(message as ExtraUsageInfo))
          as ExtraUsageInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExtraUsageInfo() / ExtraUsageInfo.new instead')
  static ExtraUsageInfo create() => ExtraUsageInfo._();
  static $pb.GeneratedMessage $_createMessage() => ExtraUsageInfo._();
  @$core.override
  ExtraUsageInfo createEmptyInstance() => ExtraUsageInfo._();
  @$core.pragma('dart2js:noInline')
  static ExtraUsageInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ExtraUsageInfo>(
          ExtraUsageInfo.$_createMessage);
  static ExtraUsageInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get usedAmount => $_getN(1);
  @$pb.TagNumber(2)
  set usedAmount($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsedAmount() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsedAmount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get limitAmount => $_getN(2);
  @$pb.TagNumber(3)
  set limitAmount($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimitAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimitAmount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get currency => $_getSZ(3);
  @$pb.TagNumber(4)
  set currency($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCurrency() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurrency() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get remainingCredits => $_getN(4);
  @$pb.TagNumber(5)
  set remainingCredits($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRemainingCredits() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemainingCredits() => $_clearField(5);
}

/// ProviderQuotaSnapshot represents one signed-in harness's redacted subscription quota and local usage totals.
class ProviderQuotaSnapshot extends $pb.GeneratedMessage {
  factory ProviderQuotaSnapshot({
    $core.String? providerId,
    $1.HarnessKind? harnessKind,
    $core.String? displayName,
    $core.String? iconKey,
    $1.HarnessAuthState? authState,
    QuotaSupportKind? supportKind,
    QuotaFetchStatus? fetchStatus,
    $core.String? planLabel,
    $core.String? maskedAccount,
    $core.Iterable<QuotaWindow>? windows,
    ExtraUsageInfo? extraUsage,
    $core.String? dataSource,
    $fixnum.Int64? fetchedAtUnixMs,
    $fixnum.Int64? cooldownUntilUnixMs,
    $core.String? statusMessage,
    $core.String? diagnosticCode,
    $1.UsageMetrics? rangeLocalUsage,
    $core.int? rangeTurnCount,
    $core.int? rangeSessionCount,
    $core.bool? windowsComplete,
    $core.String? accountId,
    $core.String? accountLabel,
    $core.bool? isDefaultAccount,
    $core.String? accountIdentityHash,
  }) {
    final result = ProviderQuotaSnapshot._();
    if (providerId != null) result.providerId = providerId;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (displayName != null) result.displayName = displayName;
    if (iconKey != null) result.iconKey = iconKey;
    if (authState != null) result.authState = authState;
    if (supportKind != null) result.supportKind = supportKind;
    if (fetchStatus != null) result.fetchStatus = fetchStatus;
    if (planLabel != null) result.planLabel = planLabel;
    if (maskedAccount != null) result.maskedAccount = maskedAccount;
    if (windows != null) result.windows.addAll(windows);
    if (extraUsage != null) result.extraUsage = extraUsage;
    if (dataSource != null) result.dataSource = dataSource;
    if (fetchedAtUnixMs != null) result.fetchedAtUnixMs = fetchedAtUnixMs;
    if (cooldownUntilUnixMs != null)
      result.cooldownUntilUnixMs = cooldownUntilUnixMs;
    if (statusMessage != null) result.statusMessage = statusMessage;
    if (diagnosticCode != null) result.diagnosticCode = diagnosticCode;
    if (rangeLocalUsage != null) result.rangeLocalUsage = rangeLocalUsage;
    if (rangeTurnCount != null) result.rangeTurnCount = rangeTurnCount;
    if (rangeSessionCount != null) result.rangeSessionCount = rangeSessionCount;
    if (windowsComplete != null) result.windowsComplete = windowsComplete;
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    if (isDefaultAccount != null) result.isDefaultAccount = isDefaultAccount;
    if (accountIdentityHash != null)
      result.accountIdentityHash = accountIdentityHash;
    return result;
  }

  ProviderQuotaSnapshot._();

  factory ProviderQuotaSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderQuotaSnapshot()..mergeFromBuffer(data, registry);
  factory ProviderQuotaSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderQuotaSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProviderQuotaSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProviderQuotaSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aE<$1.HarnessKind>(2, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'displayName')
    ..aOS(4, _omitFieldNames ? '' : 'iconKey')
    ..aE<$1.HarnessAuthState>(5, _omitFieldNames ? '' : 'authState',
        enumValues: $1.HarnessAuthState.values)
    ..aE<QuotaSupportKind>(6, _omitFieldNames ? '' : 'supportKind',
        enumValues: QuotaSupportKind.values)
    ..aE<QuotaFetchStatus>(7, _omitFieldNames ? '' : 'fetchStatus',
        enumValues: QuotaFetchStatus.values)
    ..aOS(8, _omitFieldNames ? '' : 'planLabel')
    ..aOS(9, _omitFieldNames ? '' : 'maskedAccount')
    ..pPM<QuotaWindow>(10, _omitFieldNames ? '' : 'windows',
        subBuilder: QuotaWindow.$_createMessage)
    ..aOM<ExtraUsageInfo>(11, _omitFieldNames ? '' : 'extraUsage',
        subBuilder: ExtraUsageInfo.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'dataSource')
    ..aInt64(13, _omitFieldNames ? '' : 'fetchedAtUnixMs')
    ..aInt64(14, _omitFieldNames ? '' : 'cooldownUntilUnixMs')
    ..aOS(15, _omitFieldNames ? '' : 'statusMessage')
    ..aOS(16, _omitFieldNames ? '' : 'diagnosticCode')
    ..aOM<$1.UsageMetrics>(17, _omitFieldNames ? '' : 'rangeLocalUsage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aI(18, _omitFieldNames ? '' : 'rangeTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(19, _omitFieldNames ? '' : 'rangeSessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(20, _omitFieldNames ? '' : 'windowsComplete')
    ..aOS(21, _omitFieldNames ? '' : 'accountId')
    ..aOS(22, _omitFieldNames ? '' : 'accountLabel')
    ..aOB(23, _omitFieldNames ? '' : 'isDefaultAccount')
    ..aOS(24, _omitFieldNames ? '' : 'accountIdentityHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderQuotaSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderQuotaSnapshot copyWith(
          void Function(ProviderQuotaSnapshot) updates) =>
      super.copyWith((message) => updates(message as ProviderQuotaSnapshot))
          as ProviderQuotaSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ProviderQuotaSnapshot() / ProviderQuotaSnapshot.new instead')
  static ProviderQuotaSnapshot create() => ProviderQuotaSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => ProviderQuotaSnapshot._();
  @$core.override
  ProviderQuotaSnapshot createEmptyInstance() => ProviderQuotaSnapshot._();
  @$core.pragma('dart2js:noInline')
  static ProviderQuotaSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProviderQuotaSnapshot>(
          ProviderQuotaSnapshot.$_createMessage);
  static ProviderQuotaSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.HarnessKind get harnessKind => $_getN(1);
  @$pb.TagNumber(2)
  set harnessKind($1.HarnessKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHarnessKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearHarnessKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get iconKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set iconKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIconKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearIconKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.HarnessAuthState get authState => $_getN(4);
  @$pb.TagNumber(5)
  set authState($1.HarnessAuthState value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthState() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthState() => $_clearField(5);

  @$pb.TagNumber(6)
  QuotaSupportKind get supportKind => $_getN(5);
  @$pb.TagNumber(6)
  set supportKind(QuotaSupportKind value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSupportKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearSupportKind() => $_clearField(6);

  @$pb.TagNumber(7)
  QuotaFetchStatus get fetchStatus => $_getN(6);
  @$pb.TagNumber(7)
  set fetchStatus(QuotaFetchStatus value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFetchStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearFetchStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get planLabel => $_getSZ(7);
  @$pb.TagNumber(8)
  set planLabel($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPlanLabel() => $_has(7);
  @$pb.TagNumber(8)
  void clearPlanLabel() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get maskedAccount => $_getSZ(8);
  @$pb.TagNumber(9)
  set maskedAccount($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaskedAccount() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaskedAccount() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<QuotaWindow> get windows => $_getList(9);

  @$pb.TagNumber(11)
  ExtraUsageInfo get extraUsage => $_getN(10);
  @$pb.TagNumber(11)
  set extraUsage(ExtraUsageInfo value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasExtraUsage() => $_has(10);
  @$pb.TagNumber(11)
  void clearExtraUsage() => $_clearField(11);
  @$pb.TagNumber(11)
  ExtraUsageInfo ensureExtraUsage() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.String get dataSource => $_getSZ(11);
  @$pb.TagNumber(12)
  set dataSource($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDataSource() => $_has(11);
  @$pb.TagNumber(12)
  void clearDataSource() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get fetchedAtUnixMs => $_getI64(12);
  @$pb.TagNumber(13)
  set fetchedAtUnixMs($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasFetchedAtUnixMs() => $_has(12);
  @$pb.TagNumber(13)
  void clearFetchedAtUnixMs() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get cooldownUntilUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set cooldownUntilUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCooldownUntilUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearCooldownUntilUnixMs() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get statusMessage => $_getSZ(14);
  @$pb.TagNumber(15)
  set statusMessage($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasStatusMessage() => $_has(14);
  @$pb.TagNumber(15)
  void clearStatusMessage() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get diagnosticCode => $_getSZ(15);
  @$pb.TagNumber(16)
  set diagnosticCode($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasDiagnosticCode() => $_has(15);
  @$pb.TagNumber(16)
  void clearDiagnosticCode() => $_clearField(16);

  @$pb.TagNumber(17)
  $1.UsageMetrics get rangeLocalUsage => $_getN(16);
  @$pb.TagNumber(17)
  set rangeLocalUsage($1.UsageMetrics value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasRangeLocalUsage() => $_has(16);
  @$pb.TagNumber(17)
  void clearRangeLocalUsage() => $_clearField(17);
  @$pb.TagNumber(17)
  $1.UsageMetrics ensureRangeLocalUsage() => $_ensure(16);

  @$pb.TagNumber(18)
  $core.int get rangeTurnCount => $_getIZ(17);
  @$pb.TagNumber(18)
  set rangeTurnCount($core.int value) => $_setUnsignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasRangeTurnCount() => $_has(17);
  @$pb.TagNumber(18)
  void clearRangeTurnCount() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.int get rangeSessionCount => $_getIZ(18);
  @$pb.TagNumber(19)
  set rangeSessionCount($core.int value) => $_setUnsignedInt32(18, value);
  @$pb.TagNumber(19)
  $core.bool hasRangeSessionCount() => $_has(18);
  @$pb.TagNumber(19)
  void clearRangeSessionCount() => $_clearField(19);

  /// Explicit completeness presence: absent=legacy daemon, true=authoritative full set, false=partial/degraded.
  @$pb.TagNumber(20)
  $core.bool get windowsComplete => $_getBF(19);
  @$pb.TagNumber(20)
  set windowsComplete($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasWindowsComplete() => $_has(19);
  @$pb.TagNumber(20)
  void clearWindowsComplete() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get accountId => $_getSZ(20);
  @$pb.TagNumber(21)
  set accountId($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasAccountId() => $_has(20);
  @$pb.TagNumber(21)
  void clearAccountId() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get accountLabel => $_getSZ(21);
  @$pb.TagNumber(22)
  set accountLabel($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasAccountLabel() => $_has(21);
  @$pb.TagNumber(22)
  void clearAccountLabel() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.bool get isDefaultAccount => $_getBF(22);
  @$pb.TagNumber(23)
  set isDefaultAccount($core.bool value) => $_setBool(22, value);
  @$pb.TagNumber(23)
  $core.bool hasIsDefaultAccount() => $_has(22);
  @$pb.TagNumber(23)
  void clearIsDefaultAccount() => $_clearField(23);

  /// Pre-redaction anonymous subject hash: SHA256("verdor-quota-subject-v1:" + provider_id + ":" + normalized_raw_identity)[:16] hex.
  @$pb.TagNumber(24)
  $core.String get accountIdentityHash => $_getSZ(23);
  @$pb.TagNumber(24)
  set accountIdentityHash($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasAccountIdentityHash() => $_has(23);
  @$pb.TagNumber(24)
  void clearAccountIdentityHash() => $_clearField(24);
}

/// UsageDailyBucket aggregates local token and estimated cost totals for one calendar day.
class UsageDailyBucket extends $pb.GeneratedMessage {
  factory UsageDailyBucket({
    $core.String? dayKey,
    $1.UsageMetrics? total,
    $core.int? turnCount,
    $core.Iterable<$core.MapEntry<$core.String, $1.UsageMetrics>>? byProvider,
  }) {
    final result = UsageDailyBucket._();
    if (dayKey != null) result.dayKey = dayKey;
    if (total != null) result.total = total;
    if (turnCount != null) result.turnCount = turnCount;
    if (byProvider != null) result.byProvider.addEntries(byProvider);
    return result;
  }

  UsageDailyBucket._();

  factory UsageDailyBucket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageDailyBucket()..mergeFromBuffer(data, registry);
  factory UsageDailyBucket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageDailyBucket()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageDailyBucket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UsageDailyBucket.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'dayKey')
    ..aOM<$1.UsageMetrics>(2, _omitFieldNames ? '' : 'total',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'turnCount', fieldType: $pb.PbFieldType.OU3)
    ..m<$core.String, $1.UsageMetrics>(4, _omitFieldNames ? '' : 'byProvider',
        entryClassName: 'UsageDailyBucket.ByProviderEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: $1.UsageMetrics.$_createMessage,
        valueDefaultOrMaker: $1.UsageMetrics.getDefault,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageDailyBucket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageDailyBucket copyWith(void Function(UsageDailyBucket) updates) =>
      super.copyWith((message) => updates(message as UsageDailyBucket))
          as UsageDailyBucket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageDailyBucket() / UsageDailyBucket.new instead')
  static UsageDailyBucket create() => UsageDailyBucket._();
  static $pb.GeneratedMessage $_createMessage() => UsageDailyBucket._();
  @$core.override
  UsageDailyBucket createEmptyInstance() => UsageDailyBucket._();
  @$core.pragma('dart2js:noInline')
  static UsageDailyBucket getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageDailyBucket>(
          UsageDailyBucket.$_createMessage);
  static UsageDailyBucket? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dayKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set dayKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDayKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearDayKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.UsageMetrics get total => $_getN(1);
  @$pb.TagNumber(2)
  set total($1.UsageMetrics value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.UsageMetrics ensureTotal() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get turnCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set turnCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $1.UsageMetrics> get byProvider => $_getMap(3);
}

/// ModelUsageRow aggregates local usage for one (provider_id, model_id) pair.
class ModelUsageRow extends $pb.GeneratedMessage {
  factory ModelUsageRow({
    $core.String? providerId,
    $core.String? providerDisplayName,
    $core.String? iconKey,
    $core.String? modelId,
    $1.UsageMetrics? usage,
    $core.int? turnCount,
    $core.bool? costEstimated,
    $core.String? accountId,
    $core.String? accountLabel,
  }) {
    final result = ModelUsageRow._();
    if (providerId != null) result.providerId = providerId;
    if (providerDisplayName != null)
      result.providerDisplayName = providerDisplayName;
    if (iconKey != null) result.iconKey = iconKey;
    if (modelId != null) result.modelId = modelId;
    if (usage != null) result.usage = usage;
    if (turnCount != null) result.turnCount = turnCount;
    if (costEstimated != null) result.costEstimated = costEstimated;
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    return result;
  }

  ModelUsageRow._();

  factory ModelUsageRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelUsageRow()..mergeFromBuffer(data, registry);
  factory ModelUsageRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelUsageRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelUsageRow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelUsageRow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'providerDisplayName')
    ..aOS(3, _omitFieldNames ? '' : 'iconKey')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..aOM<$1.UsageMetrics>(5, _omitFieldNames ? '' : 'usage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aI(6, _omitFieldNames ? '' : 'turnCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'costEstimated')
    ..aOS(8, _omitFieldNames ? '' : 'accountId')
    ..aOS(9, _omitFieldNames ? '' : 'accountLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelUsageRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelUsageRow copyWith(void Function(ModelUsageRow) updates) =>
      super.copyWith((message) => updates(message as ModelUsageRow))
          as ModelUsageRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModelUsageRow() / ModelUsageRow.new instead')
  static ModelUsageRow create() => ModelUsageRow._();
  static $pb.GeneratedMessage $_createMessage() => ModelUsageRow._();
  @$core.override
  ModelUsageRow createEmptyInstance() => ModelUsageRow._();
  @$core.pragma('dart2js:noInline')
  static ModelUsageRow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModelUsageRow>(
          ModelUsageRow.$_createMessage);
  static ModelUsageRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerDisplayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerDisplayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get iconKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set iconKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIconKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearIconKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.UsageMetrics get usage => $_getN(4);
  @$pb.TagNumber(5)
  set usage($1.UsageMetrics value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUsage() => $_has(4);
  @$pb.TagNumber(5)
  void clearUsage() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.UsageMetrics ensureUsage() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.int get turnCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set turnCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTurnCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearTurnCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get costEstimated => $_getBF(6);
  @$pb.TagNumber(7)
  set costEstimated($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCostEstimated() => $_has(6);
  @$pb.TagNumber(7)
  void clearCostEstimated() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get accountId => $_getSZ(7);
  @$pb.TagNumber(8)
  set accountId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountId() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get accountLabel => $_getSZ(8);
  @$pb.TagNumber(9)
  set accountLabel($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAccountLabel() => $_has(8);
  @$pb.TagNumber(9)
  void clearAccountLabel() => $_clearField(9);
}

/// ProjectUsageRow aggregates local usage for one registered project (empty project_id denotes free chats).
class ProjectUsageRow extends $pb.GeneratedMessage {
  factory ProjectUsageRow({
    $core.String? projectId,
    $core.String? displayName,
    $1.UsageMetrics? usage,
    $core.int? sessionCount,
    $core.int? turnCount,
  }) {
    final result = ProjectUsageRow._();
    if (projectId != null) result.projectId = projectId;
    if (displayName != null) result.displayName = displayName;
    if (usage != null) result.usage = usage;
    if (sessionCount != null) result.sessionCount = sessionCount;
    if (turnCount != null) result.turnCount = turnCount;
    return result;
  }

  ProjectUsageRow._();

  factory ProjectUsageRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectUsageRow()..mergeFromBuffer(data, registry);
  factory ProjectUsageRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectUsageRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectUsageRow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProjectUsageRow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOM<$1.UsageMetrics>(3, _omitFieldNames ? '' : 'usage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'sessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'turnCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectUsageRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectUsageRow copyWith(void Function(ProjectUsageRow) updates) =>
      super.copyWith((message) => updates(message as ProjectUsageRow))
          as ProjectUsageRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectUsageRow() / ProjectUsageRow.new instead')
  static ProjectUsageRow create() => ProjectUsageRow._();
  static $pb.GeneratedMessage $_createMessage() => ProjectUsageRow._();
  @$core.override
  ProjectUsageRow createEmptyInstance() => ProjectUsageRow._();
  @$core.pragma('dart2js:noInline')
  static ProjectUsageRow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectUsageRow>(
          ProjectUsageRow.$_createMessage);
  static ProjectUsageRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.UsageMetrics get usage => $_getN(2);
  @$pb.TagNumber(3)
  set usage($1.UsageMetrics value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUsage() => $_has(2);
  @$pb.TagNumber(3)
  void clearUsage() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.UsageMetrics ensureUsage() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get sessionCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set sessionCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get turnCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set turnCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTurnCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearTurnCount() => $_clearField(5);
}

/// TopUsageSessionRow summarizes one high-consumption session for drill-down navigation.
class TopUsageSessionRow extends $pb.GeneratedMessage {
  factory TopUsageSessionRow({
    $core.String? sessionId,
    $core.String? title,
    $core.String? projectName,
    $core.String? modelId,
    $1.UsageMetrics? usage,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = TopUsageSessionRow._();
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (projectName != null) result.projectName = projectName;
    if (modelId != null) result.modelId = modelId;
    if (usage != null) result.usage = usage;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  TopUsageSessionRow._();

  factory TopUsageSessionRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TopUsageSessionRow()..mergeFromBuffer(data, registry);
  factory TopUsageSessionRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TopUsageSessionRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TopUsageSessionRow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TopUsageSessionRow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'projectName')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..aOM<$1.UsageMetrics>(5, _omitFieldNames ? '' : 'usage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TopUsageSessionRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TopUsageSessionRow copyWith(void Function(TopUsageSessionRow) updates) =>
      super.copyWith((message) => updates(message as TopUsageSessionRow))
          as TopUsageSessionRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TopUsageSessionRow() / TopUsageSessionRow.new instead')
  static TopUsageSessionRow create() => TopUsageSessionRow._();
  static $pb.GeneratedMessage $_createMessage() => TopUsageSessionRow._();
  @$core.override
  TopUsageSessionRow createEmptyInstance() => TopUsageSessionRow._();
  @$core.pragma('dart2js:noInline')
  static TopUsageSessionRow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TopUsageSessionRow>(
          TopUsageSessionRow.$_createMessage);
  static TopUsageSessionRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get projectName => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectName() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.UsageMetrics get usage => $_getN(4);
  @$pb.TagNumber(5)
  set usage($1.UsageMetrics value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUsage() => $_has(4);
  @$pb.TagNumber(5)
  void clearUsage() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.UsageMetrics ensureUsage() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);
}

/// UsageLocalSummary holds overall KPI totals for the requested time range.
class UsageLocalSummary extends $pb.GeneratedMessage {
  factory UsageLocalSummary({
    $1.UsageMetrics? total,
    $core.double? cacheHitRate,
    $core.int? totalTurns,
    $core.int? activeSessions,
    $core.int? activeProviders,
    $core.bool? hasEstimatedCost,
  }) {
    final result = UsageLocalSummary._();
    if (total != null) result.total = total;
    if (cacheHitRate != null) result.cacheHitRate = cacheHitRate;
    if (totalTurns != null) result.totalTurns = totalTurns;
    if (activeSessions != null) result.activeSessions = activeSessions;
    if (activeProviders != null) result.activeProviders = activeProviders;
    if (hasEstimatedCost != null) result.hasEstimatedCost = hasEstimatedCost;
    return result;
  }

  UsageLocalSummary._();

  factory UsageLocalSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageLocalSummary()..mergeFromBuffer(data, registry);
  factory UsageLocalSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageLocalSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageLocalSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UsageLocalSummary.$_createMessage)
    ..aOM<$1.UsageMetrics>(1, _omitFieldNames ? '' : 'total',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aD(2, _omitFieldNames ? '' : 'cacheHitRate')
    ..aI(3, _omitFieldNames ? '' : 'totalTurns', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'activeSessions',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'activeProviders',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'hasEstimatedCost')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageLocalSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageLocalSummary copyWith(void Function(UsageLocalSummary) updates) =>
      super.copyWith((message) => updates(message as UsageLocalSummary))
          as UsageLocalSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageLocalSummary() / UsageLocalSummary.new instead')
  static UsageLocalSummary create() => UsageLocalSummary._();
  static $pb.GeneratedMessage $_createMessage() => UsageLocalSummary._();
  @$core.override
  UsageLocalSummary createEmptyInstance() => UsageLocalSummary._();
  @$core.pragma('dart2js:noInline')
  static UsageLocalSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageLocalSummary>(
          UsageLocalSummary.$_createMessage);
  static UsageLocalSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $1.UsageMetrics get total => $_getN(0);
  @$pb.TagNumber(1)
  set total($1.UsageMetrics value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTotal() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotal() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.UsageMetrics ensureTotal() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.double get cacheHitRate => $_getN(1);
  @$pb.TagNumber(2)
  set cacheHitRate($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCacheHitRate() => $_has(1);
  @$pb.TagNumber(2)
  void clearCacheHitRate() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalTurns => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalTurns($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalTurns() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalTurns() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get activeSessions => $_getIZ(3);
  @$pb.TagNumber(4)
  set activeSessions($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActiveSessions() => $_has(3);
  @$pb.TagNumber(4)
  void clearActiveSessions() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get activeProviders => $_getIZ(4);
  @$pb.TagNumber(5)
  set activeProviders($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActiveProviders() => $_has(4);
  @$pb.TagNumber(5)
  void clearActiveProviders() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get hasEstimatedCost => $_getBF(5);
  @$pb.TagNumber(6)
  set hasEstimatedCost($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHasEstimatedCost() => $_has(5);
  @$pb.TagNumber(6)
  void clearHasEstimatedCost() => $_clearField(6);
}

class GetUsageOverviewRequest extends $pb.GeneratedMessage {
  factory GetUsageOverviewRequest({
    UsageTimeRange? range,
    $core.int? tzOffsetMinutes,
    $core.bool? includeUnsignedProviders,
  }) {
    final result = GetUsageOverviewRequest._();
    if (range != null) result.range = range;
    if (tzOffsetMinutes != null) result.tzOffsetMinutes = tzOffsetMinutes;
    if (includeUnsignedProviders != null)
      result.includeUnsignedProviders = includeUnsignedProviders;
    return result;
  }

  GetUsageOverviewRequest._();

  factory GetUsageOverviewRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageOverviewRequest()..mergeFromBuffer(data, registry);
  factory GetUsageOverviewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageOverviewRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUsageOverviewRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetUsageOverviewRequest.$_createMessage)
    ..aE<UsageTimeRange>(1, _omitFieldNames ? '' : 'range',
        enumValues: UsageTimeRange.values)
    ..aI(2, _omitFieldNames ? '' : 'tzOffsetMinutes')
    ..aOB(3, _omitFieldNames ? '' : 'includeUnsignedProviders')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageOverviewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageOverviewRequest copyWith(
          void Function(GetUsageOverviewRequest) updates) =>
      super.copyWith((message) => updates(message as GetUsageOverviewRequest))
          as GetUsageOverviewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetUsageOverviewRequest() / GetUsageOverviewRequest.new instead')
  static GetUsageOverviewRequest create() => GetUsageOverviewRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetUsageOverviewRequest._();
  @$core.override
  GetUsageOverviewRequest createEmptyInstance() => GetUsageOverviewRequest._();
  @$core.pragma('dart2js:noInline')
  static GetUsageOverviewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUsageOverviewRequest>(
          GetUsageOverviewRequest.$_createMessage);
  static GetUsageOverviewRequest? _defaultInstance;

  @$pb.TagNumber(1)
  UsageTimeRange get range => $_getN(0);
  @$pb.TagNumber(1)
  set range(UsageTimeRange value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRange() => $_has(0);
  @$pb.TagNumber(1)
  void clearRange() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get tzOffsetMinutes => $_getIZ(1);
  @$pb.TagNumber(2)
  set tzOffsetMinutes($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTzOffsetMinutes() => $_has(1);
  @$pb.TagNumber(2)
  void clearTzOffsetMinutes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeUnsignedProviders => $_getBF(2);
  @$pb.TagNumber(3)
  set includeUnsignedProviders($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeUnsignedProviders() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeUnsignedProviders() => $_clearField(3);
}

class GetUsageOverviewResponse extends $pb.GeneratedMessage {
  factory GetUsageOverviewResponse({
    $core.Iterable<ProviderQuotaSnapshot>? providers,
    $core.int? unsignedProviderCount,
    UsageLocalSummary? localSummary,
    $core.Iterable<UsageDailyBucket>? dailyBuckets,
    $core.Iterable<ModelUsageRow>? topModels,
    $core.Iterable<ProjectUsageRow>? topProjects,
    $fixnum.Int64? generatedAtUnixMs,
  }) {
    final result = GetUsageOverviewResponse._();
    if (providers != null) result.providers.addAll(providers);
    if (unsignedProviderCount != null)
      result.unsignedProviderCount = unsignedProviderCount;
    if (localSummary != null) result.localSummary = localSummary;
    if (dailyBuckets != null) result.dailyBuckets.addAll(dailyBuckets);
    if (topModels != null) result.topModels.addAll(topModels);
    if (topProjects != null) result.topProjects.addAll(topProjects);
    if (generatedAtUnixMs != null) result.generatedAtUnixMs = generatedAtUnixMs;
    return result;
  }

  GetUsageOverviewResponse._();

  factory GetUsageOverviewResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageOverviewResponse()..mergeFromBuffer(data, registry);
  factory GetUsageOverviewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageOverviewResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUsageOverviewResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetUsageOverviewResponse.$_createMessage)
    ..pPM<ProviderQuotaSnapshot>(1, _omitFieldNames ? '' : 'providers',
        subBuilder: ProviderQuotaSnapshot.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'unsignedProviderCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOM<UsageLocalSummary>(3, _omitFieldNames ? '' : 'localSummary',
        subBuilder: UsageLocalSummary.$_createMessage)
    ..pPM<UsageDailyBucket>(4, _omitFieldNames ? '' : 'dailyBuckets',
        subBuilder: UsageDailyBucket.$_createMessage)
    ..pPM<ModelUsageRow>(5, _omitFieldNames ? '' : 'topModels',
        subBuilder: ModelUsageRow.$_createMessage)
    ..pPM<ProjectUsageRow>(6, _omitFieldNames ? '' : 'topProjects',
        subBuilder: ProjectUsageRow.$_createMessage)
    ..aInt64(7, _omitFieldNames ? '' : 'generatedAtUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageOverviewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageOverviewResponse copyWith(
          void Function(GetUsageOverviewResponse) updates) =>
      super.copyWith((message) => updates(message as GetUsageOverviewResponse))
          as GetUsageOverviewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetUsageOverviewResponse() / GetUsageOverviewResponse.new instead')
  static GetUsageOverviewResponse create() => GetUsageOverviewResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetUsageOverviewResponse._();
  @$core.override
  GetUsageOverviewResponse createEmptyInstance() =>
      GetUsageOverviewResponse._();
  @$core.pragma('dart2js:noInline')
  static GetUsageOverviewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUsageOverviewResponse>(
          GetUsageOverviewResponse.$_createMessage);
  static GetUsageOverviewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProviderQuotaSnapshot> get providers => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get unsignedProviderCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set unsignedProviderCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnsignedProviderCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnsignedProviderCount() => $_clearField(2);

  @$pb.TagNumber(3)
  UsageLocalSummary get localSummary => $_getN(2);
  @$pb.TagNumber(3)
  set localSummary(UsageLocalSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLocalSummary() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocalSummary() => $_clearField(3);
  @$pb.TagNumber(3)
  UsageLocalSummary ensureLocalSummary() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<UsageDailyBucket> get dailyBuckets => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<ModelUsageRow> get topModels => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<ProjectUsageRow> get topProjects => $_getList(5);

  @$pb.TagNumber(7)
  $fixnum.Int64 get generatedAtUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set generatedAtUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGeneratedAtUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearGeneratedAtUnixMs() => $_clearField(7);
}

class RefreshProviderQuotaRequest extends $pb.GeneratedMessage {
  factory RefreshProviderQuotaRequest({
    $core.String? providerId,
    $core.bool? force,
    $core.String? accountId,
  }) {
    final result = RefreshProviderQuotaRequest._();
    if (providerId != null) result.providerId = providerId;
    if (force != null) result.force = force;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  RefreshProviderQuotaRequest._();

  factory RefreshProviderQuotaRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshProviderQuotaRequest()..mergeFromBuffer(data, registry);
  factory RefreshProviderQuotaRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshProviderQuotaRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshProviderQuotaRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RefreshProviderQuotaRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'force')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshProviderQuotaRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshProviderQuotaRequest copyWith(
          void Function(RefreshProviderQuotaRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RefreshProviderQuotaRequest))
          as RefreshProviderQuotaRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshProviderQuotaRequest() / RefreshProviderQuotaRequest.new instead')
  static RefreshProviderQuotaRequest create() =>
      RefreshProviderQuotaRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RefreshProviderQuotaRequest._();
  @$core.override
  RefreshProviderQuotaRequest createEmptyInstance() =>
      RefreshProviderQuotaRequest._();
  @$core.pragma('dart2js:noInline')
  static RefreshProviderQuotaRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshProviderQuotaRequest>(
          RefreshProviderQuotaRequest.$_createMessage);
  static RefreshProviderQuotaRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get force => $_getBF(1);
  @$pb.TagNumber(2)
  set force($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForce() => $_has(1);
  @$pb.TagNumber(2)
  void clearForce() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);
}

class RefreshProviderQuotaResponse extends $pb.GeneratedMessage {
  factory RefreshProviderQuotaResponse({
    $core.Iterable<ProviderQuotaSnapshot>? providers,
    $core.int? refreshedCount,
    $core.int? skippedCooldownCount,
  }) {
    final result = RefreshProviderQuotaResponse._();
    if (providers != null) result.providers.addAll(providers);
    if (refreshedCount != null) result.refreshedCount = refreshedCount;
    if (skippedCooldownCount != null)
      result.skippedCooldownCount = skippedCooldownCount;
    return result;
  }

  RefreshProviderQuotaResponse._();

  factory RefreshProviderQuotaResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshProviderQuotaResponse()..mergeFromBuffer(data, registry);
  factory RefreshProviderQuotaResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshProviderQuotaResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshProviderQuotaResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RefreshProviderQuotaResponse.$_createMessage)
    ..pPM<ProviderQuotaSnapshot>(1, _omitFieldNames ? '' : 'providers',
        subBuilder: ProviderQuotaSnapshot.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'refreshedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'skippedCooldownCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshProviderQuotaResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshProviderQuotaResponse copyWith(
          void Function(RefreshProviderQuotaResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RefreshProviderQuotaResponse))
          as RefreshProviderQuotaResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshProviderQuotaResponse() / RefreshProviderQuotaResponse.new instead')
  static RefreshProviderQuotaResponse create() =>
      RefreshProviderQuotaResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RefreshProviderQuotaResponse._();
  @$core.override
  RefreshProviderQuotaResponse createEmptyInstance() =>
      RefreshProviderQuotaResponse._();
  @$core.pragma('dart2js:noInline')
  static RefreshProviderQuotaResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshProviderQuotaResponse>(
          RefreshProviderQuotaResponse.$_createMessage);
  static RefreshProviderQuotaResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProviderQuotaSnapshot> get providers => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get refreshedCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set refreshedCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshedCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshedCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get skippedCooldownCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set skippedCooldownCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSkippedCooldownCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSkippedCooldownCount() => $_clearField(3);
}

class GetProviderUsageDetailRequest extends $pb.GeneratedMessage {
  factory GetProviderUsageDetailRequest({
    $core.String? providerId,
    UsageTimeRange? range,
    $core.int? tzOffsetMinutes,
    $core.String? accountId,
  }) {
    final result = GetProviderUsageDetailRequest._();
    if (providerId != null) result.providerId = providerId;
    if (range != null) result.range = range;
    if (tzOffsetMinutes != null) result.tzOffsetMinutes = tzOffsetMinutes;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  GetProviderUsageDetailRequest._();

  factory GetProviderUsageDetailRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProviderUsageDetailRequest()..mergeFromBuffer(data, registry);
  factory GetProviderUsageDetailRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProviderUsageDetailRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProviderUsageDetailRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetProviderUsageDetailRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aE<UsageTimeRange>(2, _omitFieldNames ? '' : 'range',
        enumValues: UsageTimeRange.values)
    ..aI(3, _omitFieldNames ? '' : 'tzOffsetMinutes')
    ..aOS(4, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProviderUsageDetailRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProviderUsageDetailRequest copyWith(
          void Function(GetProviderUsageDetailRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetProviderUsageDetailRequest))
          as GetProviderUsageDetailRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetProviderUsageDetailRequest() / GetProviderUsageDetailRequest.new instead')
  static GetProviderUsageDetailRequest create() =>
      GetProviderUsageDetailRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetProviderUsageDetailRequest._();
  @$core.override
  GetProviderUsageDetailRequest createEmptyInstance() =>
      GetProviderUsageDetailRequest._();
  @$core.pragma('dart2js:noInline')
  static GetProviderUsageDetailRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProviderUsageDetailRequest>(
          GetProviderUsageDetailRequest.$_createMessage);
  static GetProviderUsageDetailRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  UsageTimeRange get range => $_getN(1);
  @$pb.TagNumber(2)
  set range(UsageTimeRange value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRange() => $_has(1);
  @$pb.TagNumber(2)
  void clearRange() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get tzOffsetMinutes => $_getIZ(2);
  @$pb.TagNumber(3)
  set tzOffsetMinutes($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTzOffsetMinutes() => $_has(2);
  @$pb.TagNumber(3)
  void clearTzOffsetMinutes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get accountId => $_getSZ(3);
  @$pb.TagNumber(4)
  set accountId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountId() => $_has(3);
  @$pb.TagNumber(4)
  void clearAccountId() => $_clearField(4);
}

class GetProviderUsageDetailResponse extends $pb.GeneratedMessage {
  factory GetProviderUsageDetailResponse({
    ProviderQuotaSnapshot? snapshot,
    $core.Iterable<ModelUsageRow>? models,
    $core.Iterable<TopUsageSessionRow>? topSessions,
    $core.Iterable<UsageDailyBucket>? dailyBuckets,
  }) {
    final result = GetProviderUsageDetailResponse._();
    if (snapshot != null) result.snapshot = snapshot;
    if (models != null) result.models.addAll(models);
    if (topSessions != null) result.topSessions.addAll(topSessions);
    if (dailyBuckets != null) result.dailyBuckets.addAll(dailyBuckets);
    return result;
  }

  GetProviderUsageDetailResponse._();

  factory GetProviderUsageDetailResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProviderUsageDetailResponse()..mergeFromBuffer(data, registry);
  factory GetProviderUsageDetailResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProviderUsageDetailResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProviderUsageDetailResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetProviderUsageDetailResponse.$_createMessage)
    ..aOM<ProviderQuotaSnapshot>(1, _omitFieldNames ? '' : 'snapshot',
        subBuilder: ProviderQuotaSnapshot.$_createMessage)
    ..pPM<ModelUsageRow>(2, _omitFieldNames ? '' : 'models',
        subBuilder: ModelUsageRow.$_createMessage)
    ..pPM<TopUsageSessionRow>(3, _omitFieldNames ? '' : 'topSessions',
        subBuilder: TopUsageSessionRow.$_createMessage)
    ..pPM<UsageDailyBucket>(4, _omitFieldNames ? '' : 'dailyBuckets',
        subBuilder: UsageDailyBucket.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProviderUsageDetailResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProviderUsageDetailResponse copyWith(
          void Function(GetProviderUsageDetailResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetProviderUsageDetailResponse))
          as GetProviderUsageDetailResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetProviderUsageDetailResponse() / GetProviderUsageDetailResponse.new instead')
  static GetProviderUsageDetailResponse create() =>
      GetProviderUsageDetailResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetProviderUsageDetailResponse._();
  @$core.override
  GetProviderUsageDetailResponse createEmptyInstance() =>
      GetProviderUsageDetailResponse._();
  @$core.pragma('dart2js:noInline')
  static GetProviderUsageDetailResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProviderUsageDetailResponse>(
          GetProviderUsageDetailResponse.$_createMessage);
  static GetProviderUsageDetailResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProviderQuotaSnapshot get snapshot => $_getN(0);
  @$pb.TagNumber(1)
  set snapshot(ProviderQuotaSnapshot value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshot() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshot() => $_clearField(1);
  @$pb.TagNumber(1)
  ProviderQuotaSnapshot ensureSnapshot() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ModelUsageRow> get models => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<TopUsageSessionRow> get topSessions => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<UsageDailyBucket> get dailyBuckets => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
