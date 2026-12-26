// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/browser.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'browser.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'browser.pbenum.dart';

class BrowserClientHello extends $pb.GeneratedMessage {
  factory BrowserClientHello({
    $core.String? clientId,
    $core.String? clientKind,
    $core.String? activeSessionId,
    $core.Iterable<$core.String>? capabilities,
    $core.int? maxSurfaces,
    $fixnum.Int64? connectionGeneration,
    $core.Iterable<BrowserTabBinding>? initialTabs,
  }) {
    final result = BrowserClientHello._();
    if (clientId != null) result.clientId = clientId;
    if (clientKind != null) result.clientKind = clientKind;
    if (activeSessionId != null) result.activeSessionId = activeSessionId;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (maxSurfaces != null) result.maxSurfaces = maxSurfaces;
    if (connectionGeneration != null)
      result.connectionGeneration = connectionGeneration;
    if (initialTabs != null) result.initialTabs.addAll(initialTabs);
    return result;
  }

  BrowserClientHello._();

  factory BrowserClientHello.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientHello()..mergeFromBuffer(data, registry);
  factory BrowserClientHello.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientHello()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserClientHello',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserClientHello.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'clientKind')
    ..aOS(3, _omitFieldNames ? '' : 'activeSessionId')
    ..pPS(4, _omitFieldNames ? '' : 'capabilities')
    ..aI(5, _omitFieldNames ? '' : 'maxSurfaces',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'connectionGeneration', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<BrowserTabBinding>(7, _omitFieldNames ? '' : 'initialTabs',
        subBuilder: BrowserTabBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientHello clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientHello copyWith(void Function(BrowserClientHello) updates) =>
      super.copyWith((message) => updates(message as BrowserClientHello))
          as BrowserClientHello;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserClientHello() / BrowserClientHello.new instead')
  static BrowserClientHello create() => BrowserClientHello._();
  static $pb.GeneratedMessage $_createMessage() => BrowserClientHello._();
  @$core.override
  BrowserClientHello createEmptyInstance() => BrowserClientHello._();
  @$core.pragma('dart2js:noInline')
  static BrowserClientHello getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserClientHello>(
          BrowserClientHello.$_createMessage);
  static BrowserClientHello? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientKind => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientKind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get activeSessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set activeSessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActiveSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActiveSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get capabilities => $_getList(3);

  @$pb.TagNumber(5)
  $core.int get maxSurfaces => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxSurfaces($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxSurfaces() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxSurfaces() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get connectionGeneration => $_getI64(5);
  @$pb.TagNumber(6)
  set connectionGeneration($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasConnectionGeneration() => $_has(5);
  @$pb.TagNumber(6)
  void clearConnectionGeneration() => $_clearField(6);

  /// Snapshot of active tabs belonging to this daemon carried on hot channel cutover for lossless handoff.
  @$pb.TagNumber(7)
  $pb.PbList<BrowserTabBinding> get initialTabs => $_getList(6);
}

class BrowserClientHeartbeat extends $pb.GeneratedMessage {
  factory BrowserClientHeartbeat({
    $core.String? activeSessionId,
    $core.Iterable<BrowserTabBinding>? tabs,
    $fixnum.Int64? connectionGeneration,
  }) {
    final result = BrowserClientHeartbeat._();
    if (activeSessionId != null) result.activeSessionId = activeSessionId;
    if (tabs != null) result.tabs.addAll(tabs);
    if (connectionGeneration != null)
      result.connectionGeneration = connectionGeneration;
    return result;
  }

  BrowserClientHeartbeat._();

  factory BrowserClientHeartbeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientHeartbeat()..mergeFromBuffer(data, registry);
  factory BrowserClientHeartbeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientHeartbeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserClientHeartbeat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserClientHeartbeat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'activeSessionId')
    ..pPM<BrowserTabBinding>(2, _omitFieldNames ? '' : 'tabs',
        subBuilder: BrowserTabBinding.$_createMessage)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'connectionGeneration', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientHeartbeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientHeartbeat copyWith(
          void Function(BrowserClientHeartbeat) updates) =>
      super.copyWith((message) => updates(message as BrowserClientHeartbeat))
          as BrowserClientHeartbeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserClientHeartbeat() / BrowserClientHeartbeat.new instead')
  static BrowserClientHeartbeat create() => BrowserClientHeartbeat._();
  static $pb.GeneratedMessage $_createMessage() => BrowserClientHeartbeat._();
  @$core.override
  BrowserClientHeartbeat createEmptyInstance() => BrowserClientHeartbeat._();
  @$core.pragma('dart2js:noInline')
  static BrowserClientHeartbeat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserClientHeartbeat>(
          BrowserClientHeartbeat.$_createMessage);
  static BrowserClientHeartbeat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get activeSessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set activeSessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActiveSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearActiveSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<BrowserTabBinding> get tabs => $_getList(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get connectionGeneration => $_getI64(2);
  @$pb.TagNumber(3)
  set connectionGeneration($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasConnectionGeneration() => $_has(2);
  @$pb.TagNumber(3)
  void clearConnectionGeneration() => $_clearField(3);
}

class BrowserTabBinding extends $pb.GeneratedMessage {
  factory BrowserTabBinding({
    $core.String? tabId,
    $core.String? ownerSessionId,
    $core.bool? handedOffFromUser,
    BrowserControlState? controlState,
    $fixnum.Int64? controlEpoch,
    $core.String? displayHost,
    $core.String? title,
    $core.String? pauseReason,
  }) {
    final result = BrowserTabBinding._();
    if (tabId != null) result.tabId = tabId;
    if (ownerSessionId != null) result.ownerSessionId = ownerSessionId;
    if (handedOffFromUser != null) result.handedOffFromUser = handedOffFromUser;
    if (controlState != null) result.controlState = controlState;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (displayHost != null) result.displayHost = displayHost;
    if (title != null) result.title = title;
    if (pauseReason != null) result.pauseReason = pauseReason;
    return result;
  }

  BrowserTabBinding._();

  factory BrowserTabBinding.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserTabBinding()..mergeFromBuffer(data, registry);
  factory BrowserTabBinding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserTabBinding()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserTabBinding',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserTabBinding.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tabId')
    ..aOS(2, _omitFieldNames ? '' : 'ownerSessionId')
    ..aOB(3, _omitFieldNames ? '' : 'handedOffFromUser')
    ..aE<BrowserControlState>(4, _omitFieldNames ? '' : 'controlState',
        enumValues: BrowserControlState.values)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'displayHost')
    ..aOS(7, _omitFieldNames ? '' : 'title')
    ..aOS(8, _omitFieldNames ? '' : 'pauseReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserTabBinding clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserTabBinding copyWith(void Function(BrowserTabBinding) updates) =>
      super.copyWith((message) => updates(message as BrowserTabBinding))
          as BrowserTabBinding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserTabBinding() / BrowserTabBinding.new instead')
  static BrowserTabBinding create() => BrowserTabBinding._();
  static $pb.GeneratedMessage $_createMessage() => BrowserTabBinding._();
  @$core.override
  BrowserTabBinding createEmptyInstance() => BrowserTabBinding._();
  @$core.pragma('dart2js:noInline')
  static BrowserTabBinding getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BrowserTabBinding>(
          BrowserTabBinding.$_createMessage);
  static BrowserTabBinding? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tabId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tabId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTabId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTabId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ownerSessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set ownerSessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOwnerSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOwnerSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get handedOffFromUser => $_getBF(2);
  @$pb.TagNumber(3)
  set handedOffFromUser($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHandedOffFromUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearHandedOffFromUser() => $_clearField(3);

  @$pb.TagNumber(4)
  BrowserControlState get controlState => $_getN(3);
  @$pb.TagNumber(4)
  set controlState(BrowserControlState value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasControlState() => $_has(3);
  @$pb.TagNumber(4)
  void clearControlState() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get controlEpoch => $_getI64(4);
  @$pb.TagNumber(5)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasControlEpoch() => $_has(4);
  @$pb.TagNumber(5)
  void clearControlEpoch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get displayHost => $_getSZ(5);
  @$pb.TagNumber(6)
  set displayHost($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDisplayHost() => $_has(5);
  @$pb.TagNumber(6)
  void clearDisplayHost() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get title => $_getSZ(6);
  @$pb.TagNumber(7)
  set title($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTitle() => $_has(6);
  @$pb.TagNumber(7)
  void clearTitle() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get pauseReason => $_getSZ(7);
  @$pb.TagNumber(8)
  set pauseReason($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPauseReason() => $_has(7);
  @$pb.TagNumber(8)
  void clearPauseReason() => $_clearField(8);
}

class BrowserCommandRequest extends $pb.GeneratedMessage {
  factory BrowserCommandRequest({
    $core.String? requestId,
    $core.String? sessionId,
    $core.String? tabId,
    $core.String? action,
    $core.String? payloadJson,
    $core.int? timeoutMs,
    $fixnum.Int64? expectedControlEpoch,
  }) {
    final result = BrowserCommandRequest._();
    if (requestId != null) result.requestId = requestId;
    if (sessionId != null) result.sessionId = sessionId;
    if (tabId != null) result.tabId = tabId;
    if (action != null) result.action = action;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (timeoutMs != null) result.timeoutMs = timeoutMs;
    if (expectedControlEpoch != null)
      result.expectedControlEpoch = expectedControlEpoch;
    return result;
  }

  BrowserCommandRequest._();

  factory BrowserCommandRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCommandRequest()..mergeFromBuffer(data, registry);
  factory BrowserCommandRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCommandRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserCommandRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserCommandRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'tabId')
    ..aOS(4, _omitFieldNames ? '' : 'action')
    ..aOS(5, _omitFieldNames ? '' : 'payloadJson')
    ..aI(6, _omitFieldNames ? '' : 'timeoutMs', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'expectedControlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCommandRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCommandRequest copyWith(
          void Function(BrowserCommandRequest) updates) =>
      super.copyWith((message) => updates(message as BrowserCommandRequest))
          as BrowserCommandRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserCommandRequest() / BrowserCommandRequest.new instead')
  static BrowserCommandRequest create() => BrowserCommandRequest._();
  static $pb.GeneratedMessage $_createMessage() => BrowserCommandRequest._();
  @$core.override
  BrowserCommandRequest createEmptyInstance() => BrowserCommandRequest._();
  @$core.pragma('dart2js:noInline')
  static BrowserCommandRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserCommandRequest>(
          BrowserCommandRequest.$_createMessage);
  static BrowserCommandRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get tabId => $_getSZ(2);
  @$pb.TagNumber(3)
  set tabId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTabId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTabId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get action => $_getSZ(3);
  @$pb.TagNumber(4)
  set action($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearAction() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get payloadJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set payloadJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPayloadJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearPayloadJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get timeoutMs => $_getIZ(5);
  @$pb.TagNumber(6)
  set timeoutMs($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeoutMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeoutMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expectedControlEpoch => $_getI64(6);
  @$pb.TagNumber(7)
  set expectedControlEpoch($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpectedControlEpoch() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpectedControlEpoch() => $_clearField(7);
}

class CancelBrowserCommand extends $pb.GeneratedMessage {
  factory CancelBrowserCommand({
    $core.String? requestId,
    $core.String? reason,
  }) {
    final result = CancelBrowserCommand._();
    if (requestId != null) result.requestId = requestId;
    if (reason != null) result.reason = reason;
    return result;
  }

  CancelBrowserCommand._();

  factory CancelBrowserCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelBrowserCommand()..mergeFromBuffer(data, registry);
  factory CancelBrowserCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelBrowserCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelBrowserCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CancelBrowserCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelBrowserCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelBrowserCommand copyWith(void Function(CancelBrowserCommand) updates) =>
      super.copyWith((message) => updates(message as CancelBrowserCommand))
          as CancelBrowserCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CancelBrowserCommand() / CancelBrowserCommand.new instead')
  static CancelBrowserCommand create() => CancelBrowserCommand._();
  static $pb.GeneratedMessage $_createMessage() => CancelBrowserCommand._();
  @$core.override
  CancelBrowserCommand createEmptyInstance() => CancelBrowserCommand._();
  @$core.pragma('dart2js:noInline')
  static CancelBrowserCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelBrowserCommand>(
          CancelBrowserCommand.$_createMessage);
  static CancelBrowserCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class BrowserCommandResponse extends $pb.GeneratedMessage {
  factory BrowserCommandResponse({
    $core.String? requestId,
    $core.bool? ok,
    $core.String? errorCode,
    $core.String? errorMessage,
    $core.String? resultJson,
    $core.List<$core.int>? imagePng,
  }) {
    final result = BrowserCommandResponse._();
    if (requestId != null) result.requestId = requestId;
    if (ok != null) result.ok = ok;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (resultJson != null) result.resultJson = resultJson;
    if (imagePng != null) result.imagePng = imagePng;
    return result;
  }

  BrowserCommandResponse._();

  factory BrowserCommandResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCommandResponse()..mergeFromBuffer(data, registry);
  factory BrowserCommandResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCommandResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserCommandResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserCommandResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOB(2, _omitFieldNames ? '' : 'ok')
    ..aOS(3, _omitFieldNames ? '' : 'errorCode')
    ..aOS(4, _omitFieldNames ? '' : 'errorMessage')
    ..aOS(5, _omitFieldNames ? '' : 'resultJson')
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'imagePng', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCommandResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCommandResponse copyWith(
          void Function(BrowserCommandResponse) updates) =>
      super.copyWith((message) => updates(message as BrowserCommandResponse))
          as BrowserCommandResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserCommandResponse() / BrowserCommandResponse.new instead')
  static BrowserCommandResponse create() => BrowserCommandResponse._();
  static $pb.GeneratedMessage $_createMessage() => BrowserCommandResponse._();
  @$core.override
  BrowserCommandResponse createEmptyInstance() => BrowserCommandResponse._();
  @$core.pragma('dart2js:noInline')
  static BrowserCommandResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserCommandResponse>(
          BrowserCommandResponse.$_createMessage);
  static BrowserCommandResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ok => $_getBF(1);
  @$pb.TagNumber(2)
  set ok($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOk() => $_has(1);
  @$pb.TagNumber(2)
  void clearOk() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get errorCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set errorCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasErrorCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearErrorCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get errorMessage => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorMessage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get resultJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set resultJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResultJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearResultJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get imagePng => $_getN(5);
  @$pb.TagNumber(6)
  set imagePng($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasImagePng() => $_has(5);
  @$pb.TagNumber(6)
  void clearImagePng() => $_clearField(6);
}

enum BrowserClientFrame_Payload {
  hello,
  heartbeat,
  commandResponse,
  tabStateChanged,
  notSet
}

class BrowserClientFrame extends $pb.GeneratedMessage {
  factory BrowserClientFrame({
    BrowserClientHello? hello,
    BrowserClientHeartbeat? heartbeat,
    BrowserCommandResponse? commandResponse,
    BrowserTabBinding? tabStateChanged,
  }) {
    final result = BrowserClientFrame._();
    if (hello != null) result.hello = hello;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (commandResponse != null) result.commandResponse = commandResponse;
    if (tabStateChanged != null) result.tabStateChanged = tabStateChanged;
    return result;
  }

  BrowserClientFrame._();

  factory BrowserClientFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientFrame()..mergeFromBuffer(data, registry);
  factory BrowserClientFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserClientFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BrowserClientFrame_Payload>
      _BrowserClientFrame_PayloadByTag = {
    1: BrowserClientFrame_Payload.hello,
    2: BrowserClientFrame_Payload.heartbeat,
    3: BrowserClientFrame_Payload.commandResponse,
    4: BrowserClientFrame_Payload.tabStateChanged,
    0: BrowserClientFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserClientFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserClientFrame.$_createMessage)
    ..oo(0, [1, 2, 3, 4])
    ..aOM<BrowserClientHello>(1, _omitFieldNames ? '' : 'hello',
        subBuilder: BrowserClientHello.$_createMessage)
    ..aOM<BrowserClientHeartbeat>(2, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: BrowserClientHeartbeat.$_createMessage)
    ..aOM<BrowserCommandResponse>(3, _omitFieldNames ? '' : 'commandResponse',
        subBuilder: BrowserCommandResponse.$_createMessage)
    ..aOM<BrowserTabBinding>(4, _omitFieldNames ? '' : 'tabStateChanged',
        subBuilder: BrowserTabBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserClientFrame copyWith(void Function(BrowserClientFrame) updates) =>
      super.copyWith((message) => updates(message as BrowserClientFrame))
          as BrowserClientFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserClientFrame() / BrowserClientFrame.new instead')
  static BrowserClientFrame create() => BrowserClientFrame._();
  static $pb.GeneratedMessage $_createMessage() => BrowserClientFrame._();
  @$core.override
  BrowserClientFrame createEmptyInstance() => BrowserClientFrame._();
  @$core.pragma('dart2js:noInline')
  static BrowserClientFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserClientFrame>(
          BrowserClientFrame.$_createMessage);
  static BrowserClientFrame? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  BrowserClientFrame_Payload whichPayload() =>
      _BrowserClientFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  BrowserClientHello get hello => $_getN(0);
  @$pb.TagNumber(1)
  set hello(BrowserClientHello value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHello() => $_has(0);
  @$pb.TagNumber(1)
  void clearHello() => $_clearField(1);
  @$pb.TagNumber(1)
  BrowserClientHello ensureHello() => $_ensure(0);

  @$pb.TagNumber(2)
  BrowserClientHeartbeat get heartbeat => $_getN(1);
  @$pb.TagNumber(2)
  set heartbeat(BrowserClientHeartbeat value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeartbeat() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeartbeat() => $_clearField(2);
  @$pb.TagNumber(2)
  BrowserClientHeartbeat ensureHeartbeat() => $_ensure(1);

  @$pb.TagNumber(3)
  BrowserCommandResponse get commandResponse => $_getN(2);
  @$pb.TagNumber(3)
  set commandResponse(BrowserCommandResponse value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCommandResponse() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommandResponse() => $_clearField(3);
  @$pb.TagNumber(3)
  BrowserCommandResponse ensureCommandResponse() => $_ensure(2);

  @$pb.TagNumber(4)
  BrowserTabBinding get tabStateChanged => $_getN(3);
  @$pb.TagNumber(4)
  set tabStateChanged(BrowserTabBinding value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTabStateChanged() => $_has(3);
  @$pb.TagNumber(4)
  void clearTabStateChanged() => $_clearField(4);
  @$pb.TagNumber(4)
  BrowserTabBinding ensureTabStateChanged() => $_ensure(3);
}

enum BrowserDaemonFrame_Payload {
  commandRequest,
  controlDirective,
  cancelCommand,
  notSet
}

class BrowserDaemonFrame extends $pb.GeneratedMessage {
  factory BrowserDaemonFrame({
    BrowserCommandRequest? commandRequest,
    UpdateBrowserTabControlRequest? controlDirective,
    CancelBrowserCommand? cancelCommand,
  }) {
    final result = BrowserDaemonFrame._();
    if (commandRequest != null) result.commandRequest = commandRequest;
    if (controlDirective != null) result.controlDirective = controlDirective;
    if (cancelCommand != null) result.cancelCommand = cancelCommand;
    return result;
  }

  BrowserDaemonFrame._();

  factory BrowserDaemonFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserDaemonFrame()..mergeFromBuffer(data, registry);
  factory BrowserDaemonFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserDaemonFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BrowserDaemonFrame_Payload>
      _BrowserDaemonFrame_PayloadByTag = {
    1: BrowserDaemonFrame_Payload.commandRequest,
    2: BrowserDaemonFrame_Payload.controlDirective,
    3: BrowserDaemonFrame_Payload.cancelCommand,
    0: BrowserDaemonFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserDaemonFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserDaemonFrame.$_createMessage)
    ..oo(0, [1, 2, 3])
    ..aOM<BrowserCommandRequest>(1, _omitFieldNames ? '' : 'commandRequest',
        subBuilder: BrowserCommandRequest.$_createMessage)
    ..aOM<UpdateBrowserTabControlRequest>(
        2, _omitFieldNames ? '' : 'controlDirective',
        subBuilder: UpdateBrowserTabControlRequest.$_createMessage)
    ..aOM<CancelBrowserCommand>(3, _omitFieldNames ? '' : 'cancelCommand',
        subBuilder: CancelBrowserCommand.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserDaemonFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserDaemonFrame copyWith(void Function(BrowserDaemonFrame) updates) =>
      super.copyWith((message) => updates(message as BrowserDaemonFrame))
          as BrowserDaemonFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserDaemonFrame() / BrowserDaemonFrame.new instead')
  static BrowserDaemonFrame create() => BrowserDaemonFrame._();
  static $pb.GeneratedMessage $_createMessage() => BrowserDaemonFrame._();
  @$core.override
  BrowserDaemonFrame createEmptyInstance() => BrowserDaemonFrame._();
  @$core.pragma('dart2js:noInline')
  static BrowserDaemonFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserDaemonFrame>(
          BrowserDaemonFrame.$_createMessage);
  static BrowserDaemonFrame? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  BrowserDaemonFrame_Payload whichPayload() =>
      _BrowserDaemonFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  BrowserCommandRequest get commandRequest => $_getN(0);
  @$pb.TagNumber(1)
  set commandRequest(BrowserCommandRequest value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCommandRequest() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommandRequest() => $_clearField(1);
  @$pb.TagNumber(1)
  BrowserCommandRequest ensureCommandRequest() => $_ensure(0);

  @$pb.TagNumber(2)
  UpdateBrowserTabControlRequest get controlDirective => $_getN(1);
  @$pb.TagNumber(2)
  set controlDirective(UpdateBrowserTabControlRequest value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasControlDirective() => $_has(1);
  @$pb.TagNumber(2)
  void clearControlDirective() => $_clearField(2);
  @$pb.TagNumber(2)
  UpdateBrowserTabControlRequest ensureControlDirective() => $_ensure(1);

  @$pb.TagNumber(3)
  CancelBrowserCommand get cancelCommand => $_getN(2);
  @$pb.TagNumber(3)
  set cancelCommand(CancelBrowserCommand value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCancelCommand() => $_has(2);
  @$pb.TagNumber(3)
  void clearCancelCommand() => $_clearField(3);
  @$pb.TagNumber(3)
  CancelBrowserCommand ensureCancelCommand() => $_ensure(2);
}

class GetBrowserControlStatusRequest extends $pb.GeneratedMessage {
  factory GetBrowserControlStatusRequest({
    $core.String? sessionId,
  }) {
    final result = GetBrowserControlStatusRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  GetBrowserControlStatusRequest._();

  factory GetBrowserControlStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBrowserControlStatusRequest()..mergeFromBuffer(data, registry);
  factory GetBrowserControlStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBrowserControlStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBrowserControlStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetBrowserControlStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBrowserControlStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBrowserControlStatusRequest copyWith(
          void Function(GetBrowserControlStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetBrowserControlStatusRequest))
          as GetBrowserControlStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetBrowserControlStatusRequest() / GetBrowserControlStatusRequest.new instead')
  static GetBrowserControlStatusRequest create() =>
      GetBrowserControlStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetBrowserControlStatusRequest._();
  @$core.override
  GetBrowserControlStatusRequest createEmptyInstance() =>
      GetBrowserControlStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetBrowserControlStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBrowserControlStatusRequest>(
          GetBrowserControlStatusRequest.$_createMessage);
  static GetBrowserControlStatusRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class GetBrowserControlStatusResponse extends $pb.GeneratedMessage {
  factory GetBrowserControlStatusResponse({
    $core.bool? desktopClientAvailable,
    $core.bool? browserUseEnabled,
    $core.bool? fullCdpEnabled,
    $core.Iterable<BrowserTabBinding>? sessionTabs,
  }) {
    final result = GetBrowserControlStatusResponse._();
    if (desktopClientAvailable != null)
      result.desktopClientAvailable = desktopClientAvailable;
    if (browserUseEnabled != null) result.browserUseEnabled = browserUseEnabled;
    if (fullCdpEnabled != null) result.fullCdpEnabled = fullCdpEnabled;
    if (sessionTabs != null) result.sessionTabs.addAll(sessionTabs);
    return result;
  }

  GetBrowserControlStatusResponse._();

  factory GetBrowserControlStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBrowserControlStatusResponse()..mergeFromBuffer(data, registry);
  factory GetBrowserControlStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBrowserControlStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBrowserControlStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetBrowserControlStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'desktopClientAvailable')
    ..aOB(2, _omitFieldNames ? '' : 'browserUseEnabled')
    ..aOB(3, _omitFieldNames ? '' : 'fullCdpEnabled')
    ..pPM<BrowserTabBinding>(4, _omitFieldNames ? '' : 'sessionTabs',
        subBuilder: BrowserTabBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBrowserControlStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBrowserControlStatusResponse copyWith(
          void Function(GetBrowserControlStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetBrowserControlStatusResponse))
          as GetBrowserControlStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetBrowserControlStatusResponse() / GetBrowserControlStatusResponse.new instead')
  static GetBrowserControlStatusResponse create() =>
      GetBrowserControlStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetBrowserControlStatusResponse._();
  @$core.override
  GetBrowserControlStatusResponse createEmptyInstance() =>
      GetBrowserControlStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetBrowserControlStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBrowserControlStatusResponse>(
          GetBrowserControlStatusResponse.$_createMessage);
  static GetBrowserControlStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get desktopClientAvailable => $_getBF(0);
  @$pb.TagNumber(1)
  set desktopClientAvailable($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDesktopClientAvailable() => $_has(0);
  @$pb.TagNumber(1)
  void clearDesktopClientAvailable() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get browserUseEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set browserUseEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBrowserUseEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearBrowserUseEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get fullCdpEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set fullCdpEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFullCdpEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearFullCdpEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<BrowserTabBinding> get sessionTabs => $_getList(3);
}

class UpdateBrowserTabControlRequest extends $pb.GeneratedMessage {
  factory UpdateBrowserTabControlRequest({
    $core.String? sessionId,
    $core.String? tabId,
    $core.String? action,
  }) {
    final result = UpdateBrowserTabControlRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (tabId != null) result.tabId = tabId;
    if (action != null) result.action = action;
    return result;
  }

  UpdateBrowserTabControlRequest._();

  factory UpdateBrowserTabControlRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateBrowserTabControlRequest()..mergeFromBuffer(data, registry);
  factory UpdateBrowserTabControlRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateBrowserTabControlRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateBrowserTabControlRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateBrowserTabControlRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'tabId')
    ..aOS(3, _omitFieldNames ? '' : 'action')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateBrowserTabControlRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateBrowserTabControlRequest copyWith(
          void Function(UpdateBrowserTabControlRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateBrowserTabControlRequest))
          as UpdateBrowserTabControlRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateBrowserTabControlRequest() / UpdateBrowserTabControlRequest.new instead')
  static UpdateBrowserTabControlRequest create() =>
      UpdateBrowserTabControlRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateBrowserTabControlRequest._();
  @$core.override
  UpdateBrowserTabControlRequest createEmptyInstance() =>
      UpdateBrowserTabControlRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateBrowserTabControlRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateBrowserTabControlRequest>(
          UpdateBrowserTabControlRequest.$_createMessage);
  static UpdateBrowserTabControlRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tabId => $_getSZ(1);
  @$pb.TagNumber(2)
  set tabId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTabId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTabId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get action => $_getSZ(2);
  @$pb.TagNumber(3)
  set action($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearAction() => $_clearField(3);
}

class UpdateBrowserTabControlResponse extends $pb.GeneratedMessage {
  factory UpdateBrowserTabControlResponse({
    BrowserTabBinding? tab,
  }) {
    final result = UpdateBrowserTabControlResponse._();
    if (tab != null) result.tab = tab;
    return result;
  }

  UpdateBrowserTabControlResponse._();

  factory UpdateBrowserTabControlResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateBrowserTabControlResponse()..mergeFromBuffer(data, registry);
  factory UpdateBrowserTabControlResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateBrowserTabControlResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateBrowserTabControlResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateBrowserTabControlResponse.$_createMessage)
    ..aOM<BrowserTabBinding>(1, _omitFieldNames ? '' : 'tab',
        subBuilder: BrowserTabBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateBrowserTabControlResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateBrowserTabControlResponse copyWith(
          void Function(UpdateBrowserTabControlResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateBrowserTabControlResponse))
          as UpdateBrowserTabControlResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateBrowserTabControlResponse() / UpdateBrowserTabControlResponse.new instead')
  static UpdateBrowserTabControlResponse create() =>
      UpdateBrowserTabControlResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateBrowserTabControlResponse._();
  @$core.override
  UpdateBrowserTabControlResponse createEmptyInstance() =>
      UpdateBrowserTabControlResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateBrowserTabControlResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateBrowserTabControlResponse>(
          UpdateBrowserTabControlResponse.$_createMessage);
  static UpdateBrowserTabControlResponse? _defaultInstance;

  @$pb.TagNumber(1)
  BrowserTabBinding get tab => $_getN(0);
  @$pb.TagNumber(1)
  set tab(BrowserTabBinding value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTab() => $_has(0);
  @$pb.TagNumber(1)
  void clearTab() => $_clearField(1);
  @$pb.TagNumber(1)
  BrowserTabBinding ensureTab() => $_ensure(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
