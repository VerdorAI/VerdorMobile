// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/computer.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'computer.pbenum.dart';
import 'session.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'computer.pbenum.dart';

class ComputerCapabilities extends $pb.GeneratedMessage {
  factory ComputerCapabilities({
    $core.String? platform,
    $core.String? arch,
    $core.String? sessionType,
    $core.String? helperVersion,
    $core.bool? semanticRead,
    $core.bool? semanticWrite,
    $core.bool? singleWindowImage,
    $core.bool? overlayPositioning,
    $core.bool? independentStopReady,
    $core.bool? humanInputDetection,
    $core.Iterable<$core.String>? missingRequirements,
    $core.String? signingSubject,
  }) {
    final result = ComputerCapabilities._();
    if (platform != null) result.platform = platform;
    if (arch != null) result.arch = arch;
    if (sessionType != null) result.sessionType = sessionType;
    if (helperVersion != null) result.helperVersion = helperVersion;
    if (semanticRead != null) result.semanticRead = semanticRead;
    if (semanticWrite != null) result.semanticWrite = semanticWrite;
    if (singleWindowImage != null) result.singleWindowImage = singleWindowImage;
    if (overlayPositioning != null)
      result.overlayPositioning = overlayPositioning;
    if (independentStopReady != null)
      result.independentStopReady = independentStopReady;
    if (humanInputDetection != null)
      result.humanInputDetection = humanInputDetection;
    if (missingRequirements != null)
      result.missingRequirements.addAll(missingRequirements);
    if (signingSubject != null) result.signingSubject = signingSubject;
    return result;
  }

  ComputerCapabilities._();

