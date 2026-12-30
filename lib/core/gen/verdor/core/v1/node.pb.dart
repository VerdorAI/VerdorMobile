// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/node.proto.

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
import 'node.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'node.pbenum.dart';

class HandshakeRequest extends $pb.GeneratedMessage {
  factory HandshakeRequest({
    $core.String? clientKind,
    $core.String? clientId,
    $core.String? clientVersion,
    $core.int? protocolVersion,
  }) {
    final result = HandshakeRequest._();
    if (clientKind != null) result.clientKind = clientKind;
    if (clientId != null) result.clientId = clientId;
    if (clientVersion != null) result.clientVersion = clientVersion;
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    return result;
  }

  HandshakeRequest._();

  factory HandshakeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HandshakeRequest()..mergeFromBuffer(data, registry);
  factory HandshakeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HandshakeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HandshakeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HandshakeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientKind')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'clientVersion')
    ..aI(4, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeRequest copyWith(void Function(HandshakeRequest) updates) =>
      super.copyWith((message) => updates(message as HandshakeRequest))
          as HandshakeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HandshakeRequest() / HandshakeRequest.new instead')
  static HandshakeRequest create() => HandshakeRequest._();
  static $pb.GeneratedMessage $_createMessage() => HandshakeRequest._();
  @$core.override
  HandshakeRequest createEmptyInstance() => HandshakeRequest._();
  @$core.pragma('dart2js:noInline')
  static HandshakeRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HandshakeRequest>(
          HandshakeRequest.$_createMessage);
  static HandshakeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientKind => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientKind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get protocolVersion => $_getIZ(3);
  @$pb.TagNumber(4)
  set protocolVersion($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProtocolVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearProtocolVersion() => $_clearField(4);
}

class HandshakeResponse extends $pb.GeneratedMessage {
  factory HandshakeResponse({
    $core.int? protocolVersion,
    $core.String? daemonId,
    $core.String? daemonEpoch,
    $core.String? hostname,
    $core.Iterable<$core.String>? capabilities,
    $core.bool? ephemeral,
    $core.String? daemonVersion,
    $core.String? daemonOs,
    $core.String? daemonArch,
    $core.String? releaseChannel,
    DaemonInstallKind? installKind,
    $core.bool? updatable,
    $core.String? updateBlockedReason,
    $core.bool? remoteUpdateAllowed,
    $core.int? activeTurnCount,
    $core.int? runningTaskCount,
  }) {
    final result = HandshakeResponse._();
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (daemonId != null) result.daemonId = daemonId;
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (hostname != null) result.hostname = hostname;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (ephemeral != null) result.ephemeral = ephemeral;
    if (daemonVersion != null) result.daemonVersion = daemonVersion;
    if (daemonOs != null) result.daemonOs = daemonOs;
    if (daemonArch != null) result.daemonArch = daemonArch;
    if (releaseChannel != null) result.releaseChannel = releaseChannel;
    if (installKind != null) result.installKind = installKind;
    if (updatable != null) result.updatable = updatable;
    if (updateBlockedReason != null)
      result.updateBlockedReason = updateBlockedReason;
    if (remoteUpdateAllowed != null)
      result.remoteUpdateAllowed = remoteUpdateAllowed;
    if (activeTurnCount != null) result.activeTurnCount = activeTurnCount;
    if (runningTaskCount != null) result.runningTaskCount = runningTaskCount;
    return result;
  }

  HandshakeResponse._();

  factory HandshakeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HandshakeResponse()..mergeFromBuffer(data, registry);
  factory HandshakeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HandshakeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HandshakeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HandshakeResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'daemonId')
    ..aOS(3, _omitFieldNames ? '' : 'daemonEpoch')
    ..aOS(4, _omitFieldNames ? '' : 'hostname')
    ..pPS(5, _omitFieldNames ? '' : 'capabilities')
    ..aOB(6, _omitFieldNames ? '' : 'ephemeral')
    ..aOS(7, _omitFieldNames ? '' : 'daemonVersion')
    ..aOS(8, _omitFieldNames ? '' : 'daemonOs')
    ..aOS(9, _omitFieldNames ? '' : 'daemonArch')
    ..aOS(10, _omitFieldNames ? '' : 'releaseChannel')
    ..aE<DaemonInstallKind>(11, _omitFieldNames ? '' : 'installKind',
        enumValues: DaemonInstallKind.values)
    ..aOB(12, _omitFieldNames ? '' : 'updatable')
    ..aOS(13, _omitFieldNames ? '' : 'updateBlockedReason')
    ..aOB(14, _omitFieldNames ? '' : 'remoteUpdateAllowed')
    ..aI(15, _omitFieldNames ? '' : 'activeTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(16, _omitFieldNames ? '' : 'runningTaskCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeResponse copyWith(void Function(HandshakeResponse) updates) =>
      super.copyWith((message) => updates(message as HandshakeResponse))
          as HandshakeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HandshakeResponse() / HandshakeResponse.new instead')
  static HandshakeResponse create() => HandshakeResponse._();
  static $pb.GeneratedMessage $_createMessage() => HandshakeResponse._();
  @$core.override
  HandshakeResponse createEmptyInstance() => HandshakeResponse._();
  @$core.pragma('dart2js:noInline')
  static HandshakeResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HandshakeResponse>(
          HandshakeResponse.$_createMessage);
  static HandshakeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get daemonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set daemonId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDaemonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDaemonId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get daemonEpoch => $_getSZ(2);
  @$pb.TagNumber(3)
  set daemonEpoch($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDaemonEpoch() => $_has(2);
  @$pb.TagNumber(3)
  void clearDaemonEpoch() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get hostname => $_getSZ(3);
  @$pb.TagNumber(4)
  set hostname($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHostname() => $_has(3);
  @$pb.TagNumber(4)
  void clearHostname() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get capabilities => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get ephemeral => $_getBF(5);
  @$pb.TagNumber(6)
  set ephemeral($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEphemeral() => $_has(5);
  @$pb.TagNumber(6)
  void clearEphemeral() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get daemonVersion => $_getSZ(6);
  @$pb.TagNumber(7)
  set daemonVersion($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDaemonVersion() => $_has(6);
  @$pb.TagNumber(7)
  void clearDaemonVersion() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get daemonOs => $_getSZ(7);
  @$pb.TagNumber(8)
  set daemonOs($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDaemonOs() => $_has(7);
  @$pb.TagNumber(8)
  void clearDaemonOs() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get daemonArch => $_getSZ(8);
  @$pb.TagNumber(9)
  set daemonArch($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDaemonArch() => $_has(8);
  @$pb.TagNumber(9)
  void clearDaemonArch() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get releaseChannel => $_getSZ(9);
  @$pb.TagNumber(10)
  set releaseChannel($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReleaseChannel() => $_has(9);
  @$pb.TagNumber(10)
  void clearReleaseChannel() => $_clearField(10);

  @$pb.TagNumber(11)
  DaemonInstallKind get installKind => $_getN(10);
  @$pb.TagNumber(11)
  set installKind(DaemonInstallKind value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasInstallKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearInstallKind() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get updatable => $_getBF(11);
  @$pb.TagNumber(12)
  set updatable($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasUpdatable() => $_has(11);
  @$pb.TagNumber(12)
  void clearUpdatable() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get updateBlockedReason => $_getSZ(12);
  @$pb.TagNumber(13)
  set updateBlockedReason($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasUpdateBlockedReason() => $_has(12);
  @$pb.TagNumber(13)
  void clearUpdateBlockedReason() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get remoteUpdateAllowed => $_getBF(13);
  @$pb.TagNumber(14)
  set remoteUpdateAllowed($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRemoteUpdateAllowed() => $_has(13);
  @$pb.TagNumber(14)
  void clearRemoteUpdateAllowed() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get activeTurnCount => $_getIZ(14);
  @$pb.TagNumber(15)
  set activeTurnCount($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasActiveTurnCount() => $_has(14);
  @$pb.TagNumber(15)
  void clearActiveTurnCount() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get runningTaskCount => $_getIZ(15);
  @$pb.TagNumber(16)
  set runningTaskCount($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasRunningTaskCount() => $_has(15);
  @$pb.TagNumber(16)
  void clearRunningTaskCount() => $_clearField(16);
}

class ListHarnessesRequest extends $pb.GeneratedMessage {
  factory ListHarnessesRequest({
    $core.bool? forceProbe,
    $core.bool? excludeUnavailableCatalog,
  }) {
    final result = ListHarnessesRequest._();
    if (forceProbe != null) result.forceProbe = forceProbe;
    if (excludeUnavailableCatalog != null)
      result.excludeUnavailableCatalog = excludeUnavailableCatalog;
    return result;
  }

  ListHarnessesRequest._();

  factory ListHarnessesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessesRequest()..mergeFromBuffer(data, registry);
  factory ListHarnessesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHarnessesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListHarnessesRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'forceProbe')
    ..aOB(2, _omitFieldNames ? '' : 'excludeUnavailableCatalog')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessesRequest copyWith(void Function(ListHarnessesRequest) updates) =>
      super.copyWith((message) => updates(message as ListHarnessesRequest))
          as ListHarnessesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListHarnessesRequest() / ListHarnessesRequest.new instead')
  static ListHarnessesRequest create() => ListHarnessesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListHarnessesRequest._();
  @$core.override
  ListHarnessesRequest createEmptyInstance() => ListHarnessesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListHarnessesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHarnessesRequest>(
          ListHarnessesRequest.$_createMessage);
  static ListHarnessesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get forceProbe => $_getBF(0);
  @$pb.TagNumber(1)
  set forceProbe($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForceProbe() => $_has(0);
  @$pb.TagNumber(1)
  void clearForceProbe() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get excludeUnavailableCatalog => $_getBF(1);
  @$pb.TagNumber(2)
  set excludeUnavailableCatalog($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExcludeUnavailableCatalog() => $_has(1);
  @$pb.TagNumber(2)
  void clearExcludeUnavailableCatalog() => $_clearField(2);
}

class ListHarnessesResponse extends $pb.GeneratedMessage {
  factory ListHarnessesResponse({
    $core.Iterable<$1.HarnessInfo>? harnesses,
  }) {
    final result = ListHarnessesResponse._();
    if (harnesses != null) result.harnesses.addAll(harnesses);
    return result;
  }

  ListHarnessesResponse._();

  factory ListHarnessesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessesResponse()..mergeFromBuffer(data, registry);
  factory ListHarnessesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHarnessesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListHarnessesResponse.$_createMessage)
    ..pPM<$1.HarnessInfo>(1, _omitFieldNames ? '' : 'harnesses',
        subBuilder: $1.HarnessInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessesResponse copyWith(
          void Function(ListHarnessesResponse) updates) =>
      super.copyWith((message) => updates(message as ListHarnessesResponse))
          as ListHarnessesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListHarnessesResponse() / ListHarnessesResponse.new instead')
  static ListHarnessesResponse create() => ListHarnessesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListHarnessesResponse._();
  @$core.override
  ListHarnessesResponse createEmptyInstance() => ListHarnessesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListHarnessesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHarnessesResponse>(
          ListHarnessesResponse.$_createMessage);
  static ListHarnessesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.HarnessInfo> get harnesses => $_getList(0);
}

class WarmupHarnessRequest extends $pb.GeneratedMessage {
  factory WarmupHarnessRequest({
    $1.HarnessKind? harnessKind,
    $core.bool? forceRefresh,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? harnessOptions,
    $core.String? providerId,
    $core.String? accountId,
  }) {
    final result = WarmupHarnessRequest._();
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (forceRefresh != null) result.forceRefresh = forceRefresh;
    if (harnessOptions != null)
      result.harnessOptions.addEntries(harnessOptions);
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  WarmupHarnessRequest._();

  factory WarmupHarnessRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WarmupHarnessRequest()..mergeFromBuffer(data, registry);
  factory WarmupHarnessRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WarmupHarnessRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WarmupHarnessRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WarmupHarnessRequest.$_createMessage)
    ..aE<$1.HarnessKind>(1, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'forceRefresh')
    ..m<$core.String, $core.String>(3, _omitFieldNames ? '' : 'harnessOptions',
        entryClassName: 'WarmupHarnessRequest.HarnessOptionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(4, _omitFieldNames ? '' : 'providerId')
    ..aOS(5, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WarmupHarnessRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WarmupHarnessRequest copyWith(void Function(WarmupHarnessRequest) updates) =>
      super.copyWith((message) => updates(message as WarmupHarnessRequest))
          as WarmupHarnessRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WarmupHarnessRequest() / WarmupHarnessRequest.new instead')
  static WarmupHarnessRequest create() => WarmupHarnessRequest._();
  static $pb.GeneratedMessage $_createMessage() => WarmupHarnessRequest._();
  @$core.override
  WarmupHarnessRequest createEmptyInstance() => WarmupHarnessRequest._();
  @$core.pragma('dart2js:noInline')
  static WarmupHarnessRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WarmupHarnessRequest>(
          WarmupHarnessRequest.$_createMessage);
  static WarmupHarnessRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessKind get harnessKind => $_getN(0);
  @$pb.TagNumber(1)
  set harnessKind($1.HarnessKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHarnessKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearHarnessKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get forceRefresh => $_getBF(1);
  @$pb.TagNumber(2)
  set forceRefresh($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForceRefresh() => $_has(1);
  @$pb.TagNumber(2)
  void clearForceRefresh() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbMap<$core.String, $core.String> get harnessOptions => $_getMap(2);

  @$pb.TagNumber(4)
  $core.String get providerId => $_getSZ(3);
  @$pb.TagNumber(4)
  set providerId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProviderId() => $_has(3);
  @$pb.TagNumber(4)
  void clearProviderId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get accountId => $_getSZ(4);
  @$pb.TagNumber(5)
  set accountId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAccountId() => $_has(4);
  @$pb.TagNumber(5)
  void clearAccountId() => $_clearField(5);
}

class WarmupHarnessResponse extends $pb.GeneratedMessage {
  factory WarmupHarnessResponse({
    $1.HarnessKind? harnessKind,
    $core.bool? ready,
    $core.bool? authRequired,
    $core.String? errorMessage,
    $core.Iterable<$1.SessionConfigOption>? configOptions,
    $core.bool? fromCache,
    $core.String? providerId,
    $core.Iterable<$1.HarnessAuthMethod>? authMethods,
    $core.String? accountId,
    $1.HarnessCapabilities? capabilities,
  }) {
    final result = WarmupHarnessResponse._();
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (ready != null) result.ready = ready;
    if (authRequired != null) result.authRequired = authRequired;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (configOptions != null) result.configOptions.addAll(configOptions);
    if (fromCache != null) result.fromCache = fromCache;
    if (providerId != null) result.providerId = providerId;
    if (authMethods != null) result.authMethods.addAll(authMethods);
    if (accountId != null) result.accountId = accountId;
    if (capabilities != null) result.capabilities = capabilities;
    return result;
  }

  WarmupHarnessResponse._();

  factory WarmupHarnessResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WarmupHarnessResponse()..mergeFromBuffer(data, registry);
  factory WarmupHarnessResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WarmupHarnessResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WarmupHarnessResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WarmupHarnessResponse.$_createMessage)
    ..aE<$1.HarnessKind>(1, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'ready')
    ..aOB(3, _omitFieldNames ? '' : 'authRequired')
    ..aOS(4, _omitFieldNames ? '' : 'errorMessage')
    ..pPM<$1.SessionConfigOption>(5, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $1.SessionConfigOption.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'fromCache')
    ..aOS(7, _omitFieldNames ? '' : 'providerId')
    ..pPM<$1.HarnessAuthMethod>(8, _omitFieldNames ? '' : 'authMethods',
        subBuilder: $1.HarnessAuthMethod.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'accountId')
    ..aOM<$1.HarnessCapabilities>(10, _omitFieldNames ? '' : 'capabilities',
        subBuilder: $1.HarnessCapabilities.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WarmupHarnessResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WarmupHarnessResponse copyWith(
          void Function(WarmupHarnessResponse) updates) =>
      super.copyWith((message) => updates(message as WarmupHarnessResponse))
          as WarmupHarnessResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WarmupHarnessResponse() / WarmupHarnessResponse.new instead')
  static WarmupHarnessResponse create() => WarmupHarnessResponse._();
  static $pb.GeneratedMessage $_createMessage() => WarmupHarnessResponse._();
  @$core.override
  WarmupHarnessResponse createEmptyInstance() => WarmupHarnessResponse._();
  @$core.pragma('dart2js:noInline')
  static WarmupHarnessResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WarmupHarnessResponse>(
          WarmupHarnessResponse.$_createMessage);
  static WarmupHarnessResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessKind get harnessKind => $_getN(0);
  @$pb.TagNumber(1)
  set harnessKind($1.HarnessKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHarnessKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearHarnessKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ready => $_getBF(1);
  @$pb.TagNumber(2)
  set ready($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReady() => $_has(1);
  @$pb.TagNumber(2)
  void clearReady() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get authRequired => $_getBF(2);
  @$pb.TagNumber(3)
  set authRequired($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthRequired() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthRequired() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get errorMessage => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorMessage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$1.SessionConfigOption> get configOptions => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get fromCache => $_getBF(5);
  @$pb.TagNumber(6)
  set fromCache($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFromCache() => $_has(5);
  @$pb.TagNumber(6)
  void clearFromCache() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get providerId => $_getSZ(6);
  @$pb.TagNumber(7)
  set providerId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasProviderId() => $_has(6);
  @$pb.TagNumber(7)
  void clearProviderId() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$1.HarnessAuthMethod> get authMethods => $_getList(7);

  @$pb.TagNumber(9)
  $core.String get accountId => $_getSZ(8);
  @$pb.TagNumber(9)
  set accountId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAccountId() => $_has(8);
  @$pb.TagNumber(9)
  void clearAccountId() => $_clearField(9);

  /// Runtime capabilities observed during warmup handshake (e.g. prompt_image_capability, BUG 0206).
  @$pb.TagNumber(10)
  $1.HarnessCapabilities get capabilities => $_getN(9);
  @$pb.TagNumber(10)
  set capabilities($1.HarnessCapabilities value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasCapabilities() => $_has(9);
  @$pb.TagNumber(10)
  void clearCapabilities() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.HarnessCapabilities ensureCapabilities() => $_ensure(9);
}

class StartHarnessAuthRequest extends $pb.GeneratedMessage {
  factory StartHarnessAuthRequest({
    $core.String? providerId,
    $core.String? methodId,
    $core.String? accountId,
  }) {
    final result = StartHarnessAuthRequest._();
    if (providerId != null) result.providerId = providerId;
    if (methodId != null) result.methodId = methodId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  StartHarnessAuthRequest._();

  factory StartHarnessAuthRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartHarnessAuthRequest()..mergeFromBuffer(data, registry);
  factory StartHarnessAuthRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartHarnessAuthRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartHarnessAuthRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StartHarnessAuthRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'methodId')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartHarnessAuthRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartHarnessAuthRequest copyWith(
          void Function(StartHarnessAuthRequest) updates) =>
      super.copyWith((message) => updates(message as StartHarnessAuthRequest))
          as StartHarnessAuthRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartHarnessAuthRequest() / StartHarnessAuthRequest.new instead')
  static StartHarnessAuthRequest create() => StartHarnessAuthRequest._();
  static $pb.GeneratedMessage $_createMessage() => StartHarnessAuthRequest._();
  @$core.override
  StartHarnessAuthRequest createEmptyInstance() => StartHarnessAuthRequest._();
  @$core.pragma('dart2js:noInline')
  static StartHarnessAuthRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartHarnessAuthRequest>(
          StartHarnessAuthRequest.$_createMessage);
  static StartHarnessAuthRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get methodId => $_getSZ(1);
  @$pb.TagNumber(2)
  set methodId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMethodId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMethodId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);
}

class StartHarnessAuthResponse extends $pb.GeneratedMessage {
  factory StartHarnessAuthResponse({
    $core.String? providerId,
    $1.HarnessAuthStage? stage,
    $core.String? methodType,
    $core.bool? completed,
    $core.String? authUrl,
    $core.String? ptyTaskId,
    $core.String? message,
    $core.String? errorCode,
    $core.String? accountId,
    $core.String? maskedIdentity,
    $core.String? planLabel,
    $core.String? duplicateOfAccountLabel,
  }) {
    final result = StartHarnessAuthResponse._();
    if (providerId != null) result.providerId = providerId;
    if (stage != null) result.stage = stage;
    if (methodType != null) result.methodType = methodType;
    if (completed != null) result.completed = completed;
    if (authUrl != null) result.authUrl = authUrl;
    if (ptyTaskId != null) result.ptyTaskId = ptyTaskId;
    if (message != null) result.message = message;
    if (errorCode != null) result.errorCode = errorCode;
    if (accountId != null) result.accountId = accountId;
    if (maskedIdentity != null) result.maskedIdentity = maskedIdentity;
    if (planLabel != null) result.planLabel = planLabel;
    if (duplicateOfAccountLabel != null)
      result.duplicateOfAccountLabel = duplicateOfAccountLabel;
    return result;
  }

  StartHarnessAuthResponse._();

  factory StartHarnessAuthResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartHarnessAuthResponse()..mergeFromBuffer(data, registry);
  factory StartHarnessAuthResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartHarnessAuthResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartHarnessAuthResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StartHarnessAuthResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aE<$1.HarnessAuthStage>(2, _omitFieldNames ? '' : 'stage',
        enumValues: $1.HarnessAuthStage.values)
    ..aOS(3, _omitFieldNames ? '' : 'methodType')
    ..aOB(4, _omitFieldNames ? '' : 'completed')
    ..aOS(5, _omitFieldNames ? '' : 'authUrl')
    ..aOS(6, _omitFieldNames ? '' : 'ptyTaskId')
    ..aOS(7, _omitFieldNames ? '' : 'message')
    ..aOS(8, _omitFieldNames ? '' : 'errorCode')
    ..aOS(9, _omitFieldNames ? '' : 'accountId')
    ..aOS(10, _omitFieldNames ? '' : 'maskedIdentity')
    ..aOS(11, _omitFieldNames ? '' : 'planLabel')
    ..aOS(12, _omitFieldNames ? '' : 'duplicateOfAccountLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartHarnessAuthResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartHarnessAuthResponse copyWith(
          void Function(StartHarnessAuthResponse) updates) =>
      super.copyWith((message) => updates(message as StartHarnessAuthResponse))
          as StartHarnessAuthResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartHarnessAuthResponse() / StartHarnessAuthResponse.new instead')
  static StartHarnessAuthResponse create() => StartHarnessAuthResponse._();
  static $pb.GeneratedMessage $_createMessage() => StartHarnessAuthResponse._();
  @$core.override
  StartHarnessAuthResponse createEmptyInstance() =>
      StartHarnessAuthResponse._();
  @$core.pragma('dart2js:noInline')
  static StartHarnessAuthResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartHarnessAuthResponse>(
          StartHarnessAuthResponse.$_createMessage);
  static StartHarnessAuthResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.HarnessAuthStage get stage => $_getN(1);
  @$pb.TagNumber(2)
  set stage($1.HarnessAuthStage value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStage() => $_has(1);
  @$pb.TagNumber(2)
  void clearStage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get methodType => $_getSZ(2);
  @$pb.TagNumber(3)
  set methodType($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMethodType() => $_has(2);
  @$pb.TagNumber(3)
  void clearMethodType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get completed => $_getBF(3);
  @$pb.TagNumber(4)
  set completed($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCompleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearCompleted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set authUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthUrl() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get ptyTaskId => $_getSZ(5);
  @$pb.TagNumber(6)
  set ptyTaskId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPtyTaskId() => $_has(5);
  @$pb.TagNumber(6)
  void clearPtyTaskId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get message => $_getSZ(6);
  @$pb.TagNumber(7)
  set message($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get errorCode => $_getSZ(7);
  @$pb.TagNumber(8)
  set errorCode($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasErrorCode() => $_has(7);
  @$pb.TagNumber(8)
  void clearErrorCode() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get accountId => $_getSZ(8);
  @$pb.TagNumber(9)
  set accountId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAccountId() => $_has(8);
  @$pb.TagNumber(9)
  void clearAccountId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get maskedIdentity => $_getSZ(9);
  @$pb.TagNumber(10)
  set maskedIdentity($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMaskedIdentity() => $_has(9);
  @$pb.TagNumber(10)
  void clearMaskedIdentity() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get planLabel => $_getSZ(10);
  @$pb.TagNumber(11)
  set planLabel($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasPlanLabel() => $_has(10);
  @$pb.TagNumber(11)
  void clearPlanLabel() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get duplicateOfAccountLabel => $_getSZ(11);
  @$pb.TagNumber(12)
  set duplicateOfAccountLabel($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDuplicateOfAccountLabel() => $_has(11);
  @$pb.TagNumber(12)
  void clearDuplicateOfAccountLabel() => $_clearField(12);
}

class LogoutHarnessRequest extends $pb.GeneratedMessage {
  factory LogoutHarnessRequest({
    $core.String? providerId,
    $core.String? accountId,
  }) {
    final result = LogoutHarnessRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  LogoutHarnessRequest._();

  factory LogoutHarnessRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutHarnessRequest()..mergeFromBuffer(data, registry);
  factory LogoutHarnessRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutHarnessRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutHarnessRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LogoutHarnessRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutHarnessRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutHarnessRequest copyWith(void Function(LogoutHarnessRequest) updates) =>
      super.copyWith((message) => updates(message as LogoutHarnessRequest))
          as LogoutHarnessRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LogoutHarnessRequest() / LogoutHarnessRequest.new instead')
  static LogoutHarnessRequest create() => LogoutHarnessRequest._();
  static $pb.GeneratedMessage $_createMessage() => LogoutHarnessRequest._();
  @$core.override
  LogoutHarnessRequest createEmptyInstance() => LogoutHarnessRequest._();
  @$core.pragma('dart2js:noInline')
  static LogoutHarnessRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LogoutHarnessRequest>(
          LogoutHarnessRequest.$_createMessage);
  static LogoutHarnessRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);
}

class LogoutHarnessResponse extends $pb.GeneratedMessage {
  factory LogoutHarnessResponse({
    $core.String? providerId,
    $core.bool? loggedOut,
    $core.String? message,
    $core.String? accountId,
  }) {
    final result = LogoutHarnessResponse._();
    if (providerId != null) result.providerId = providerId;
    if (loggedOut != null) result.loggedOut = loggedOut;
    if (message != null) result.message = message;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  LogoutHarnessResponse._();

  factory LogoutHarnessResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutHarnessResponse()..mergeFromBuffer(data, registry);
  factory LogoutHarnessResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutHarnessResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutHarnessResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LogoutHarnessResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'loggedOut')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..aOS(4, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutHarnessResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutHarnessResponse copyWith(
          void Function(LogoutHarnessResponse) updates) =>
      super.copyWith((message) => updates(message as LogoutHarnessResponse))
          as LogoutHarnessResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LogoutHarnessResponse() / LogoutHarnessResponse.new instead')
  static LogoutHarnessResponse create() => LogoutHarnessResponse._();
  static $pb.GeneratedMessage $_createMessage() => LogoutHarnessResponse._();
  @$core.override
  LogoutHarnessResponse createEmptyInstance() => LogoutHarnessResponse._();
  @$core.pragma('dart2js:noInline')
  static LogoutHarnessResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LogoutHarnessResponse>(
          LogoutHarnessResponse.$_createMessage);
  static LogoutHarnessResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get loggedOut => $_getBF(1);
  @$pb.TagNumber(2)
  set loggedOut($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLoggedOut() => $_has(1);
  @$pb.TagNumber(2)
  void clearLoggedOut() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get accountId => $_getSZ(3);
  @$pb.TagNumber(4)
  set accountId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountId() => $_has(3);
  @$pb.TagNumber(4)
  void clearAccountId() => $_clearField(4);
}

class InstallHarnessRequest extends $pb.GeneratedMessage {
  factory InstallHarnessRequest({
    $core.String? providerId,
    $core.bool? forceReinstall,
    $core.bool? allowUnverified,
  }) {
    final result = InstallHarnessRequest._();
    if (providerId != null) result.providerId = providerId;
    if (forceReinstall != null) result.forceReinstall = forceReinstall;
    if (allowUnverified != null) result.allowUnverified = allowUnverified;
    return result;
  }

  InstallHarnessRequest._();

  factory InstallHarnessRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallHarnessRequest()..mergeFromBuffer(data, registry);
  factory InstallHarnessRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallHarnessRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallHarnessRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallHarnessRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'forceReinstall')
    ..aOB(3, _omitFieldNames ? '' : 'allowUnverified')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallHarnessRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallHarnessRequest copyWith(
          void Function(InstallHarnessRequest) updates) =>
      super.copyWith((message) => updates(message as InstallHarnessRequest))
          as InstallHarnessRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallHarnessRequest() / InstallHarnessRequest.new instead')
  static InstallHarnessRequest create() => InstallHarnessRequest._();
  static $pb.GeneratedMessage $_createMessage() => InstallHarnessRequest._();
  @$core.override
  InstallHarnessRequest createEmptyInstance() => InstallHarnessRequest._();
  @$core.pragma('dart2js:noInline')
  static InstallHarnessRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallHarnessRequest>(
          InstallHarnessRequest.$_createMessage);
  static InstallHarnessRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get forceReinstall => $_getBF(1);
  @$pb.TagNumber(2)
  set forceReinstall($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForceReinstall() => $_has(1);
  @$pb.TagNumber(2)
  void clearForceReinstall() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get allowUnverified => $_getBF(2);
  @$pb.TagNumber(3)
  set allowUnverified($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAllowUnverified() => $_has(2);
  @$pb.TagNumber(3)
  void clearAllowUnverified() => $_clearField(3);
}

class InstallHarnessResponse extends $pb.GeneratedMessage {
  factory InstallHarnessResponse({
    $core.String? providerId,
    $1.HarnessInstallStage? stage,
    $core.int? progressPercent,
    $fixnum.Int64? downloadedBytes,
    $fixnum.Int64? totalBytes,
    $core.String? targetVersion,
    $core.String? message,
    $core.String? errorCode,
  }) {
    final result = InstallHarnessResponse._();
    if (providerId != null) result.providerId = providerId;
    if (stage != null) result.stage = stage;
    if (progressPercent != null) result.progressPercent = progressPercent;
    if (downloadedBytes != null) result.downloadedBytes = downloadedBytes;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (targetVersion != null) result.targetVersion = targetVersion;
    if (message != null) result.message = message;
    if (errorCode != null) result.errorCode = errorCode;
    return result;
  }

  InstallHarnessResponse._();

  factory InstallHarnessResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallHarnessResponse()..mergeFromBuffer(data, registry);
  factory InstallHarnessResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallHarnessResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallHarnessResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallHarnessResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aE<$1.HarnessInstallStage>(2, _omitFieldNames ? '' : 'stage',
        enumValues: $1.HarnessInstallStage.values)
    ..aI(3, _omitFieldNames ? '' : 'progressPercent',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'downloadedBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'targetVersion')
    ..aOS(7, _omitFieldNames ? '' : 'message')
    ..aOS(8, _omitFieldNames ? '' : 'errorCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallHarnessResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallHarnessResponse copyWith(
          void Function(InstallHarnessResponse) updates) =>
      super.copyWith((message) => updates(message as InstallHarnessResponse))
          as InstallHarnessResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallHarnessResponse() / InstallHarnessResponse.new instead')
  static InstallHarnessResponse create() => InstallHarnessResponse._();
  static $pb.GeneratedMessage $_createMessage() => InstallHarnessResponse._();
  @$core.override
  InstallHarnessResponse createEmptyInstance() => InstallHarnessResponse._();
  @$core.pragma('dart2js:noInline')
  static InstallHarnessResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallHarnessResponse>(
          InstallHarnessResponse.$_createMessage);
  static InstallHarnessResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.HarnessInstallStage get stage => $_getN(1);
  @$pb.TagNumber(2)
  set stage($1.HarnessInstallStage value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStage() => $_has(1);
  @$pb.TagNumber(2)
  void clearStage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get progressPercent => $_getIZ(2);
  @$pb.TagNumber(3)
  set progressPercent($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProgressPercent() => $_has(2);
  @$pb.TagNumber(3)
  void clearProgressPercent() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get downloadedBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set downloadedBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDownloadedBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearDownloadedBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get totalBytes => $_getI64(4);
  @$pb.TagNumber(5)
  set totalBytes($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get targetVersion => $_getSZ(5);
  @$pb.TagNumber(6)
  set targetVersion($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTargetVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearTargetVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get message => $_getSZ(6);
  @$pb.TagNumber(7)
  set message($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get errorCode => $_getSZ(7);
  @$pb.TagNumber(8)
  set errorCode($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasErrorCode() => $_has(7);
  @$pb.TagNumber(8)
  void clearErrorCode() => $_clearField(8);
}

class UninstallHarnessRequest extends $pb.GeneratedMessage {
  factory UninstallHarnessRequest({
    $core.String? providerId,
    $core.bool? migrateConfigToSystem,
  }) {
    final result = UninstallHarnessRequest._();
    if (providerId != null) result.providerId = providerId;
    if (migrateConfigToSystem != null)
      result.migrateConfigToSystem = migrateConfigToSystem;
    return result;
  }

  UninstallHarnessRequest._();

  factory UninstallHarnessRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallHarnessRequest()..mergeFromBuffer(data, registry);
  factory UninstallHarnessRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallHarnessRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UninstallHarnessRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UninstallHarnessRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'migrateConfigToSystem')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallHarnessRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallHarnessRequest copyWith(
          void Function(UninstallHarnessRequest) updates) =>
      super.copyWith((message) => updates(message as UninstallHarnessRequest))
          as UninstallHarnessRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UninstallHarnessRequest() / UninstallHarnessRequest.new instead')
  static UninstallHarnessRequest create() => UninstallHarnessRequest._();
  static $pb.GeneratedMessage $_createMessage() => UninstallHarnessRequest._();
  @$core.override
  UninstallHarnessRequest createEmptyInstance() => UninstallHarnessRequest._();
  @$core.pragma('dart2js:noInline')
  static UninstallHarnessRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UninstallHarnessRequest>(
          UninstallHarnessRequest.$_createMessage);
  static UninstallHarnessRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get migrateConfigToSystem => $_getBF(1);
  @$pb.TagNumber(2)
  set migrateConfigToSystem($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMigrateConfigToSystem() => $_has(1);
  @$pb.TagNumber(2)
  void clearMigrateConfigToSystem() => $_clearField(2);
}

class UninstallHarnessResponse extends $pb.GeneratedMessage {
  factory UninstallHarnessResponse({
    $core.String? providerId,
    $core.bool? uninstalled,
    $core.String? fallbackSource,
    $core.String? message,
    $core.bool? configMigrated,
    $core.Iterable<$core.String>? migratedFields,
    $core.bool? requiresReauthHint,
  }) {
    final result = UninstallHarnessResponse._();
    if (providerId != null) result.providerId = providerId;
    if (uninstalled != null) result.uninstalled = uninstalled;
    if (fallbackSource != null) result.fallbackSource = fallbackSource;
    if (message != null) result.message = message;
    if (configMigrated != null) result.configMigrated = configMigrated;
    if (migratedFields != null) result.migratedFields.addAll(migratedFields);
    if (requiresReauthHint != null)
      result.requiresReauthHint = requiresReauthHint;
    return result;
  }

  UninstallHarnessResponse._();

  factory UninstallHarnessResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallHarnessResponse()..mergeFromBuffer(data, registry);
  factory UninstallHarnessResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallHarnessResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UninstallHarnessResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UninstallHarnessResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'uninstalled')
    ..aOS(3, _omitFieldNames ? '' : 'fallbackSource')
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..aOB(5, _omitFieldNames ? '' : 'configMigrated')
    ..pPS(6, _omitFieldNames ? '' : 'migratedFields')
    ..aOB(7, _omitFieldNames ? '' : 'requiresReauthHint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallHarnessResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallHarnessResponse copyWith(
          void Function(UninstallHarnessResponse) updates) =>
      super.copyWith((message) => updates(message as UninstallHarnessResponse))
          as UninstallHarnessResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UninstallHarnessResponse() / UninstallHarnessResponse.new instead')
  static UninstallHarnessResponse create() => UninstallHarnessResponse._();
  static $pb.GeneratedMessage $_createMessage() => UninstallHarnessResponse._();
  @$core.override
  UninstallHarnessResponse createEmptyInstance() =>
      UninstallHarnessResponse._();
  @$core.pragma('dart2js:noInline')
  static UninstallHarnessResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UninstallHarnessResponse>(
          UninstallHarnessResponse.$_createMessage);
  static UninstallHarnessResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get uninstalled => $_getBF(1);
  @$pb.TagNumber(2)
  set uninstalled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUninstalled() => $_has(1);
  @$pb.TagNumber(2)
  void clearUninstalled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fallbackSource => $_getSZ(2);
  @$pb.TagNumber(3)
  set fallbackSource($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFallbackSource() => $_has(2);
  @$pb.TagNumber(3)
  void clearFallbackSource() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get message => $_getSZ(3);
  @$pb.TagNumber(4)
  set message($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get configMigrated => $_getBF(4);
  @$pb.TagNumber(5)
  set configMigrated($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasConfigMigrated() => $_has(4);
  @$pb.TagNumber(5)
  void clearConfigMigrated() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get migratedFields => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get requiresReauthHint => $_getBF(6);
  @$pb.TagNumber(7)
  set requiresReauthHint($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRequiresReauthHint() => $_has(6);
  @$pb.TagNumber(7)
  void clearRequiresReauthHint() => $_clearField(7);
}

class CheckHarnessCatalogUpdatesRequest extends $pb.GeneratedMessage {
  factory CheckHarnessCatalogUpdatesRequest({
    $core.bool? forceRefresh,
  }) {
    final result = CheckHarnessCatalogUpdatesRequest._();
    if (forceRefresh != null) result.forceRefresh = forceRefresh;
    return result;
  }

  CheckHarnessCatalogUpdatesRequest._();

  factory CheckHarnessCatalogUpdatesRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckHarnessCatalogUpdatesRequest()..mergeFromBuffer(data, registry);
  factory CheckHarnessCatalogUpdatesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckHarnessCatalogUpdatesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckHarnessCatalogUpdatesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckHarnessCatalogUpdatesRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'forceRefresh')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckHarnessCatalogUpdatesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckHarnessCatalogUpdatesRequest copyWith(
          void Function(CheckHarnessCatalogUpdatesRequest) updates) =>
      super.copyWith((message) =>
              updates(message as CheckHarnessCatalogUpdatesRequest))
          as CheckHarnessCatalogUpdatesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckHarnessCatalogUpdatesRequest() / CheckHarnessCatalogUpdatesRequest.new instead')
  static CheckHarnessCatalogUpdatesRequest create() =>
      CheckHarnessCatalogUpdatesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CheckHarnessCatalogUpdatesRequest._();
  @$core.override
  CheckHarnessCatalogUpdatesRequest createEmptyInstance() =>
      CheckHarnessCatalogUpdatesRequest._();
  @$core.pragma('dart2js:noInline')
  static CheckHarnessCatalogUpdatesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckHarnessCatalogUpdatesRequest>(
          CheckHarnessCatalogUpdatesRequest.$_createMessage);
  static CheckHarnessCatalogUpdatesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get forceRefresh => $_getBF(0);
  @$pb.TagNumber(1)
  set forceRefresh($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForceRefresh() => $_has(0);
  @$pb.TagNumber(1)
  void clearForceRefresh() => $_clearField(1);
}

class HarnessCatalogVersionEntry extends $pb.GeneratedMessage {
  factory HarnessCatalogVersionEntry({
    $core.String? providerId,
    $core.String? registryId,
    $core.String? latestVersion,
    $core.String? managedVersion,
    $core.bool? hasUpdate,
    $core.String? distributionKind,
  }) {
    final result = HarnessCatalogVersionEntry._();
    if (providerId != null) result.providerId = providerId;
    if (registryId != null) result.registryId = registryId;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (managedVersion != null) result.managedVersion = managedVersion;
    if (hasUpdate != null) result.hasUpdate = hasUpdate;
    if (distributionKind != null) result.distributionKind = distributionKind;
    return result;
  }

  HarnessCatalogVersionEntry._();

  factory HarnessCatalogVersionEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCatalogVersionEntry()..mergeFromBuffer(data, registry);
  factory HarnessCatalogVersionEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCatalogVersionEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessCatalogVersionEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessCatalogVersionEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'registryId')
    ..aOS(3, _omitFieldNames ? '' : 'latestVersion')
    ..aOS(4, _omitFieldNames ? '' : 'managedVersion')
    ..aOB(5, _omitFieldNames ? '' : 'hasUpdate')
    ..aOS(6, _omitFieldNames ? '' : 'distributionKind')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCatalogVersionEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCatalogVersionEntry copyWith(
          void Function(HarnessCatalogVersionEntry) updates) =>
      super.copyWith(
              (message) => updates(message as HarnessCatalogVersionEntry))
          as HarnessCatalogVersionEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessCatalogVersionEntry() / HarnessCatalogVersionEntry.new instead')
  static HarnessCatalogVersionEntry create() => HarnessCatalogVersionEntry._();
  static $pb.GeneratedMessage $_createMessage() =>
      HarnessCatalogVersionEntry._();
  @$core.override
  HarnessCatalogVersionEntry createEmptyInstance() =>
      HarnessCatalogVersionEntry._();
  @$core.pragma('dart2js:noInline')
  static HarnessCatalogVersionEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessCatalogVersionEntry>(
          HarnessCatalogVersionEntry.$_createMessage);
  static HarnessCatalogVersionEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get registryId => $_getSZ(1);
  @$pb.TagNumber(2)
  set registryId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRegistryId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRegistryId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get latestVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set latestVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatestVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatestVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get managedVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set managedVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasManagedVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearManagedVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get hasUpdate => $_getBF(4);
  @$pb.TagNumber(5)
  set hasUpdate($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHasUpdate() => $_has(4);
  @$pb.TagNumber(5)
  void clearHasUpdate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get distributionKind => $_getSZ(5);
  @$pb.TagNumber(6)
  set distributionKind($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDistributionKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearDistributionKind() => $_clearField(6);
}

class CheckHarnessCatalogUpdatesResponse extends $pb.GeneratedMessage {
  factory CheckHarnessCatalogUpdatesResponse({
    $fixnum.Int64? updatedUnixMs,
    $core.Iterable<HarnessCatalogVersionEntry>? entries,
  }) {
    final result = CheckHarnessCatalogUpdatesResponse._();
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  CheckHarnessCatalogUpdatesResponse._();

  factory CheckHarnessCatalogUpdatesResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckHarnessCatalogUpdatesResponse()..mergeFromBuffer(data, registry);
  factory CheckHarnessCatalogUpdatesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckHarnessCatalogUpdatesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckHarnessCatalogUpdatesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckHarnessCatalogUpdatesResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'updatedUnixMs')
    ..pPM<HarnessCatalogVersionEntry>(2, _omitFieldNames ? '' : 'entries',
        subBuilder: HarnessCatalogVersionEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckHarnessCatalogUpdatesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckHarnessCatalogUpdatesResponse copyWith(
          void Function(CheckHarnessCatalogUpdatesResponse) updates) =>
      super.copyWith((message) =>
              updates(message as CheckHarnessCatalogUpdatesResponse))
          as CheckHarnessCatalogUpdatesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckHarnessCatalogUpdatesResponse() / CheckHarnessCatalogUpdatesResponse.new instead')
  static CheckHarnessCatalogUpdatesResponse create() =>
      CheckHarnessCatalogUpdatesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CheckHarnessCatalogUpdatesResponse._();
  @$core.override
  CheckHarnessCatalogUpdatesResponse createEmptyInstance() =>
      CheckHarnessCatalogUpdatesResponse._();
  @$core.pragma('dart2js:noInline')
  static CheckHarnessCatalogUpdatesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckHarnessCatalogUpdatesResponse>(
          CheckHarnessCatalogUpdatesResponse.$_createMessage);
  static CheckHarnessCatalogUpdatesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get updatedUnixMs => $_getI64(0);
  @$pb.TagNumber(1)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUpdatedUnixMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearUpdatedUnixMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<HarnessCatalogVersionEntry> get entries => $_getList(1);
}

class CheckDaemonUpdateRequest extends $pb.GeneratedMessage {
  factory CheckDaemonUpdateRequest({
    $core.String? channel,
  }) {
    final result = CheckDaemonUpdateRequest._();
    if (channel != null) result.channel = channel;
    return result;
  }

  CheckDaemonUpdateRequest._();

  factory CheckDaemonUpdateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckDaemonUpdateRequest()..mergeFromBuffer(data, registry);
  factory CheckDaemonUpdateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckDaemonUpdateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckDaemonUpdateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckDaemonUpdateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'channel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckDaemonUpdateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckDaemonUpdateRequest copyWith(
          void Function(CheckDaemonUpdateRequest) updates) =>
      super.copyWith((message) => updates(message as CheckDaemonUpdateRequest))
          as CheckDaemonUpdateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckDaemonUpdateRequest() / CheckDaemonUpdateRequest.new instead')
  static CheckDaemonUpdateRequest create() => CheckDaemonUpdateRequest._();
  static $pb.GeneratedMessage $_createMessage() => CheckDaemonUpdateRequest._();
  @$core.override
  CheckDaemonUpdateRequest createEmptyInstance() =>
      CheckDaemonUpdateRequest._();
  @$core.pragma('dart2js:noInline')
  static CheckDaemonUpdateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckDaemonUpdateRequest>(
          CheckDaemonUpdateRequest.$_createMessage);
  static CheckDaemonUpdateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get channel => $_getSZ(0);
  @$pb.TagNumber(1)
  set channel($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChannel() => $_has(0);
  @$pb.TagNumber(1)
  void clearChannel() => $_clearField(1);
}

class CheckDaemonUpdateResponse extends $pb.GeneratedMessage {
  factory CheckDaemonUpdateResponse({
    $core.String? currentVersion,
    $core.String? latestVersion,
    $core.bool? hasUpdate,
    $core.bool? mandatory,
    $core.String? updateUrgency,
    $core.String? releaseNotes,
    $core.String? htmlUrl,
    $core.String? publishedAt,
    $core.String? daemonOs,
    $core.String? daemonArch,
    $core.String? channel,
    DaemonInstallKind? installKind,
    $core.bool? updatable,
    $core.String? updateBlockedReason,
    $core.bool? remoteUpdateAllowed,
    $core.int? activeTurnCount,
    $core.int? runningTaskCount,
    $core.int? minCoreProtocol,
  }) {
    final result = CheckDaemonUpdateResponse._();
    if (currentVersion != null) result.currentVersion = currentVersion;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (hasUpdate != null) result.hasUpdate = hasUpdate;
    if (mandatory != null) result.mandatory = mandatory;
    if (updateUrgency != null) result.updateUrgency = updateUrgency;
    if (releaseNotes != null) result.releaseNotes = releaseNotes;
    if (htmlUrl != null) result.htmlUrl = htmlUrl;
    if (publishedAt != null) result.publishedAt = publishedAt;
    if (daemonOs != null) result.daemonOs = daemonOs;
    if (daemonArch != null) result.daemonArch = daemonArch;
    if (channel != null) result.channel = channel;
    if (installKind != null) result.installKind = installKind;
    if (updatable != null) result.updatable = updatable;
    if (updateBlockedReason != null)
      result.updateBlockedReason = updateBlockedReason;
    if (remoteUpdateAllowed != null)
      result.remoteUpdateAllowed = remoteUpdateAllowed;
    if (activeTurnCount != null) result.activeTurnCount = activeTurnCount;
    if (runningTaskCount != null) result.runningTaskCount = runningTaskCount;
    if (minCoreProtocol != null) result.minCoreProtocol = minCoreProtocol;
    return result;
  }

  CheckDaemonUpdateResponse._();

  factory CheckDaemonUpdateResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckDaemonUpdateResponse()..mergeFromBuffer(data, registry);
  factory CheckDaemonUpdateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckDaemonUpdateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckDaemonUpdateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckDaemonUpdateResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'currentVersion')
    ..aOS(2, _omitFieldNames ? '' : 'latestVersion')
    ..aOB(3, _omitFieldNames ? '' : 'hasUpdate')
    ..aOB(4, _omitFieldNames ? '' : 'mandatory')
    ..aOS(5, _omitFieldNames ? '' : 'updateUrgency')
    ..aOS(6, _omitFieldNames ? '' : 'releaseNotes')
    ..aOS(7, _omitFieldNames ? '' : 'htmlUrl')
    ..aOS(8, _omitFieldNames ? '' : 'publishedAt')
    ..aOS(9, _omitFieldNames ? '' : 'daemonOs')
    ..aOS(10, _omitFieldNames ? '' : 'daemonArch')
    ..aOS(11, _omitFieldNames ? '' : 'channel')
    ..aE<DaemonInstallKind>(12, _omitFieldNames ? '' : 'installKind',
        enumValues: DaemonInstallKind.values)
    ..aOB(13, _omitFieldNames ? '' : 'updatable')
    ..aOS(14, _omitFieldNames ? '' : 'updateBlockedReason')
    ..aOB(15, _omitFieldNames ? '' : 'remoteUpdateAllowed')
    ..aI(16, _omitFieldNames ? '' : 'activeTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(17, _omitFieldNames ? '' : 'runningTaskCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(18, _omitFieldNames ? '' : 'minCoreProtocol',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckDaemonUpdateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckDaemonUpdateResponse copyWith(
          void Function(CheckDaemonUpdateResponse) updates) =>
      super.copyWith((message) => updates(message as CheckDaemonUpdateResponse))
          as CheckDaemonUpdateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckDaemonUpdateResponse() / CheckDaemonUpdateResponse.new instead')
  static CheckDaemonUpdateResponse create() => CheckDaemonUpdateResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CheckDaemonUpdateResponse._();
  @$core.override
  CheckDaemonUpdateResponse createEmptyInstance() =>
      CheckDaemonUpdateResponse._();
  @$core.pragma('dart2js:noInline')
  static CheckDaemonUpdateResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckDaemonUpdateResponse>(
          CheckDaemonUpdateResponse.$_createMessage);
  static CheckDaemonUpdateResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get currentVersion => $_getSZ(0);
  @$pb.TagNumber(1)
  set currentVersion($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get latestVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set latestVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasUpdate => $_getBF(2);
  @$pb.TagNumber(3)
  set hasUpdate($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasUpdate() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasUpdate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get mandatory => $_getBF(3);
  @$pb.TagNumber(4)
  set mandatory($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMandatory() => $_has(3);
  @$pb.TagNumber(4)
  void clearMandatory() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get updateUrgency => $_getSZ(4);
  @$pb.TagNumber(5)
  set updateUrgency($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdateUrgency() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdateUrgency() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get releaseNotes => $_getSZ(5);
  @$pb.TagNumber(6)
  set releaseNotes($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReleaseNotes() => $_has(5);
  @$pb.TagNumber(6)
  void clearReleaseNotes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get htmlUrl => $_getSZ(6);
  @$pb.TagNumber(7)
  set htmlUrl($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHtmlUrl() => $_has(6);
  @$pb.TagNumber(7)
  void clearHtmlUrl() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get publishedAt => $_getSZ(7);
  @$pb.TagNumber(8)
  set publishedAt($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPublishedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearPublishedAt() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get daemonOs => $_getSZ(8);
  @$pb.TagNumber(9)
  set daemonOs($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDaemonOs() => $_has(8);
  @$pb.TagNumber(9)
  void clearDaemonOs() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get daemonArch => $_getSZ(9);
  @$pb.TagNumber(10)
  set daemonArch($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDaemonArch() => $_has(9);
  @$pb.TagNumber(10)
  void clearDaemonArch() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get channel => $_getSZ(10);
  @$pb.TagNumber(11)
  set channel($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasChannel() => $_has(10);
  @$pb.TagNumber(11)
  void clearChannel() => $_clearField(11);

  @$pb.TagNumber(12)
  DaemonInstallKind get installKind => $_getN(11);
  @$pb.TagNumber(12)
  set installKind(DaemonInstallKind value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasInstallKind() => $_has(11);
  @$pb.TagNumber(12)
  void clearInstallKind() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get updatable => $_getBF(12);
  @$pb.TagNumber(13)
  set updatable($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasUpdatable() => $_has(12);
  @$pb.TagNumber(13)
  void clearUpdatable() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updateBlockedReason => $_getSZ(13);
  @$pb.TagNumber(14)
  set updateBlockedReason($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdateBlockedReason() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdateBlockedReason() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get remoteUpdateAllowed => $_getBF(14);
  @$pb.TagNumber(15)
  set remoteUpdateAllowed($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasRemoteUpdateAllowed() => $_has(14);
  @$pb.TagNumber(15)
  void clearRemoteUpdateAllowed() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get activeTurnCount => $_getIZ(15);
  @$pb.TagNumber(16)
  set activeTurnCount($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasActiveTurnCount() => $_has(15);
  @$pb.TagNumber(16)
  void clearActiveTurnCount() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get runningTaskCount => $_getIZ(16);
  @$pb.TagNumber(17)
  set runningTaskCount($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasRunningTaskCount() => $_has(16);
  @$pb.TagNumber(17)
  void clearRunningTaskCount() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.int get minCoreProtocol => $_getIZ(17);
  @$pb.TagNumber(18)
  set minCoreProtocol($core.int value) => $_setUnsignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasMinCoreProtocol() => $_has(17);
  @$pb.TagNumber(18)
  void clearMinCoreProtocol() => $_clearField(18);
}

class UpdateDaemonRequest extends $pb.GeneratedMessage {
  factory UpdateDaemonRequest({
    $core.String? channel,
    $core.bool? forceWhenBusy,
    $core.bool? restart,
  }) {
    final result = UpdateDaemonRequest._();
    if (channel != null) result.channel = channel;
    if (forceWhenBusy != null) result.forceWhenBusy = forceWhenBusy;
    if (restart != null) result.restart = restart;
    return result;
  }

  UpdateDaemonRequest._();

  factory UpdateDaemonRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDaemonRequest()..mergeFromBuffer(data, registry);
  factory UpdateDaemonRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDaemonRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDaemonRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateDaemonRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'channel')
    ..aOB(2, _omitFieldNames ? '' : 'forceWhenBusy')
    ..aOB(3, _omitFieldNames ? '' : 'restart')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDaemonRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDaemonRequest copyWith(void Function(UpdateDaemonRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateDaemonRequest))
          as UpdateDaemonRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use UpdateDaemonRequest() / UpdateDaemonRequest.new instead')
  static UpdateDaemonRequest create() => UpdateDaemonRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateDaemonRequest._();
  @$core.override
  UpdateDaemonRequest createEmptyInstance() => UpdateDaemonRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateDaemonRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDaemonRequest>(
          UpdateDaemonRequest.$_createMessage);
  static UpdateDaemonRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get channel => $_getSZ(0);
  @$pb.TagNumber(1)
  set channel($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChannel() => $_has(0);
  @$pb.TagNumber(1)
  void clearChannel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get forceWhenBusy => $_getBF(1);
  @$pb.TagNumber(2)
  set forceWhenBusy($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForceWhenBusy() => $_has(1);
  @$pb.TagNumber(2)
  void clearForceWhenBusy() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get restart => $_getBF(2);
  @$pb.TagNumber(3)
  set restart($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRestart() => $_has(2);
  @$pb.TagNumber(3)
  void clearRestart() => $_clearField(3);
}

class UpdateDaemonResponse extends $pb.GeneratedMessage {
  factory UpdateDaemonResponse({
    DaemonUpdateStage? stage,
    $core.int? progressPercent,
    $core.String? currentVersion,
    $core.String? targetVersion,
    $core.String? message,
    $core.int? activeTurnCount,
    $core.int? runningTaskCount,
    $core.bool? restartScheduled,
    $core.String? errorCode,
  }) {
    final result = UpdateDaemonResponse._();
    if (stage != null) result.stage = stage;
    if (progressPercent != null) result.progressPercent = progressPercent;
    if (currentVersion != null) result.currentVersion = currentVersion;
    if (targetVersion != null) result.targetVersion = targetVersion;
    if (message != null) result.message = message;
    if (activeTurnCount != null) result.activeTurnCount = activeTurnCount;
    if (runningTaskCount != null) result.runningTaskCount = runningTaskCount;
    if (restartScheduled != null) result.restartScheduled = restartScheduled;
    if (errorCode != null) result.errorCode = errorCode;
    return result;
  }

  UpdateDaemonResponse._();

  factory UpdateDaemonResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDaemonResponse()..mergeFromBuffer(data, registry);
  factory UpdateDaemonResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDaemonResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDaemonResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateDaemonResponse.$_createMessage)
    ..aE<DaemonUpdateStage>(1, _omitFieldNames ? '' : 'stage',
        enumValues: DaemonUpdateStage.values)
    ..aI(2, _omitFieldNames ? '' : 'progressPercent',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'currentVersion')
    ..aOS(4, _omitFieldNames ? '' : 'targetVersion')
    ..aOS(5, _omitFieldNames ? '' : 'message')
    ..aI(6, _omitFieldNames ? '' : 'activeTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'runningTaskCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(8, _omitFieldNames ? '' : 'restartScheduled')
    ..aOS(9, _omitFieldNames ? '' : 'errorCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDaemonResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDaemonResponse copyWith(void Function(UpdateDaemonResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateDaemonResponse))
          as UpdateDaemonResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateDaemonResponse() / UpdateDaemonResponse.new instead')
  static UpdateDaemonResponse create() => UpdateDaemonResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateDaemonResponse._();
  @$core.override
  UpdateDaemonResponse createEmptyInstance() => UpdateDaemonResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateDaemonResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDaemonResponse>(
          UpdateDaemonResponse.$_createMessage);
  static UpdateDaemonResponse? _defaultInstance;

  @$pb.TagNumber(1)
  DaemonUpdateStage get stage => $_getN(0);
  @$pb.TagNumber(1)
  set stage(DaemonUpdateStage value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStage() => $_has(0);
  @$pb.TagNumber(1)
  void clearStage() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get progressPercent => $_getIZ(1);
  @$pb.TagNumber(2)
  set progressPercent($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProgressPercent() => $_has(1);
  @$pb.TagNumber(2)
  void clearProgressPercent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get currentVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set currentVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrentVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrentVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get targetVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get message => $_getSZ(4);
  @$pb.TagNumber(5)
  set message($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearMessage() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get activeTurnCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set activeTurnCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveTurnCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveTurnCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get runningTaskCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set runningTaskCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRunningTaskCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearRunningTaskCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get restartScheduled => $_getBF(7);
  @$pb.TagNumber(8)
  set restartScheduled($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRestartScheduled() => $_has(7);
  @$pb.TagNumber(8)
  void clearRestartScheduled() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get errorCode => $_getSZ(8);
  @$pb.TagNumber(9)
  set errorCode($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasErrorCode() => $_has(8);
  @$pb.TagNumber(9)
  void clearErrorCode() => $_clearField(9);
}

class DirectEndpointInfo extends $pb.GeneratedMessage {
  factory DirectEndpointInfo({
    $core.String? kind,
    $core.String? addr,
  }) {
    final result = DirectEndpointInfo._();
    if (kind != null) result.kind = kind;
    if (addr != null) result.addr = addr;
    return result;
  }

  DirectEndpointInfo._();

  factory DirectEndpointInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointInfo()..mergeFromBuffer(data, registry);
  factory DirectEndpointInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectEndpointInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DirectEndpointInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'addr')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointInfo copyWith(void Function(DirectEndpointInfo) updates) =>
      super.copyWith((message) => updates(message as DirectEndpointInfo))
          as DirectEndpointInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DirectEndpointInfo() / DirectEndpointInfo.new instead')
  static DirectEndpointInfo create() => DirectEndpointInfo._();
  static $pb.GeneratedMessage $_createMessage() => DirectEndpointInfo._();
  @$core.override
  DirectEndpointInfo createEmptyInstance() => DirectEndpointInfo._();
  @$core.pragma('dart2js:noInline')
  static DirectEndpointInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DirectEndpointInfo>(
          DirectEndpointInfo.$_createMessage);
  static DirectEndpointInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get kind => $_getSZ(0);
  @$pb.TagNumber(1)
  set kind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get addr => $_getSZ(1);
  @$pb.TagNumber(2)
  set addr($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddr() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddr() => $_clearField(2);
}

class IssueDirectCredentialRequest extends $pb.GeneratedMessage {
  factory IssueDirectCredentialRequest({
    $core.String? clientId,
    $core.String? deviceName,
    $core.String? clientKind,
    $core.String? renewCredentialId,
  }) {
    final result = IssueDirectCredentialRequest._();
    if (clientId != null) result.clientId = clientId;
    if (deviceName != null) result.deviceName = deviceName;
    if (clientKind != null) result.clientKind = clientKind;
    if (renewCredentialId != null) result.renewCredentialId = renewCredentialId;
    return result;
  }

  IssueDirectCredentialRequest._();

  factory IssueDirectCredentialRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueDirectCredentialRequest()..mergeFromBuffer(data, registry);
  factory IssueDirectCredentialRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueDirectCredentialRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IssueDirectCredentialRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: IssueDirectCredentialRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'deviceName')
    ..aOS(3, _omitFieldNames ? '' : 'clientKind')
    ..aOS(4, _omitFieldNames ? '' : 'renewCredentialId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueDirectCredentialRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueDirectCredentialRequest copyWith(
          void Function(IssueDirectCredentialRequest) updates) =>
      super.copyWith(
              (message) => updates(message as IssueDirectCredentialRequest))
          as IssueDirectCredentialRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IssueDirectCredentialRequest() / IssueDirectCredentialRequest.new instead')
  static IssueDirectCredentialRequest create() =>
      IssueDirectCredentialRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      IssueDirectCredentialRequest._();
  @$core.override
  IssueDirectCredentialRequest createEmptyInstance() =>
      IssueDirectCredentialRequest._();
  @$core.pragma('dart2js:noInline')
  static IssueDirectCredentialRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IssueDirectCredentialRequest>(
          IssueDirectCredentialRequest.$_createMessage);
  static IssueDirectCredentialRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get deviceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set deviceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientKind => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientKind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get renewCredentialId => $_getSZ(3);
  @$pb.TagNumber(4)
  set renewCredentialId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRenewCredentialId() => $_has(3);
  @$pb.TagNumber(4)
  void clearRenewCredentialId() => $_clearField(4);
}

class IssueDirectCredentialResponse extends $pb.GeneratedMessage {
  factory IssueDirectCredentialResponse({
    $core.String? credentialId,
    $core.String? bearerToken,
    $core.String? tokenPrefix,
    $core.String? certSha256,
    $core.List<$core.int>? certSpkiDer,
    $core.Iterable<DirectEndpointInfo>? directEndpoints,
    $fixnum.Int64? expiresUnixMs,
  }) {
    final result = IssueDirectCredentialResponse._();
    if (credentialId != null) result.credentialId = credentialId;
    if (bearerToken != null) result.bearerToken = bearerToken;
    if (tokenPrefix != null) result.tokenPrefix = tokenPrefix;
    if (certSha256 != null) result.certSha256 = certSha256;
    if (certSpkiDer != null) result.certSpkiDer = certSpkiDer;
    if (directEndpoints != null) result.directEndpoints.addAll(directEndpoints);
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    return result;
  }

  IssueDirectCredentialResponse._();

  factory IssueDirectCredentialResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueDirectCredentialResponse()..mergeFromBuffer(data, registry);
  factory IssueDirectCredentialResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueDirectCredentialResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IssueDirectCredentialResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: IssueDirectCredentialResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'credentialId')
    ..aOS(2, _omitFieldNames ? '' : 'bearerToken')
    ..aOS(3, _omitFieldNames ? '' : 'tokenPrefix')
    ..aOS(4, _omitFieldNames ? '' : 'certSha256')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'certSpkiDer', $pb.PbFieldType.OY)
    ..pPM<DirectEndpointInfo>(6, _omitFieldNames ? '' : 'directEndpoints',
        subBuilder: DirectEndpointInfo.$_createMessage)
    ..aInt64(7, _omitFieldNames ? '' : 'expiresUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueDirectCredentialResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueDirectCredentialResponse copyWith(
          void Function(IssueDirectCredentialResponse) updates) =>
      super.copyWith(
              (message) => updates(message as IssueDirectCredentialResponse))
          as IssueDirectCredentialResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IssueDirectCredentialResponse() / IssueDirectCredentialResponse.new instead')
  static IssueDirectCredentialResponse create() =>
      IssueDirectCredentialResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      IssueDirectCredentialResponse._();
  @$core.override
  IssueDirectCredentialResponse createEmptyInstance() =>
      IssueDirectCredentialResponse._();
  @$core.pragma('dart2js:noInline')
  static IssueDirectCredentialResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IssueDirectCredentialResponse>(
          IssueDirectCredentialResponse.$_createMessage);
  static IssueDirectCredentialResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get credentialId => $_getSZ(0);
  @$pb.TagNumber(1)
  set credentialId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCredentialId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCredentialId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get bearerToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set bearerToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBearerToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearBearerToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get tokenPrefix => $_getSZ(2);
  @$pb.TagNumber(3)
  set tokenPrefix($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTokenPrefix() => $_has(2);
  @$pb.TagNumber(3)
  void clearTokenPrefix() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get certSha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set certSha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCertSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearCertSha256() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get certSpkiDer => $_getN(4);
  @$pb.TagNumber(5)
  set certSpkiDer($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCertSpkiDer() => $_has(4);
  @$pb.TagNumber(5)
  void clearCertSpkiDer() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<DirectEndpointInfo> get directEndpoints => $_getList(5);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expiresUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresUnixMs() => $_clearField(7);
}

class DirectCredentialSummary extends $pb.GeneratedMessage {
  factory DirectCredentialSummary({
    $core.String? credentialId,
    $core.String? clientId,
    $core.String? deviceName,
    $core.String? clientKind,
    $core.String? tokenPrefix,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? lastUsedUnixMs,
    $fixnum.Int64? expiresUnixMs,
  }) {
    final result = DirectCredentialSummary._();
    if (credentialId != null) result.credentialId = credentialId;
    if (clientId != null) result.clientId = clientId;
    if (deviceName != null) result.deviceName = deviceName;
    if (clientKind != null) result.clientKind = clientKind;
    if (tokenPrefix != null) result.tokenPrefix = tokenPrefix;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (lastUsedUnixMs != null) result.lastUsedUnixMs = lastUsedUnixMs;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    return result;
  }

  DirectCredentialSummary._();

  factory DirectCredentialSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectCredentialSummary()..mergeFromBuffer(data, registry);
  factory DirectCredentialSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectCredentialSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectCredentialSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DirectCredentialSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'credentialId')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceName')
    ..aOS(4, _omitFieldNames ? '' : 'clientKind')
    ..aOS(5, _omitFieldNames ? '' : 'tokenPrefix')
    ..aInt64(6, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(7, _omitFieldNames ? '' : 'lastUsedUnixMs')
    ..aInt64(8, _omitFieldNames ? '' : 'expiresUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectCredentialSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectCredentialSummary copyWith(
          void Function(DirectCredentialSummary) updates) =>
      super.copyWith((message) => updates(message as DirectCredentialSummary))
          as DirectCredentialSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DirectCredentialSummary() / DirectCredentialSummary.new instead')
  static DirectCredentialSummary create() => DirectCredentialSummary._();
  static $pb.GeneratedMessage $_createMessage() => DirectCredentialSummary._();
  @$core.override
  DirectCredentialSummary createEmptyInstance() => DirectCredentialSummary._();
  @$core.pragma('dart2js:noInline')
  static DirectCredentialSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DirectCredentialSummary>(
          DirectCredentialSummary.$_createMessage);
  static DirectCredentialSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get credentialId => $_getSZ(0);
  @$pb.TagNumber(1)
  set credentialId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCredentialId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCredentialId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get deviceName => $_getSZ(2);
  @$pb.TagNumber(3)
  set deviceName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get clientKind => $_getSZ(3);
  @$pb.TagNumber(4)
  set clientKind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClientKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearClientKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get tokenPrefix => $_getSZ(4);
  @$pb.TagNumber(5)
  set tokenPrefix($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTokenPrefix() => $_has(4);
  @$pb.TagNumber(5)
  void clearTokenPrefix() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastUsedUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastUsedUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastUsedUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastUsedUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get expiresUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExpiresUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpiresUnixMs() => $_clearField(8);
}

class ListDirectCredentialsRequest extends $pb.GeneratedMessage {
  factory ListDirectCredentialsRequest() => ListDirectCredentialsRequest._();

  ListDirectCredentialsRequest._();

  factory ListDirectCredentialsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectCredentialsRequest()..mergeFromBuffer(data, registry);
  factory ListDirectCredentialsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectCredentialsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDirectCredentialsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListDirectCredentialsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectCredentialsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectCredentialsRequest copyWith(
          void Function(ListDirectCredentialsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListDirectCredentialsRequest))
          as ListDirectCredentialsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDirectCredentialsRequest() / ListDirectCredentialsRequest.new instead')
  static ListDirectCredentialsRequest create() =>
      ListDirectCredentialsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListDirectCredentialsRequest._();
  @$core.override
  ListDirectCredentialsRequest createEmptyInstance() =>
      ListDirectCredentialsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListDirectCredentialsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDirectCredentialsRequest>(
          ListDirectCredentialsRequest.$_createMessage);
  static ListDirectCredentialsRequest? _defaultInstance;
}

class ListDirectCredentialsResponse extends $pb.GeneratedMessage {
  factory ListDirectCredentialsResponse({
    $core.Iterable<DirectCredentialSummary>? credentials,
  }) {
    final result = ListDirectCredentialsResponse._();
    if (credentials != null) result.credentials.addAll(credentials);
    return result;
  }

  ListDirectCredentialsResponse._();

  factory ListDirectCredentialsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectCredentialsResponse()..mergeFromBuffer(data, registry);
  factory ListDirectCredentialsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectCredentialsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDirectCredentialsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListDirectCredentialsResponse.$_createMessage)
    ..pPM<DirectCredentialSummary>(1, _omitFieldNames ? '' : 'credentials',
        subBuilder: DirectCredentialSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectCredentialsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectCredentialsResponse copyWith(
          void Function(ListDirectCredentialsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListDirectCredentialsResponse))
          as ListDirectCredentialsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDirectCredentialsResponse() / ListDirectCredentialsResponse.new instead')
  static ListDirectCredentialsResponse create() =>
      ListDirectCredentialsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListDirectCredentialsResponse._();
  @$core.override
  ListDirectCredentialsResponse createEmptyInstance() =>
      ListDirectCredentialsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListDirectCredentialsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDirectCredentialsResponse>(
          ListDirectCredentialsResponse.$_createMessage);
  static ListDirectCredentialsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DirectCredentialSummary> get credentials => $_getList(0);
}

class RevokeDirectCredentialRequest extends $pb.GeneratedMessage {
  factory RevokeDirectCredentialRequest({
    $core.String? credentialId,
  }) {
    final result = RevokeDirectCredentialRequest._();
    if (credentialId != null) result.credentialId = credentialId;
    return result;
  }

  RevokeDirectCredentialRequest._();

  factory RevokeDirectCredentialRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDirectCredentialRequest()..mergeFromBuffer(data, registry);
  factory RevokeDirectCredentialRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDirectCredentialRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDirectCredentialRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RevokeDirectCredentialRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'credentialId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDirectCredentialRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDirectCredentialRequest copyWith(
          void Function(RevokeDirectCredentialRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RevokeDirectCredentialRequest))
          as RevokeDirectCredentialRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeDirectCredentialRequest() / RevokeDirectCredentialRequest.new instead')
  static RevokeDirectCredentialRequest create() =>
      RevokeDirectCredentialRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RevokeDirectCredentialRequest._();
  @$core.override
  RevokeDirectCredentialRequest createEmptyInstance() =>
      RevokeDirectCredentialRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeDirectCredentialRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDirectCredentialRequest>(
          RevokeDirectCredentialRequest.$_createMessage);
  static RevokeDirectCredentialRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get credentialId => $_getSZ(0);
  @$pb.TagNumber(1)
  set credentialId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCredentialId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCredentialId() => $_clearField(1);
}

class RevokeDirectCredentialResponse extends $pb.GeneratedMessage {
  factory RevokeDirectCredentialResponse({
    $core.bool? revoked,
  }) {
    final result = RevokeDirectCredentialResponse._();
    if (revoked != null) result.revoked = revoked;
    return result;
  }

  RevokeDirectCredentialResponse._();

  factory RevokeDirectCredentialResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDirectCredentialResponse()..mergeFromBuffer(data, registry);
  factory RevokeDirectCredentialResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDirectCredentialResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDirectCredentialResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RevokeDirectCredentialResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'revoked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDirectCredentialResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDirectCredentialResponse copyWith(
          void Function(RevokeDirectCredentialResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RevokeDirectCredentialResponse))
          as RevokeDirectCredentialResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeDirectCredentialResponse() / RevokeDirectCredentialResponse.new instead')
  static RevokeDirectCredentialResponse create() =>
      RevokeDirectCredentialResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RevokeDirectCredentialResponse._();
  @$core.override
  RevokeDirectCredentialResponse createEmptyInstance() =>
      RevokeDirectCredentialResponse._();
  @$core.pragma('dart2js:noInline')
  static RevokeDirectCredentialResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDirectCredentialResponse>(
          RevokeDirectCredentialResponse.$_createMessage);
  static RevokeDirectCredentialResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get revoked => $_getBF(0);
  @$pb.TagNumber(1)
  set revoked($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRevoked() => $_has(0);
  @$pb.TagNumber(1)
  void clearRevoked() => $_clearField(1);
}

class CreateDirectPairLinkRequest extends $pb.GeneratedMessage {
  factory CreateDirectPairLinkRequest({
    $core.int? ttlSec,
  }) {
    final result = CreateDirectPairLinkRequest._();
    if (ttlSec != null) result.ttlSec = ttlSec;
    return result;
  }

  CreateDirectPairLinkRequest._();

  factory CreateDirectPairLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectPairLinkRequest()..mergeFromBuffer(data, registry);
  factory CreateDirectPairLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectPairLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDirectPairLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateDirectPairLinkRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'ttlSec', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectPairLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectPairLinkRequest copyWith(
          void Function(CreateDirectPairLinkRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CreateDirectPairLinkRequest))
          as CreateDirectPairLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDirectPairLinkRequest() / CreateDirectPairLinkRequest.new instead')
  static CreateDirectPairLinkRequest create() =>
      CreateDirectPairLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateDirectPairLinkRequest._();
  @$core.override
  CreateDirectPairLinkRequest createEmptyInstance() =>
      CreateDirectPairLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateDirectPairLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDirectPairLinkRequest>(
          CreateDirectPairLinkRequest.$_createMessage);
  static CreateDirectPairLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get ttlSec => $_getIZ(0);
  @$pb.TagNumber(1)
  set ttlSec($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTtlSec() => $_has(0);
  @$pb.TagNumber(1)
  void clearTtlSec() => $_clearField(1);
}

class CreateDirectPairLinkResponse extends $pb.GeneratedMessage {
  factory CreateDirectPairLinkResponse({
    $core.String? pairUri,
    $fixnum.Int64? expiresUnixMs,
    $core.String? certSha256,
    $core.Iterable<DirectEndpointInfo>? directEndpoints,
  }) {
    final result = CreateDirectPairLinkResponse._();
    if (pairUri != null) result.pairUri = pairUri;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    if (certSha256 != null) result.certSha256 = certSha256;
    if (directEndpoints != null) result.directEndpoints.addAll(directEndpoints);
    return result;
  }

  CreateDirectPairLinkResponse._();

  factory CreateDirectPairLinkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectPairLinkResponse()..mergeFromBuffer(data, registry);
  factory CreateDirectPairLinkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectPairLinkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDirectPairLinkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateDirectPairLinkResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pairUri')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresUnixMs')
    ..aOS(3, _omitFieldNames ? '' : 'certSha256')
    ..pPM<DirectEndpointInfo>(4, _omitFieldNames ? '' : 'directEndpoints',
        subBuilder: DirectEndpointInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectPairLinkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectPairLinkResponse copyWith(
          void Function(CreateDirectPairLinkResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateDirectPairLinkResponse))
          as CreateDirectPairLinkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDirectPairLinkResponse() / CreateDirectPairLinkResponse.new instead')
  static CreateDirectPairLinkResponse create() =>
      CreateDirectPairLinkResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateDirectPairLinkResponse._();
  @$core.override
  CreateDirectPairLinkResponse createEmptyInstance() =>
      CreateDirectPairLinkResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateDirectPairLinkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDirectPairLinkResponse>(
          CreateDirectPairLinkResponse.$_createMessage);
  static CreateDirectPairLinkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pairUri => $_getSZ(0);
  @$pb.TagNumber(1)
  set pairUri($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPairUri() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairUri() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpiresUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get certSha256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set certSha256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCertSha256() => $_has(2);
  @$pb.TagNumber(3)
  void clearCertSha256() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<DirectEndpointInfo> get directEndpoints => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