  factory ComputerCapabilities.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCapabilities()..mergeFromBuffer(data, registry);
  factory ComputerCapabilities.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCapabilities()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerCapabilities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerCapabilities.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'platform')
    ..aOS(2, _omitFieldNames ? '' : 'arch')
    ..aOS(3, _omitFieldNames ? '' : 'sessionType')
    ..aOS(4, _omitFieldNames ? '' : 'helperVersion')
    ..aOB(5, _omitFieldNames ? '' : 'semanticRead')
    ..aOB(6, _omitFieldNames ? '' : 'semanticWrite')
    ..aOB(7, _omitFieldNames ? '' : 'singleWindowImage')
    ..aOB(8, _omitFieldNames ? '' : 'overlayPositioning')
    ..aOB(9, _omitFieldNames ? '' : 'independentStopReady')
    ..aOB(10, _omitFieldNames ? '' : 'humanInputDetection')
    ..pPS(11, _omitFieldNames ? '' : 'missingRequirements')
    ..aOS(12, _omitFieldNames ? '' : 'signingSubject')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCapabilities clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCapabilities copyWith(void Function(ComputerCapabilities) updates) =>
      super.copyWith((message) => updates(message as ComputerCapabilities))
          as ComputerCapabilities;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerCapabilities() / ComputerCapabilities.new instead')
  static ComputerCapabilities create() => ComputerCapabilities._();
  static $pb.GeneratedMessage $_createMessage() => ComputerCapabilities._();
  @$core.override
  ComputerCapabilities createEmptyInstance() => ComputerCapabilities._();
  @$core.pragma('dart2js:noInline')
  static ComputerCapabilities getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerCapabilities>(
          ComputerCapabilities.$_createMessage);
  static ComputerCapabilities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get platform => $_getSZ(0);
  @$pb.TagNumber(1)
  set platform($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlatform() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlatform() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get arch => $_getSZ(1);
  @$pb.TagNumber(2)
  set arch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArch() => $_has(1);
  @$pb.TagNumber(2)
  void clearArch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionType => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionType($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionType() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get helperVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set helperVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHelperVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearHelperVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get semanticRead => $_getBF(4);
  @$pb.TagNumber(5)
  set semanticRead($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSemanticRead() => $_has(4);
  @$pb.TagNumber(5)
  void clearSemanticRead() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get semanticWrite => $_getBF(5);
  @$pb.TagNumber(6)
  set semanticWrite($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSemanticWrite() => $_has(5);
  @$pb.TagNumber(6)
  void clearSemanticWrite() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get singleWindowImage => $_getBF(6);
  @$pb.TagNumber(7)
  set singleWindowImage($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSingleWindowImage() => $_has(6);
  @$pb.TagNumber(7)
  void clearSingleWindowImage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get overlayPositioning => $_getBF(7);
  @$pb.TagNumber(8)
  set overlayPositioning($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOverlayPositioning() => $_has(7);
  @$pb.TagNumber(8)
  void clearOverlayPositioning() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get independentStopReady => $_getBF(8);
  @$pb.TagNumber(9)
  set independentStopReady($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIndependentStopReady() => $_has(8);
  @$pb.TagNumber(9)
  void clearIndependentStopReady() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get humanInputDetection => $_getBF(9);
  @$pb.TagNumber(10)
  set humanInputDetection($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasHumanInputDetection() => $_has(9);
  @$pb.TagNumber(10)
  void clearHumanInputDetection() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get missingRequirements => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get signingSubject => $_getSZ(11);
  @$pb.TagNumber(12)
  set signingSubject($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSigningSubject() => $_has(11);
  @$pb.TagNumber(12)
  void clearSigningSubject() => $_clearField(12);
}

class ComputerClientHello extends $pb.GeneratedMessage {
  factory ComputerClientHello({
    $core.int? protocolVersion,
    $core.String? clientId,
    $fixnum.Int64? connectionGeneration,
    ComputerCapabilities? capabilities,
    $core.String? desktopExecutablePath,
    $core.String? desktopVersion,
  }) {
    final result = ComputerClientHello._();
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (clientId != null) result.clientId = clientId;
    if (connectionGeneration != null)
      result.connectionGeneration = connectionGeneration;
    if (capabilities != null) result.capabilities = capabilities;
    if (desktopExecutablePath != null)
      result.desktopExecutablePath = desktopExecutablePath;
    if (desktopVersion != null) result.desktopVersion = desktopVersion;
    return result;
  }

  ComputerClientHello._();

  factory ComputerClientHello.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientHello()..mergeFromBuffer(data, registry);
  factory ComputerClientHello.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientHello()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerClientHello',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerClientHello.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'connectionGeneration', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ComputerCapabilities>(4, _omitFieldNames ? '' : 'capabilities',
        subBuilder: ComputerCapabilities.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'desktopExecutablePath')
    ..aOS(6, _omitFieldNames ? '' : 'desktopVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientHello clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientHello copyWith(void Function(ComputerClientHello) updates) =>
      super.copyWith((message) => updates(message as ComputerClientHello))
          as ComputerClientHello;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ComputerClientHello() / ComputerClientHello.new instead')
  static ComputerClientHello create() => ComputerClientHello._();
  static $pb.GeneratedMessage $_createMessage() => ComputerClientHello._();
  @$core.override
  ComputerClientHello createEmptyInstance() => ComputerClientHello._();
  @$core.pragma('dart2js:noInline')
  static ComputerClientHello getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerClientHello>(
          ComputerClientHello.$_createMessage);
  static ComputerClientHello? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get connectionGeneration => $_getI64(2);
  @$pb.TagNumber(3)
  set connectionGeneration($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasConnectionGeneration() => $_has(2);
  @$pb.TagNumber(3)
  void clearConnectionGeneration() => $_clearField(3);

  @$pb.TagNumber(4)
  ComputerCapabilities get capabilities => $_getN(3);
  @$pb.TagNumber(4)
  set capabilities(ComputerCapabilities value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCapabilities() => $_has(3);
  @$pb.TagNumber(4)
  void clearCapabilities() => $_clearField(4);
  @$pb.TagNumber(4)
  ComputerCapabilities ensureCapabilities() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get desktopExecutablePath => $_getSZ(4);
  @$pb.TagNumber(5)
  set desktopExecutablePath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDesktopExecutablePath() => $_has(4);
  @$pb.TagNumber(5)
  void clearDesktopExecutablePath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get desktopVersion => $_getSZ(5);
  @$pb.TagNumber(6)
  set desktopVersion($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDesktopVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearDesktopVersion() => $_clearField(6);
}

class ComputerClientHeartbeat extends $pb.GeneratedMessage {
  factory ComputerClientHeartbeat({
    $fixnum.Int64? connectionGeneration,
    $core.String? activeLeaseId,
    $fixnum.Int64? controlEpoch,
    ComputerControlState? state,
    $core.bool? independentStopReady,
    $core.bool? screenLocked,
  }) {
    final result = ComputerClientHeartbeat._();
    if (connectionGeneration != null)
      result.connectionGeneration = connectionGeneration;
    if (activeLeaseId != null) result.activeLeaseId = activeLeaseId;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (state != null) result.state = state;
    if (independentStopReady != null)
      result.independentStopReady = independentStopReady;
    if (screenLocked != null) result.screenLocked = screenLocked;
    return result;
  }

  ComputerClientHeartbeat._();

  factory ComputerClientHeartbeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientHeartbeat()..mergeFromBuffer(data, registry);
  factory ComputerClientHeartbeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientHeartbeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerClientHeartbeat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerClientHeartbeat.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'connectionGeneration', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'activeLeaseId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<ComputerControlState>(4, _omitFieldNames ? '' : 'state',
        enumValues: ComputerControlState.values)
    ..aOB(5, _omitFieldNames ? '' : 'independentStopReady')
    ..aOB(6, _omitFieldNames ? '' : 'screenLocked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientHeartbeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientHeartbeat copyWith(
          void Function(ComputerClientHeartbeat) updates) =>
      super.copyWith((message) => updates(message as ComputerClientHeartbeat))
          as ComputerClientHeartbeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerClientHeartbeat() / ComputerClientHeartbeat.new instead')
  static ComputerClientHeartbeat create() => ComputerClientHeartbeat._();
  static $pb.GeneratedMessage $_createMessage() => ComputerClientHeartbeat._();
  @$core.override
  ComputerClientHeartbeat createEmptyInstance() => ComputerClientHeartbeat._();
  @$core.pragma('dart2js:noInline')
  static ComputerClientHeartbeat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerClientHeartbeat>(
          ComputerClientHeartbeat.$_createMessage);
  static ComputerClientHeartbeat? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get connectionGeneration => $_getI64(0);
  @$pb.TagNumber(1)
  set connectionGeneration($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectionGeneration() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectionGeneration() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get activeLeaseId => $_getSZ(1);
  @$pb.TagNumber(2)
  set activeLeaseId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveLeaseId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveLeaseId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get controlEpoch => $_getI64(2);
  @$pb.TagNumber(3)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasControlEpoch() => $_has(2);
  @$pb.TagNumber(3)
  void clearControlEpoch() => $_clearField(3);

  @$pb.TagNumber(4)
  ComputerControlState get state => $_getN(3);
  @$pb.TagNumber(4)
  set state(ComputerControlState value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasState() => $_has(3);
  @$pb.TagNumber(4)
  void clearState() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get independentStopReady => $_getBF(4);
  @$pb.TagNumber(5)
  set independentStopReady($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIndependentStopReady() => $_has(4);
  @$pb.TagNumber(5)
  void clearIndependentStopReady() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get screenLocked => $_getBF(5);
  @$pb.TagNumber(6)
  set screenLocked($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasScreenLocked() => $_has(5);
  @$pb.TagNumber(6)
  void clearScreenLocked() => $_clearField(6);
}

class ComputerPrepareTurnRequest extends $pb.GeneratedMessage {
  factory ComputerPrepareTurnRequest({
    $core.String? prepareId,
    $core.String? sessionId,
    $core.String? clientCmdId,
    $core.String? targetAlias,
    $core.String? targetFingerprint,
    $core.String? contentDigestSha256,
    $core.int? idleTimeoutMs,
    $core.int? hardTimeoutMs,
  }) {
    final result = ComputerPrepareTurnRequest._();
    if (prepareId != null) result.prepareId = prepareId;
    if (sessionId != null) result.sessionId = sessionId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (targetAlias != null) result.targetAlias = targetAlias;
    if (targetFingerprint != null) result.targetFingerprint = targetFingerprint;
    if (contentDigestSha256 != null)
      result.contentDigestSha256 = contentDigestSha256;
    if (idleTimeoutMs != null) result.idleTimeoutMs = idleTimeoutMs;
    if (hardTimeoutMs != null) result.hardTimeoutMs = hardTimeoutMs;
    return result;
  }

  ComputerPrepareTurnRequest._();

  factory ComputerPrepareTurnRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerPrepareTurnRequest()..mergeFromBuffer(data, registry);
  factory ComputerPrepareTurnRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerPrepareTurnRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerPrepareTurnRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerPrepareTurnRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prepareId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(4, _omitFieldNames ? '' : 'targetAlias')
    ..aOS(5, _omitFieldNames ? '' : 'targetFingerprint')
    ..aOS(6, _omitFieldNames ? '' : 'contentDigestSha256')
    ..aI(7, _omitFieldNames ? '' : 'idleTimeoutMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'hardTimeoutMs',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerPrepareTurnRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerPrepareTurnRequest copyWith(
          void Function(ComputerPrepareTurnRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ComputerPrepareTurnRequest))
          as ComputerPrepareTurnRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerPrepareTurnRequest() / ComputerPrepareTurnRequest.new instead')
  static ComputerPrepareTurnRequest create() => ComputerPrepareTurnRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ComputerPrepareTurnRequest._();
  @$core.override
  ComputerPrepareTurnRequest createEmptyInstance() =>
      ComputerPrepareTurnRequest._();
  @$core.pragma('dart2js:noInline')
  static ComputerPrepareTurnRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerPrepareTurnRequest>(
          ComputerPrepareTurnRequest.$_createMessage);
  static ComputerPrepareTurnRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prepareId => $_getSZ(0);
  @$pb.TagNumber(1)
  set prepareId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrepareId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrepareId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientCmdId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientCmdId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientCmdId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientCmdId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get targetAlias => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetAlias($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetAlias() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetAlias() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get targetFingerprint => $_getSZ(4);
  @$pb.TagNumber(5)
  set targetFingerprint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTargetFingerprint() => $_has(4);
  @$pb.TagNumber(5)
  void clearTargetFingerprint() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get contentDigestSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set contentDigestSha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasContentDigestSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearContentDigestSha256() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get idleTimeoutMs => $_getIZ(6);
  @$pb.TagNumber(7)
  set idleTimeoutMs($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIdleTimeoutMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearIdleTimeoutMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get hardTimeoutMs => $_getIZ(7);
  @$pb.TagNumber(8)
  set hardTimeoutMs($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHardTimeoutMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearHardTimeoutMs() => $_clearField(8);
}

class ComputerPrepareTurnResponse extends $pb.GeneratedMessage {
  factory ComputerPrepareTurnResponse({
    $core.String? prepareId,
    $core.bool? ok,
    $core.String? commitTicket,
    $core.int? expiresInMs,
    $core.String? errorCode,
    $core.String? errorMessage,
  }) {
    final result = ComputerPrepareTurnResponse._();
    if (prepareId != null) result.prepareId = prepareId;
    if (ok != null) result.ok = ok;
    if (commitTicket != null) result.commitTicket = commitTicket;
    if (expiresInMs != null) result.expiresInMs = expiresInMs;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  ComputerPrepareTurnResponse._();

  factory ComputerPrepareTurnResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerPrepareTurnResponse()..mergeFromBuffer(data, registry);
  factory ComputerPrepareTurnResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerPrepareTurnResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerPrepareTurnResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerPrepareTurnResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prepareId')
    ..aOB(2, _omitFieldNames ? '' : 'ok')
    ..aOS(3, _omitFieldNames ? '' : 'commitTicket')
    ..aI(4, _omitFieldNames ? '' : 'expiresInMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'errorCode')
    ..aOS(6, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerPrepareTurnResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerPrepareTurnResponse copyWith(
          void Function(ComputerPrepareTurnResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ComputerPrepareTurnResponse))
          as ComputerPrepareTurnResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerPrepareTurnResponse() / ComputerPrepareTurnResponse.new instead')
  static ComputerPrepareTurnResponse create() =>
      ComputerPrepareTurnResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ComputerPrepareTurnResponse._();
  @$core.override
  ComputerPrepareTurnResponse createEmptyInstance() =>
      ComputerPrepareTurnResponse._();
  @$core.pragma('dart2js:noInline')
  static ComputerPrepareTurnResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerPrepareTurnResponse>(
          ComputerPrepareTurnResponse.$_createMessage);
  static ComputerPrepareTurnResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prepareId => $_getSZ(0);
  @$pb.TagNumber(1)
  set prepareId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrepareId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrepareId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ok => $_getBF(1);
  @$pb.TagNumber(2)
  set ok($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOk() => $_has(1);
  @$pb.TagNumber(2)
  void clearOk() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get commitTicket => $_getSZ(2);
  @$pb.TagNumber(3)
  set commitTicket($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommitTicket() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommitTicket() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get expiresInMs => $_getIZ(3);
  @$pb.TagNumber(4)
  set expiresInMs($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpiresInMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpiresInMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get errorCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set errorCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasErrorCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearErrorCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get errorMessage => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorMessage($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorMessage() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorMessage() => $_clearField(6);
}

class ComputerStartTurnRequest extends $pb.GeneratedMessage {
  factory ComputerStartTurnRequest({
    $core.String? startId,
    $core.String? sessionId,
    $core.String? clientCmdId,
    $core.String? commitTicket,
    $1.SubmitTurnCommand? submitTurn,
    $core.bool? localLockAcquired,
    $core.bool? independentStopReady,
    $core.bool? visibleIndicatorReady,
  }) {
    final result = ComputerStartTurnRequest._();
    if (startId != null) result.startId = startId;
    if (sessionId != null) result.sessionId = sessionId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (commitTicket != null) result.commitTicket = commitTicket;
    if (submitTurn != null) result.submitTurn = submitTurn;
    if (localLockAcquired != null) result.localLockAcquired = localLockAcquired;
    if (independentStopReady != null)
      result.independentStopReady = independentStopReady;
    if (visibleIndicatorReady != null)
      result.visibleIndicatorReady = visibleIndicatorReady;
    return result;
  }

  ComputerStartTurnRequest._();

  factory ComputerStartTurnRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerStartTurnRequest()..mergeFromBuffer(data, registry);
  factory ComputerStartTurnRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerStartTurnRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerStartTurnRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerStartTurnRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'startId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(4, _omitFieldNames ? '' : 'commitTicket')
    ..aOM<$1.SubmitTurnCommand>(5, _omitFieldNames ? '' : 'submitTurn',
        subBuilder: $1.SubmitTurnCommand.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'localLockAcquired')
    ..aOB(7, _omitFieldNames ? '' : 'independentStopReady')
    ..aOB(8, _omitFieldNames ? '' : 'visibleIndicatorReady')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerStartTurnRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerStartTurnRequest copyWith(
          void Function(ComputerStartTurnRequest) updates) =>
      super.copyWith((message) => updates(message as ComputerStartTurnRequest))
          as ComputerStartTurnRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerStartTurnRequest() / ComputerStartTurnRequest.new instead')
  static ComputerStartTurnRequest create() => ComputerStartTurnRequest._();
  static $pb.GeneratedMessage $_createMessage() => ComputerStartTurnRequest._();
  @$core.override
  ComputerStartTurnRequest createEmptyInstance() =>
      ComputerStartTurnRequest._();
  @$core.pragma('dart2js:noInline')
  static ComputerStartTurnRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerStartTurnRequest>(
          ComputerStartTurnRequest.$_createMessage);
  static ComputerStartTurnRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get startId => $_getSZ(0);
  @$pb.TagNumber(1)
  set startId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartId() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientCmdId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientCmdId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientCmdId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientCmdId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get commitTicket => $_getSZ(3);
  @$pb.TagNumber(4)
  set commitTicket($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCommitTicket() => $_has(3);
  @$pb.TagNumber(4)
  void clearCommitTicket() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.SubmitTurnCommand get submitTurn => $_getN(4);
  @$pb.TagNumber(5)
  set submitTurn($1.SubmitTurnCommand value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSubmitTurn() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubmitTurn() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.SubmitTurnCommand ensureSubmitTurn() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.bool get localLockAcquired => $_getBF(5);
  @$pb.TagNumber(6)
  set localLockAcquired($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLocalLockAcquired() => $_has(5);
  @$pb.TagNumber(6)
  void clearLocalLockAcquired() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get independentStopReady => $_getBF(6);
  @$pb.TagNumber(7)
  set independentStopReady($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIndependentStopReady() => $_has(6);
  @$pb.TagNumber(7)
  void clearIndependentStopReady() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get visibleIndicatorReady => $_getBF(7);
  @$pb.TagNumber(8)
  set visibleIndicatorReady($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasVisibleIndicatorReady() => $_has(7);
  @$pb.TagNumber(8)
  void clearVisibleIndicatorReady() => $_clearField(8);
}

class ComputerStartTurnResponse extends $pb.GeneratedMessage {
  factory ComputerStartTurnResponse({
    $core.String? startId,
    $core.bool? ok,
    $core.String? leaseId,
    $core.String? turnId,
    $fixnum.Int64? controlEpoch,
    $fixnum.Int64? seq,
    $core.String? errorCode,
    $core.String? errorMessage,
  }) {
    final result = ComputerStartTurnResponse._();
    if (startId != null) result.startId = startId;
    if (ok != null) result.ok = ok;
    if (leaseId != null) result.leaseId = leaseId;
    if (turnId != null) result.turnId = turnId;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (seq != null) result.seq = seq;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  ComputerStartTurnResponse._();

  factory ComputerStartTurnResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerStartTurnResponse()..mergeFromBuffer(data, registry);
  factory ComputerStartTurnResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerStartTurnResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerStartTurnResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerStartTurnResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'startId')
    ..aOB(2, _omitFieldNames ? '' : 'ok')
    ..aOS(3, _omitFieldNames ? '' : 'leaseId')
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(7, _omitFieldNames ? '' : 'errorCode')
    ..aOS(8, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerStartTurnResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerStartTurnResponse copyWith(
          void Function(ComputerStartTurnResponse) updates) =>
      super.copyWith((message) => updates(message as ComputerStartTurnResponse))
          as ComputerStartTurnResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerStartTurnResponse() / ComputerStartTurnResponse.new instead')
  static ComputerStartTurnResponse create() => ComputerStartTurnResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ComputerStartTurnResponse._();
  @$core.override
  ComputerStartTurnResponse createEmptyInstance() =>
      ComputerStartTurnResponse._();
  @$core.pragma('dart2js:noInline')
  static ComputerStartTurnResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerStartTurnResponse>(
          ComputerStartTurnResponse.$_createMessage);
  static ComputerStartTurnResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get startId => $_getSZ(0);
  @$pb.TagNumber(1)
  set startId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartId() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ok => $_getBF(1);
  @$pb.TagNumber(2)
  set ok($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOk() => $_has(1);
  @$pb.TagNumber(2)
  void clearOk() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get leaseId => $_getSZ(2);
  @$pb.TagNumber(3)
  set leaseId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLeaseId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLeaseId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get controlEpoch => $_getI64(4);
  @$pb.TagNumber(5)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasControlEpoch() => $_has(4);
  @$pb.TagNumber(5)
  void clearControlEpoch() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get seq => $_getI64(5);
  @$pb.TagNumber(6)
  set seq($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSeq() => $_has(5);
  @$pb.TagNumber(6)
  void clearSeq() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get errorCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set errorCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasErrorCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearErrorCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get errorMessage => $_getSZ(7);
  @$pb.TagNumber(8)
  set errorMessage($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasErrorMessage() => $_has(7);
  @$pb.TagNumber(8)
  void clearErrorMessage() => $_clearField(8);
}

class ComputerLeaseStateUpdate extends $pb.GeneratedMessage {
  factory ComputerLeaseStateUpdate({
    $core.String? leaseId,
    $core.String? sessionId,
    $core.String? turnId,
    $fixnum.Int64? controlEpoch,
    ComputerControlState? state,
    $core.String? reason,
    $core.bool? targetAlive,
  }) {
    final result = ComputerLeaseStateUpdate._();
    if (leaseId != null) result.leaseId = leaseId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (state != null) result.state = state;
    if (reason != null) result.reason = reason;
    if (targetAlive != null) result.targetAlive = targetAlive;
    return result;
  }

  ComputerLeaseStateUpdate._();

  factory ComputerLeaseStateUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerLeaseStateUpdate()..mergeFromBuffer(data, registry);
  factory ComputerLeaseStateUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerLeaseStateUpdate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerLeaseStateUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerLeaseStateUpdate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'leaseId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<ComputerControlState>(5, _omitFieldNames ? '' : 'state',
        enumValues: ComputerControlState.values)
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..aOB(7, _omitFieldNames ? '' : 'targetAlive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerLeaseStateUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerLeaseStateUpdate copyWith(
          void Function(ComputerLeaseStateUpdate) updates) =>
      super.copyWith((message) => updates(message as ComputerLeaseStateUpdate))
          as ComputerLeaseStateUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerLeaseStateUpdate() / ComputerLeaseStateUpdate.new instead')
  static ComputerLeaseStateUpdate create() => ComputerLeaseStateUpdate._();
  static $pb.GeneratedMessage $_createMessage() => ComputerLeaseStateUpdate._();
  @$core.override
  ComputerLeaseStateUpdate createEmptyInstance() =>
      ComputerLeaseStateUpdate._();
  @$core.pragma('dart2js:noInline')
  static ComputerLeaseStateUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerLeaseStateUpdate>(
          ComputerLeaseStateUpdate.$_createMessage);
  static ComputerLeaseStateUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get leaseId => $_getSZ(0);
  @$pb.TagNumber(1)
  set leaseId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLeaseId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeaseId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get controlEpoch => $_getI64(3);
  @$pb.TagNumber(4)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasControlEpoch() => $_has(3);
  @$pb.TagNumber(4)
  void clearControlEpoch() => $_clearField(4);

  @$pb.TagNumber(5)
  ComputerControlState get state => $_getN(4);
  @$pb.TagNumber(5)
  set state(ComputerControlState value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasState() => $_has(4);
  @$pb.TagNumber(5)
  void clearState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get targetAlive => $_getBF(6);
  @$pb.TagNumber(7)
  set targetAlive($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetAlive() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetAlive() => $_clearField(7);
}

class ComputerCommandRequest extends $pb.GeneratedMessage {
  factory ComputerCommandRequest({
    $core.String? requestId,
    $core.String? leaseId,
    $core.String? sessionId,
    $core.String? turnId,
    $fixnum.Int64? controlEpoch,
    $core.String? operation,
    $core.String? payloadJson,
    $core.int? remainingMs,
    $core.bool? includeImage,
  }) {
    final result = ComputerCommandRequest._();
    if (requestId != null) result.requestId = requestId;
    if (leaseId != null) result.leaseId = leaseId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (operation != null) result.operation = operation;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (remainingMs != null) result.remainingMs = remainingMs;
    if (includeImage != null) result.includeImage = includeImage;
    return result;
  }

  ComputerCommandRequest._();

  factory ComputerCommandRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCommandRequest()..mergeFromBuffer(data, registry);
  factory ComputerCommandRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCommandRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerCommandRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerCommandRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'leaseId')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'operation')
    ..aOS(7, _omitFieldNames ? '' : 'payloadJson')
    ..aI(8, _omitFieldNames ? '' : 'remainingMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(9, _omitFieldNames ? '' : 'includeImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCommandRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCommandRequest copyWith(
          void Function(ComputerCommandRequest) updates) =>
      super.copyWith((message) => updates(message as ComputerCommandRequest))
          as ComputerCommandRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerCommandRequest() / ComputerCommandRequest.new instead')
  static ComputerCommandRequest create() => ComputerCommandRequest._();
  static $pb.GeneratedMessage $_createMessage() => ComputerCommandRequest._();
  @$core.override
  ComputerCommandRequest createEmptyInstance() => ComputerCommandRequest._();
  @$core.pragma('dart2js:noInline')
  static ComputerCommandRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerCommandRequest>(
          ComputerCommandRequest.$_createMessage);
  static ComputerCommandRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get leaseId => $_getSZ(1);
  @$pb.TagNumber(2)
  set leaseId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLeaseId() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeaseId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get controlEpoch => $_getI64(4);
  @$pb.TagNumber(5)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasControlEpoch() => $_has(4);
  @$pb.TagNumber(5)
  void clearControlEpoch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get operation => $_getSZ(5);
  @$pb.TagNumber(6)
  set operation($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOperation() => $_has(5);
  @$pb.TagNumber(6)
  void clearOperation() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get payloadJson => $_getSZ(6);
  @$pb.TagNumber(7)
  set payloadJson($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPayloadJson() => $_has(6);
  @$pb.TagNumber(7)
  void clearPayloadJson() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get remainingMs => $_getIZ(7);
  @$pb.TagNumber(8)
  set remainingMs($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRemainingMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearRemainingMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get includeImage => $_getBF(8);
  @$pb.TagNumber(9)
  set includeImage($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIncludeImage() => $_has(8);
  @$pb.TagNumber(9)
  void clearIncludeImage() => $_clearField(9);
}

class ComputerCancelCommand extends $pb.GeneratedMessage {
  factory ComputerCancelCommand({
    $core.String? requestId,
    $core.String? leaseId,
    $core.String? reason,
  }) {
    final result = ComputerCancelCommand._();
    if (requestId != null) result.requestId = requestId;
    if (leaseId != null) result.leaseId = leaseId;
    if (reason != null) result.reason = reason;
    return result;
  }

  ComputerCancelCommand._();

  factory ComputerCancelCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCancelCommand()..mergeFromBuffer(data, registry);
  factory ComputerCancelCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCancelCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerCancelCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerCancelCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'leaseId')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCancelCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCancelCommand copyWith(
          void Function(ComputerCancelCommand) updates) =>
      super.copyWith((message) => updates(message as ComputerCancelCommand))
          as ComputerCancelCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerCancelCommand() / ComputerCancelCommand.new instead')
  static ComputerCancelCommand create() => ComputerCancelCommand._();
  static $pb.GeneratedMessage $_createMessage() => ComputerCancelCommand._();
  @$core.override
  ComputerCancelCommand createEmptyInstance() => ComputerCancelCommand._();
  @$core.pragma('dart2js:noInline')
  static ComputerCancelCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerCancelCommand>(
          ComputerCancelCommand.$_createMessage);
  static ComputerCancelCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get leaseId => $_getSZ(1);
  @$pb.TagNumber(2)
  set leaseId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLeaseId() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeaseId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);
}

class ComputerRevokeLease extends $pb.GeneratedMessage {
  factory ComputerRevokeLease({
    $core.String? leaseId,
    $core.String? sessionId,
    $core.String? turnId,
    $core.String? reason,
  }) {
    final result = ComputerRevokeLease._();
    if (leaseId != null) result.leaseId = leaseId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (reason != null) result.reason = reason;
    return result;
  }

  ComputerRevokeLease._();

  factory ComputerRevokeLease.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerRevokeLease()..mergeFromBuffer(data, registry);
  factory ComputerRevokeLease.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerRevokeLease()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerRevokeLease',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerRevokeLease.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'leaseId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerRevokeLease clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerRevokeLease copyWith(void Function(ComputerRevokeLease) updates) =>
      super.copyWith((message) => updates(message as ComputerRevokeLease))
          as ComputerRevokeLease;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ComputerRevokeLease() / ComputerRevokeLease.new instead')
  static ComputerRevokeLease create() => ComputerRevokeLease._();
  static $pb.GeneratedMessage $_createMessage() => ComputerRevokeLease._();
  @$core.override
  ComputerRevokeLease createEmptyInstance() => ComputerRevokeLease._();
  @$core.pragma('dart2js:noInline')
  static ComputerRevokeLease getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerRevokeLease>(
          ComputerRevokeLease.$_createMessage);
  static ComputerRevokeLease? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get leaseId => $_getSZ(0);
  @$pb.TagNumber(1)
  set leaseId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLeaseId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeaseId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);
}

class ComputerCommandResponse extends $pb.GeneratedMessage {
  factory ComputerCommandResponse({
    $core.String? requestId,
    $core.String? leaseId,
    $fixnum.Int64? controlEpoch,
    $core.bool? ok,
    ComputerDeliveryOutcome? delivery,
    $core.String? errorCode,
    $core.String? errorMessage,
    $core.String? resultJson,
    $core.List<$core.int>? imagePng,
    $core.String? imageMimeType,
  }) {
    final result = ComputerCommandResponse._();
    if (requestId != null) result.requestId = requestId;
    if (leaseId != null) result.leaseId = leaseId;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (ok != null) result.ok = ok;
    if (delivery != null) result.delivery = delivery;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (resultJson != null) result.resultJson = resultJson;
    if (imagePng != null) result.imagePng = imagePng;
    if (imageMimeType != null) result.imageMimeType = imageMimeType;
    return result;
  }

  ComputerCommandResponse._();

  factory ComputerCommandResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCommandResponse()..mergeFromBuffer(data, registry);
  factory ComputerCommandResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerCommandResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerCommandResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerCommandResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'leaseId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'ok')
    ..aE<ComputerDeliveryOutcome>(5, _omitFieldNames ? '' : 'delivery',
        enumValues: ComputerDeliveryOutcome.values)
    ..aOS(6, _omitFieldNames ? '' : 'errorCode')
    ..aOS(7, _omitFieldNames ? '' : 'errorMessage')
    ..aOS(8, _omitFieldNames ? '' : 'resultJson')
    ..a<$core.List<$core.int>>(
        9, _omitFieldNames ? '' : 'imagePng', $pb.PbFieldType.OY)
    ..aOS(10, _omitFieldNames ? '' : 'imageMimeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCommandResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerCommandResponse copyWith(
          void Function(ComputerCommandResponse) updates) =>
      super.copyWith((message) => updates(message as ComputerCommandResponse))
          as ComputerCommandResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerCommandResponse() / ComputerCommandResponse.new instead')
  static ComputerCommandResponse create() => ComputerCommandResponse._();
  static $pb.GeneratedMessage $_createMessage() => ComputerCommandResponse._();
  @$core.override
  ComputerCommandResponse createEmptyInstance() => ComputerCommandResponse._();
  @$core.pragma('dart2js:noInline')
  static ComputerCommandResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerCommandResponse>(
          ComputerCommandResponse.$_createMessage);
  static ComputerCommandResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get leaseId => $_getSZ(1);
  @$pb.TagNumber(2)
  set leaseId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLeaseId() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeaseId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get controlEpoch => $_getI64(2);
  @$pb.TagNumber(3)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasControlEpoch() => $_has(2);
  @$pb.TagNumber(3)
  void clearControlEpoch() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get ok => $_getBF(3);
  @$pb.TagNumber(4)
  set ok($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOk() => $_has(3);
  @$pb.TagNumber(4)
  void clearOk() => $_clearField(4);

  @$pb.TagNumber(5)
  ComputerDeliveryOutcome get delivery => $_getN(4);
  @$pb.TagNumber(5)
  set delivery(ComputerDeliveryOutcome value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDelivery() => $_has(4);
  @$pb.TagNumber(5)
  void clearDelivery() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get errorCode => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorCode($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorCode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get errorMessage => $_getSZ(6);
  @$pb.TagNumber(7)
  set errorMessage($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasErrorMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearErrorMessage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get resultJson => $_getSZ(7);
  @$pb.TagNumber(8)
  set resultJson($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasResultJson() => $_has(7);
  @$pb.TagNumber(8)
  void clearResultJson() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.List<$core.int> get imagePng => $_getN(8);
  @$pb.TagNumber(9)
  set imagePng($core.List<$core.int> value) => $_setBytes(8, value);
  @$pb.TagNumber(9)
  $core.bool hasImagePng() => $_has(8);
  @$pb.TagNumber(9)
  void clearImagePng() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get imageMimeType => $_getSZ(9);
  @$pb.TagNumber(10)
  set imageMimeType($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasImageMimeType() => $_has(9);
  @$pb.TagNumber(10)
  void clearImageMimeType() => $_clearField(10);
}

enum ComputerClientFrame_Payload {
  hello,
  heartbeat,
  prepareTurn,
  startTurn,
  leaseState,
  commandResponse,
  notSet
}

class ComputerClientFrame extends $pb.GeneratedMessage {
  factory ComputerClientFrame({
    ComputerClientHello? hello,
    ComputerClientHeartbeat? heartbeat,
    ComputerPrepareTurnRequest? prepareTurn,
    ComputerStartTurnRequest? startTurn,
    ComputerLeaseStateUpdate? leaseState,
    ComputerCommandResponse? commandResponse,
  }) {
    final result = ComputerClientFrame._();
    if (hello != null) result.hello = hello;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (prepareTurn != null) result.prepareTurn = prepareTurn;
    if (startTurn != null) result.startTurn = startTurn;
    if (leaseState != null) result.leaseState = leaseState;
    if (commandResponse != null) result.commandResponse = commandResponse;
    return result;
  }

  ComputerClientFrame._();

  factory ComputerClientFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientFrame()..mergeFromBuffer(data, registry);
  factory ComputerClientFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerClientFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ComputerClientFrame_Payload>
      _ComputerClientFrame_PayloadByTag = {
    1: ComputerClientFrame_Payload.hello,
    2: ComputerClientFrame_Payload.heartbeat,
    3: ComputerClientFrame_Payload.prepareTurn,
    4: ComputerClientFrame_Payload.startTurn,
    5: ComputerClientFrame_Payload.leaseState,
    6: ComputerClientFrame_Payload.commandResponse,
    0: ComputerClientFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerClientFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerClientFrame.$_createMessage)
    ..oo(0, [1, 2, 3, 4, 5, 6])
    ..aOM<ComputerClientHello>(1, _omitFieldNames ? '' : 'hello',
        subBuilder: ComputerClientHello.$_createMessage)
    ..aOM<ComputerClientHeartbeat>(2, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: ComputerClientHeartbeat.$_createMessage)
    ..aOM<ComputerPrepareTurnRequest>(3, _omitFieldNames ? '' : 'prepareTurn',
        subBuilder: ComputerPrepareTurnRequest.$_createMessage)
    ..aOM<ComputerStartTurnRequest>(4, _omitFieldNames ? '' : 'startTurn',
        subBuilder: ComputerStartTurnRequest.$_createMessage)
    ..aOM<ComputerLeaseStateUpdate>(5, _omitFieldNames ? '' : 'leaseState',
        subBuilder: ComputerLeaseStateUpdate.$_createMessage)
    ..aOM<ComputerCommandResponse>(6, _omitFieldNames ? '' : 'commandResponse',
        subBuilder: ComputerCommandResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerClientFrame copyWith(void Function(ComputerClientFrame) updates) =>
      super.copyWith((message) => updates(message as ComputerClientFrame))
          as ComputerClientFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ComputerClientFrame() / ComputerClientFrame.new instead')
  static ComputerClientFrame create() => ComputerClientFrame._();
  static $pb.GeneratedMessage $_createMessage() => ComputerClientFrame._();
  @$core.override
  ComputerClientFrame createEmptyInstance() => ComputerClientFrame._();
  @$core.pragma('dart2js:noInline')
  static ComputerClientFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerClientFrame>(
          ComputerClientFrame.$_createMessage);
  static ComputerClientFrame? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  ComputerClientFrame_Payload whichPayload() =>
      _ComputerClientFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ComputerClientHello get hello => $_getN(0);
  @$pb.TagNumber(1)
  set hello(ComputerClientHello value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHello() => $_has(0);
  @$pb.TagNumber(1)
  void clearHello() => $_clearField(1);
  @$pb.TagNumber(1)
  ComputerClientHello ensureHello() => $_ensure(0);

  @$pb.TagNumber(2)
  ComputerClientHeartbeat get heartbeat => $_getN(1);
  @$pb.TagNumber(2)
  set heartbeat(ComputerClientHeartbeat value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeartbeat() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeartbeat() => $_clearField(2);
  @$pb.TagNumber(2)
  ComputerClientHeartbeat ensureHeartbeat() => $_ensure(1);

  @$pb.TagNumber(3)
  ComputerPrepareTurnRequest get prepareTurn => $_getN(2);
  @$pb.TagNumber(3)
  set prepareTurn(ComputerPrepareTurnRequest value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPrepareTurn() => $_has(2);
  @$pb.TagNumber(3)
  void clearPrepareTurn() => $_clearField(3);
  @$pb.TagNumber(3)
  ComputerPrepareTurnRequest ensurePrepareTurn() => $_ensure(2);

  @$pb.TagNumber(4)
  ComputerStartTurnRequest get startTurn => $_getN(3);
  @$pb.TagNumber(4)
  set startTurn(ComputerStartTurnRequest value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStartTurn() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartTurn() => $_clearField(4);
  @$pb.TagNumber(4)
  ComputerStartTurnRequest ensureStartTurn() => $_ensure(3);

  @$pb.TagNumber(5)
  ComputerLeaseStateUpdate get leaseState => $_getN(4);
  @$pb.TagNumber(5)
  set leaseState(ComputerLeaseStateUpdate value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLeaseState() => $_has(4);
  @$pb.TagNumber(5)
  void clearLeaseState() => $_clearField(5);
  @$pb.TagNumber(5)
  ComputerLeaseStateUpdate ensureLeaseState() => $_ensure(4);

  @$pb.TagNumber(6)
  ComputerCommandResponse get commandResponse => $_getN(5);
  @$pb.TagNumber(6)
  set commandResponse(ComputerCommandResponse value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCommandResponse() => $_has(5);
  @$pb.TagNumber(6)
  void clearCommandResponse() => $_clearField(6);
  @$pb.TagNumber(6)
  ComputerCommandResponse ensureCommandResponse() => $_ensure(5);
}

enum ComputerDaemonFrame_Payload {
  prepareTurnResponse,
  startTurnResponse,
  commandRequest,
  cancelCommand,
  revokeLease,
  notSet
}

class ComputerDaemonFrame extends $pb.GeneratedMessage {
  factory ComputerDaemonFrame({
    ComputerPrepareTurnResponse? prepareTurnResponse,
    ComputerStartTurnResponse? startTurnResponse,
    ComputerCommandRequest? commandRequest,
    ComputerCancelCommand? cancelCommand,
    ComputerRevokeLease? revokeLease,
  }) {
    final result = ComputerDaemonFrame._();
    if (prepareTurnResponse != null)
      result.prepareTurnResponse = prepareTurnResponse;
    if (startTurnResponse != null) result.startTurnResponse = startTurnResponse;
    if (commandRequest != null) result.commandRequest = commandRequest;
    if (cancelCommand != null) result.cancelCommand = cancelCommand;
    if (revokeLease != null) result.revokeLease = revokeLease;
    return result;
  }

  ComputerDaemonFrame._();

  factory ComputerDaemonFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerDaemonFrame()..mergeFromBuffer(data, registry);
  factory ComputerDaemonFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerDaemonFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ComputerDaemonFrame_Payload>
      _ComputerDaemonFrame_PayloadByTag = {
    1: ComputerDaemonFrame_Payload.prepareTurnResponse,
    2: ComputerDaemonFrame_Payload.startTurnResponse,
    3: ComputerDaemonFrame_Payload.commandRequest,
    4: ComputerDaemonFrame_Payload.cancelCommand,
    5: ComputerDaemonFrame_Payload.revokeLease,
    0: ComputerDaemonFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerDaemonFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerDaemonFrame.$_createMessage)
    ..oo(0, [1, 2, 3, 4, 5])
    ..aOM<ComputerPrepareTurnResponse>(
        1, _omitFieldNames ? '' : 'prepareTurnResponse',
        subBuilder: ComputerPrepareTurnResponse.$_createMessage)
    ..aOM<ComputerStartTurnResponse>(
        2, _omitFieldNames ? '' : 'startTurnResponse',
        subBuilder: ComputerStartTurnResponse.$_createMessage)
    ..aOM<ComputerCommandRequest>(3, _omitFieldNames ? '' : 'commandRequest',
        subBuilder: ComputerCommandRequest.$_createMessage)
    ..aOM<ComputerCancelCommand>(4, _omitFieldNames ? '' : 'cancelCommand',
        subBuilder: ComputerCancelCommand.$_createMessage)
    ..aOM<ComputerRevokeLease>(5, _omitFieldNames ? '' : 'revokeLease',
        subBuilder: ComputerRevokeLease.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerDaemonFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerDaemonFrame copyWith(void Function(ComputerDaemonFrame) updates) =>
      super.copyWith((message) => updates(message as ComputerDaemonFrame))
          as ComputerDaemonFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ComputerDaemonFrame() / ComputerDaemonFrame.new instead')
  static ComputerDaemonFrame create() => ComputerDaemonFrame._();
  static $pb.GeneratedMessage $_createMessage() => ComputerDaemonFrame._();
  @$core.override
  ComputerDaemonFrame createEmptyInstance() => ComputerDaemonFrame._();
  @$core.pragma('dart2js:noInline')
  static ComputerDaemonFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerDaemonFrame>(
          ComputerDaemonFrame.$_createMessage);
  static ComputerDaemonFrame? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  ComputerDaemonFrame_Payload whichPayload() =>
      _ComputerDaemonFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ComputerPrepareTurnResponse get prepareTurnResponse => $_getN(0);
  @$pb.TagNumber(1)
  set prepareTurnResponse(ComputerPrepareTurnResponse value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPrepareTurnResponse() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrepareTurnResponse() => $_clearField(1);
  @$pb.TagNumber(1)
  ComputerPrepareTurnResponse ensurePrepareTurnResponse() => $_ensure(0);

  @$pb.TagNumber(2)
  ComputerStartTurnResponse get startTurnResponse => $_getN(1);
  @$pb.TagNumber(2)
  set startTurnResponse(ComputerStartTurnResponse value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStartTurnResponse() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartTurnResponse() => $_clearField(2);
  @$pb.TagNumber(2)
  ComputerStartTurnResponse ensureStartTurnResponse() => $_ensure(1);

  @$pb.TagNumber(3)
  ComputerCommandRequest get commandRequest => $_getN(2);
  @$pb.TagNumber(3)
  set commandRequest(ComputerCommandRequest value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCommandRequest() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommandRequest() => $_clearField(3);
  @$pb.TagNumber(3)
  ComputerCommandRequest ensureCommandRequest() => $_ensure(2);

  @$pb.TagNumber(4)
  ComputerCancelCommand get cancelCommand => $_getN(3);
  @$pb.TagNumber(4)
  set cancelCommand(ComputerCancelCommand value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCancelCommand() => $_has(3);
  @$pb.TagNumber(4)
  void clearCancelCommand() => $_clearField(4);
  @$pb.TagNumber(4)
  ComputerCancelCommand ensureCancelCommand() => $_ensure(3);

  @$pb.TagNumber(5)
  ComputerRevokeLease get revokeLease => $_getN(4);
  @$pb.TagNumber(5)
  set revokeLease(ComputerRevokeLease value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRevokeLease() => $_has(4);
  @$pb.TagNumber(5)
  void clearRevokeLease() => $_clearField(5);
  @$pb.TagNumber(5)
  ComputerRevokeLease ensureRevokeLease() => $_ensure(4);
}

class GetComputerControlStatusRequest extends $pb.GeneratedMessage {
  factory GetComputerControlStatusRequest({
    $core.String? sessionId,
  }) {
    final result = GetComputerControlStatusRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  GetComputerControlStatusRequest._();

  factory GetComputerControlStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComputerControlStatusRequest()..mergeFromBuffer(data, registry);
  factory GetComputerControlStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComputerControlStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetComputerControlStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetComputerControlStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComputerControlStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComputerControlStatusRequest copyWith(
          void Function(GetComputerControlStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetComputerControlStatusRequest))
          as GetComputerControlStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetComputerControlStatusRequest() / GetComputerControlStatusRequest.new instead')
  static GetComputerControlStatusRequest create() =>
      GetComputerControlStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetComputerControlStatusRequest._();
  @$core.override
  GetComputerControlStatusRequest createEmptyInstance() =>
      GetComputerControlStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetComputerControlStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetComputerControlStatusRequest>(
          GetComputerControlStatusRequest.$_createMessage);
  static GetComputerControlStatusRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class GetComputerControlStatusResponse extends $pb.GeneratedMessage {
  factory GetComputerControlStatusResponse({
    $core.bool? computerUseEnabled,
    $core.bool? imagesEnabled,
    $core.bool? localClientAttached,
    ComputerCapabilities? capabilities,
    $core.String? activeLeaseId,
    $core.String? activeSessionId,
    $core.String? activeTurnId,
    ComputerControlState? state,
    $fixnum.Int64? controlEpoch,
    $core.String? targetAlias,
    $core.Iterable<$core.String>? allowedApps,
  }) {
    final result = GetComputerControlStatusResponse._();
    if (computerUseEnabled != null)
      result.computerUseEnabled = computerUseEnabled;
    if (imagesEnabled != null) result.imagesEnabled = imagesEnabled;
    if (localClientAttached != null)
      result.localClientAttached = localClientAttached;
    if (capabilities != null) result.capabilities = capabilities;
    if (activeLeaseId != null) result.activeLeaseId = activeLeaseId;
    if (activeSessionId != null) result.activeSessionId = activeSessionId;
    if (activeTurnId != null) result.activeTurnId = activeTurnId;
    if (state != null) result.state = state;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (targetAlias != null) result.targetAlias = targetAlias;
    if (allowedApps != null) result.allowedApps.addAll(allowedApps);
    return result;
  }

  GetComputerControlStatusResponse._();

  factory GetComputerControlStatusResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComputerControlStatusResponse()..mergeFromBuffer(data, registry);
  factory GetComputerControlStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComputerControlStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetComputerControlStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetComputerControlStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'computerUseEnabled')
    ..aOB(2, _omitFieldNames ? '' : 'imagesEnabled')
    ..aOB(3, _omitFieldNames ? '' : 'localClientAttached')
    ..aOM<ComputerCapabilities>(4, _omitFieldNames ? '' : 'capabilities',
        subBuilder: ComputerCapabilities.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'activeLeaseId')
    ..aOS(6, _omitFieldNames ? '' : 'activeSessionId')
    ..aOS(7, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<ComputerControlState>(8, _omitFieldNames ? '' : 'state',
        enumValues: ComputerControlState.values)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'targetAlias')
    ..pPS(11, _omitFieldNames ? '' : 'allowedApps')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComputerControlStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComputerControlStatusResponse copyWith(
          void Function(GetComputerControlStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetComputerControlStatusResponse))
          as GetComputerControlStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetComputerControlStatusResponse() / GetComputerControlStatusResponse.new instead')
  static GetComputerControlStatusResponse create() =>
      GetComputerControlStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetComputerControlStatusResponse._();
  @$core.override
  GetComputerControlStatusResponse createEmptyInstance() =>
      GetComputerControlStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetComputerControlStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetComputerControlStatusResponse>(
          GetComputerControlStatusResponse.$_createMessage);
  static GetComputerControlStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get computerUseEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set computerUseEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasComputerUseEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearComputerUseEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get imagesEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set imagesEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasImagesEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearImagesEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get localClientAttached => $_getBF(2);
  @$pb.TagNumber(3)
  set localClientAttached($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocalClientAttached() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocalClientAttached() => $_clearField(3);

  @$pb.TagNumber(4)
  ComputerCapabilities get capabilities => $_getN(3);
  @$pb.TagNumber(4)
  set capabilities(ComputerCapabilities value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCapabilities() => $_has(3);
  @$pb.TagNumber(4)
  void clearCapabilities() => $_clearField(4);
  @$pb.TagNumber(4)
  ComputerCapabilities ensureCapabilities() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get activeLeaseId => $_getSZ(4);
  @$pb.TagNumber(5)
  set activeLeaseId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActiveLeaseId() => $_has(4);
  @$pb.TagNumber(5)
  void clearActiveLeaseId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get activeSessionId => $_getSZ(5);
  @$pb.TagNumber(6)
  set activeSessionId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveSessionId() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveSessionId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get activeTurnId => $_getSZ(6);
  @$pb.TagNumber(7)
  set activeTurnId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasActiveTurnId() => $_has(6);
  @$pb.TagNumber(7)
  void clearActiveTurnId() => $_clearField(7);

  @$pb.TagNumber(8)
  ComputerControlState get state => $_getN(7);
  @$pb.TagNumber(8)
  set state(ComputerControlState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasState() => $_has(7);
  @$pb.TagNumber(8)
  void clearState() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get controlEpoch => $_getI64(8);
  @$pb.TagNumber(9)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasControlEpoch() => $_has(8);
  @$pb.TagNumber(9)
  void clearControlEpoch() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get targetAlias => $_getSZ(9);
  @$pb.TagNumber(10)
  set targetAlias($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTargetAlias() => $_has(9);
  @$pb.TagNumber(10)
  void clearTargetAlias() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get allowedApps => $_getList(10);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
