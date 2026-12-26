// This is a generated file - do not edit.
//
// Generated from verdor/hub/v1/hub.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'hub.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'hub.pbenum.dart';

class GetServerPolicyRequest extends $pb.GeneratedMessage {
  factory GetServerPolicyRequest() => GetServerPolicyRequest._();

  GetServerPolicyRequest._();

  factory GetServerPolicyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetServerPolicyRequest()..mergeFromBuffer(data, registry);
  factory GetServerPolicyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetServerPolicyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetServerPolicyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: GetServerPolicyRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServerPolicyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServerPolicyRequest copyWith(
          void Function(GetServerPolicyRequest) updates) =>
      super.copyWith((message) => updates(message as GetServerPolicyRequest))
          as GetServerPolicyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetServerPolicyRequest() / GetServerPolicyRequest.new instead')
  static GetServerPolicyRequest create() => GetServerPolicyRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetServerPolicyRequest._();
  @$core.override
  GetServerPolicyRequest createEmptyInstance() => GetServerPolicyRequest._();
  @$core.pragma('dart2js:noInline')
  static GetServerPolicyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetServerPolicyRequest>(
          GetServerPolicyRequest.$_createMessage);
  static GetServerPolicyRequest? _defaultInstance;
}

class GetServerPolicyResponse extends $pb.GeneratedMessage {
  factory GetServerPolicyResponse({
    RegistrationMode? registrationMode,
    $core.bool? ownerInitialized,
    $core.String? hubVersion,
    MfaPolicy? mfaPolicy,
    $core.bool? passkeyEnabled,
    $core.String? webauthnRpId,
  }) {
    final result = GetServerPolicyResponse._();
    if (registrationMode != null) result.registrationMode = registrationMode;
    if (ownerInitialized != null) result.ownerInitialized = ownerInitialized;
    if (hubVersion != null) result.hubVersion = hubVersion;
    if (mfaPolicy != null) result.mfaPolicy = mfaPolicy;
    if (passkeyEnabled != null) result.passkeyEnabled = passkeyEnabled;
    if (webauthnRpId != null) result.webauthnRpId = webauthnRpId;
    return result;
  }

  GetServerPolicyResponse._();

  factory GetServerPolicyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetServerPolicyResponse()..mergeFromBuffer(data, registry);
  factory GetServerPolicyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetServerPolicyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetServerPolicyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: GetServerPolicyResponse.$_createMessage)
    ..aE<RegistrationMode>(1, _omitFieldNames ? '' : 'registrationMode',
        enumValues: RegistrationMode.values)
    ..aOB(2, _omitFieldNames ? '' : 'ownerInitialized')
    ..aOS(3, _omitFieldNames ? '' : 'hubVersion')
    ..aE<MfaPolicy>(4, _omitFieldNames ? '' : 'mfaPolicy',
        enumValues: MfaPolicy.values)
    ..aOB(5, _omitFieldNames ? '' : 'passkeyEnabled')
    ..aOS(6, _omitFieldNames ? '' : 'webauthnRpId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServerPolicyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServerPolicyResponse copyWith(
          void Function(GetServerPolicyResponse) updates) =>
      super.copyWith((message) => updates(message as GetServerPolicyResponse))
          as GetServerPolicyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetServerPolicyResponse() / GetServerPolicyResponse.new instead')
  static GetServerPolicyResponse create() => GetServerPolicyResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetServerPolicyResponse._();
  @$core.override
  GetServerPolicyResponse createEmptyInstance() => GetServerPolicyResponse._();
  @$core.pragma('dart2js:noInline')
  static GetServerPolicyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetServerPolicyResponse>(
          GetServerPolicyResponse.$_createMessage);
  static GetServerPolicyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RegistrationMode get registrationMode => $_getN(0);
  @$pb.TagNumber(1)
  set registrationMode(RegistrationMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRegistrationMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearRegistrationMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ownerInitialized => $_getBF(1);
  @$pb.TagNumber(2)
  set ownerInitialized($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOwnerInitialized() => $_has(1);
  @$pb.TagNumber(2)
  void clearOwnerInitialized() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get hubVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set hubVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHubVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearHubVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  MfaPolicy get mfaPolicy => $_getN(3);
  @$pb.TagNumber(4)
  set mfaPolicy(MfaPolicy value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMfaPolicy() => $_has(3);
  @$pb.TagNumber(4)
  void clearMfaPolicy() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get passkeyEnabled => $_getBF(4);
  @$pb.TagNumber(5)
  set passkeyEnabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPasskeyEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearPasskeyEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get webauthnRpId => $_getSZ(5);
  @$pb.TagNumber(6)
  set webauthnRpId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWebauthnRpId() => $_has(5);
  @$pb.TagNumber(6)
  void clearWebauthnRpId() => $_clearField(6);
}

class RegisterRequest extends $pb.GeneratedMessage {
  factory RegisterRequest({
    $core.String? username,
    $core.String? password,
  }) {
    final result = RegisterRequest._();
    if (username != null) result.username = username;
    if (password != null) result.password = password;
    return result;
  }

  RegisterRequest._();

  factory RegisterRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRequest()..mergeFromBuffer(data, registry);
  factory RegisterRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RegisterRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'username')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRequest copyWith(void Function(RegisterRequest) updates) =>
      super.copyWith((message) => updates(message as RegisterRequest))
          as RegisterRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RegisterRequest() / RegisterRequest.new instead')
  static RegisterRequest create() => RegisterRequest._();
  static $pb.GeneratedMessage $_createMessage() => RegisterRequest._();
  @$core.override
  RegisterRequest createEmptyInstance() => RegisterRequest._();
  @$core.pragma('dart2js:noInline')
  static RegisterRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegisterRequest>(
          RegisterRequest.$_createMessage);
  static RegisterRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get username => $_getSZ(0);
  @$pb.TagNumber(1)
  set username($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUsername() => $_has(0);
  @$pb.TagNumber(1)
  void clearUsername() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);
}

class LoginRequest extends $pb.GeneratedMessage {
  factory LoginRequest({
    $core.String? username,
    $core.String? password,
  }) {
    final result = LoginRequest._();
    if (username != null) result.username = username;
    if (password != null) result.password = password;
    return result;
  }

  LoginRequest._();

  factory LoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginRequest()..mergeFromBuffer(data, registry);
  factory LoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: LoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'username')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginRequest copyWith(void Function(LoginRequest) updates) =>
      super.copyWith((message) => updates(message as LoginRequest))
          as LoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginRequest() / LoginRequest.new instead')
  static LoginRequest create() => LoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => LoginRequest._();
  @$core.override
  LoginRequest createEmptyInstance() => LoginRequest._();
  @$core.pragma('dart2js:noInline')
  static LoginRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginRequest>(
          LoginRequest.$_createMessage);
  static LoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get username => $_getSZ(0);
  @$pb.TagNumber(1)
  set username($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUsername() => $_has(0);
  @$pb.TagNumber(1)
  void clearUsername() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);
}

class RefreshTokenRequest extends $pb.GeneratedMessage {
  factory RefreshTokenRequest({
    $core.String? refreshToken,
  }) {
    final result = RefreshTokenRequest._();
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  RefreshTokenRequest._();

  factory RefreshTokenRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenRequest()..mergeFromBuffer(data, registry);
  factory RefreshTokenRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshTokenRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RefreshTokenRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenRequest copyWith(void Function(RefreshTokenRequest) updates) =>
      super.copyWith((message) => updates(message as RefreshTokenRequest))
          as RefreshTokenRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RefreshTokenRequest() / RefreshTokenRequest.new instead')
  static RefreshTokenRequest create() => RefreshTokenRequest._();
  static $pb.GeneratedMessage $_createMessage() => RefreshTokenRequest._();
  @$core.override
  RefreshTokenRequest createEmptyInstance() => RefreshTokenRequest._();
  @$core.pragma('dart2js:noInline')
  static RefreshTokenRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshTokenRequest>(
          RefreshTokenRequest.$_createMessage);
  static RefreshTokenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get refreshToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set refreshToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefreshToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshToken() => $_clearField(1);
}

class LogoutRequest extends $pb.GeneratedMessage {
  factory LogoutRequest({
    $core.String? refreshToken,
  }) {
    final result = LogoutRequest._();
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  LogoutRequest._();

  factory LogoutRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromBuffer(data, registry);
  factory LogoutRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: LogoutRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest copyWith(void Function(LogoutRequest) updates) =>
      super.copyWith((message) => updates(message as LogoutRequest))
          as LogoutRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutRequest() / LogoutRequest.new instead')
  static LogoutRequest create() => LogoutRequest._();
  static $pb.GeneratedMessage $_createMessage() => LogoutRequest._();
  @$core.override
  LogoutRequest createEmptyInstance() => LogoutRequest._();
  @$core.pragma('dart2js:noInline')
  static LogoutRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutRequest>(
          LogoutRequest.$_createMessage);
  static LogoutRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get refreshToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set refreshToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefreshToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshToken() => $_clearField(1);
}

class LogoutResponse extends $pb.GeneratedMessage {
  factory LogoutResponse() => LogoutResponse._();

  LogoutResponse._();

  factory LogoutResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromBuffer(data, registry);
  factory LogoutResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: LogoutResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse copyWith(void Function(LogoutResponse) updates) =>
      super.copyWith((message) => updates(message as LogoutResponse))
          as LogoutResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutResponse() / LogoutResponse.new instead')
  static LogoutResponse create() => LogoutResponse._();
  static $pb.GeneratedMessage $_createMessage() => LogoutResponse._();
  @$core.override
  LogoutResponse createEmptyInstance() => LogoutResponse._();
  @$core.pragma('dart2js:noInline')
  static LogoutResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutResponse>(
          LogoutResponse.$_createMessage);
  static LogoutResponse? _defaultInstance;
}

class ChangePasswordRequest extends $pb.GeneratedMessage {
  factory ChangePasswordRequest({
    $core.String? currentPassword,
    $core.String? newPassword,
  }) {
    final result = ChangePasswordRequest._();
    if (currentPassword != null) result.currentPassword = currentPassword;
    if (newPassword != null) result.newPassword = newPassword;
    return result;
  }

  ChangePasswordRequest._();

  factory ChangePasswordRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangePasswordRequest()..mergeFromBuffer(data, registry);
  factory ChangePasswordRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangePasswordRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChangePasswordRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ChangePasswordRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'currentPassword')
    ..aOS(2, _omitFieldNames ? '' : 'newPassword')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangePasswordRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangePasswordRequest copyWith(
          void Function(ChangePasswordRequest) updates) =>
      super.copyWith((message) => updates(message as ChangePasswordRequest))
          as ChangePasswordRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ChangePasswordRequest() / ChangePasswordRequest.new instead')
  static ChangePasswordRequest create() => ChangePasswordRequest._();
  static $pb.GeneratedMessage $_createMessage() => ChangePasswordRequest._();
  @$core.override
  ChangePasswordRequest createEmptyInstance() => ChangePasswordRequest._();
  @$core.pragma('dart2js:noInline')
  static ChangePasswordRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChangePasswordRequest>(
          ChangePasswordRequest.$_createMessage);
  static ChangePasswordRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get currentPassword => $_getSZ(0);
  @$pb.TagNumber(1)
  set currentPassword($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentPassword() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentPassword() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get newPassword => $_getSZ(1);
  @$pb.TagNumber(2)
  set newPassword($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNewPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewPassword() => $_clearField(2);
}

class ChangePasswordResponse extends $pb.GeneratedMessage {
  factory ChangePasswordResponse() => ChangePasswordResponse._();

  ChangePasswordResponse._();

  factory ChangePasswordResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangePasswordResponse()..mergeFromBuffer(data, registry);
  factory ChangePasswordResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangePasswordResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChangePasswordResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ChangePasswordResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangePasswordResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangePasswordResponse copyWith(
          void Function(ChangePasswordResponse) updates) =>
      super.copyWith((message) => updates(message as ChangePasswordResponse))
          as ChangePasswordResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ChangePasswordResponse() / ChangePasswordResponse.new instead')
  static ChangePasswordResponse create() => ChangePasswordResponse._();
  static $pb.GeneratedMessage $_createMessage() => ChangePasswordResponse._();
  @$core.override
  ChangePasswordResponse createEmptyInstance() => ChangePasswordResponse._();
  @$core.pragma('dart2js:noInline')
  static ChangePasswordResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChangePasswordResponse>(
          ChangePasswordResponse.$_createMessage);
  static ChangePasswordResponse? _defaultInstance;
}

class UserProfile extends $pb.GeneratedMessage {
  factory UserProfile({
    $core.String? userId,
    $core.String? username,
    $core.String? role,
  }) {
    final result = UserProfile._();
    if (userId != null) result.userId = userId;
    if (username != null) result.username = username;
    if (role != null) result.role = role;
    return result;
  }

  UserProfile._();

  factory UserProfile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserProfile()..mergeFromBuffer(data, registry);
  factory UserProfile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserProfile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserProfile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: UserProfile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'role')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserProfile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserProfile copyWith(void Function(UserProfile) updates) =>
      super.copyWith((message) => updates(message as UserProfile))
          as UserProfile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserProfile() / UserProfile.new instead')
  static UserProfile create() => UserProfile._();
  static $pb.GeneratedMessage $_createMessage() => UserProfile._();
  @$core.override
  UserProfile createEmptyInstance() => UserProfile._();
  @$core.pragma('dart2js:noInline')
  static UserProfile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserProfile>(
          UserProfile.$_createMessage);
  static UserProfile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get role => $_getSZ(2);
  @$pb.TagNumber(3)
  set role($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);
}

class AuthTokens extends $pb.GeneratedMessage {
  factory AuthTokens({
    $core.String? accessToken,
    $fixnum.Int64? accessExpiresMs,
    $core.String? refreshToken,
    $fixnum.Int64? refreshExpiresMs,
    UserProfile? user,
  }) {
    final result = AuthTokens._();
    if (accessToken != null) result.accessToken = accessToken;
    if (accessExpiresMs != null) result.accessExpiresMs = accessExpiresMs;
    if (refreshToken != null) result.refreshToken = refreshToken;
    if (refreshExpiresMs != null) result.refreshExpiresMs = refreshExpiresMs;
    if (user != null) result.user = user;
    return result;
  }

  AuthTokens._();

  factory AuthTokens.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuthTokens()..mergeFromBuffer(data, registry);
  factory AuthTokens.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuthTokens()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AuthTokens',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: AuthTokens.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'accessToken')
    ..aInt64(2, _omitFieldNames ? '' : 'accessExpiresMs')
    ..aOS(3, _omitFieldNames ? '' : 'refreshToken')
    ..aInt64(4, _omitFieldNames ? '' : 'refreshExpiresMs')
    ..aOM<UserProfile>(5, _omitFieldNames ? '' : 'user',
        subBuilder: UserProfile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuthTokens clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuthTokens copyWith(void Function(AuthTokens) updates) =>
      super.copyWith((message) => updates(message as AuthTokens)) as AuthTokens;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AuthTokens() / AuthTokens.new instead')
  static AuthTokens create() => AuthTokens._();
  static $pb.GeneratedMessage $_createMessage() => AuthTokens._();
  @$core.override
  AuthTokens createEmptyInstance() => AuthTokens._();
  @$core.pragma('dart2js:noInline')
  static AuthTokens getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AuthTokens>(AuthTokens.$_createMessage);
  static AuthTokens? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accessToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set accessToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccessToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccessToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get accessExpiresMs => $_getI64(1);
  @$pb.TagNumber(2)
  set accessExpiresMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccessExpiresMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccessExpiresMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get refreshToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set refreshToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRefreshToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearRefreshToken() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get refreshExpiresMs => $_getI64(3);
  @$pb.TagNumber(4)
  set refreshExpiresMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRefreshExpiresMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearRefreshExpiresMs() => $_clearField(4);

  @$pb.TagNumber(5)
  UserProfile get user => $_getN(4);
  @$pb.TagNumber(5)
  set user(UserProfile value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUser() => $_has(4);
  @$pb.TagNumber(5)
  void clearUser() => $_clearField(5);
  @$pb.TagNumber(5)
  UserProfile ensureUser() => $_ensure(4);
}

class RegisterResponse extends $pb.GeneratedMessage {
  factory RegisterResponse({
    AuthTokens? tokens,
  }) {
    final result = RegisterResponse._();
    if (tokens != null) result.tokens = tokens;
    return result;
  }

  RegisterResponse._();

  factory RegisterResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterResponse()..mergeFromBuffer(data, registry);
  factory RegisterResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RegisterResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterResponse copyWith(void Function(RegisterResponse) updates) =>
      super.copyWith((message) => updates(message as RegisterResponse))
          as RegisterResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RegisterResponse() / RegisterResponse.new instead')
  static RegisterResponse create() => RegisterResponse._();
  static $pb.GeneratedMessage $_createMessage() => RegisterResponse._();
  @$core.override
  RegisterResponse createEmptyInstance() => RegisterResponse._();
  @$core.pragma('dart2js:noInline')
  static RegisterResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegisterResponse>(
          RegisterResponse.$_createMessage);
  static RegisterResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);
}

class LoginResponse extends $pb.GeneratedMessage {
  factory LoginResponse({
    AuthTokens? tokens,
    $core.bool? mfaRequired,
    $core.bool? mfaSetupRequired,
    $core.String? mfaToken,
    $fixnum.Int64? mfaExpiresMs,
    $core.Iterable<MfaMethod>? availableMethods,
  }) {
    final result = LoginResponse._();
    if (tokens != null) result.tokens = tokens;
    if (mfaRequired != null) result.mfaRequired = mfaRequired;
    if (mfaSetupRequired != null) result.mfaSetupRequired = mfaSetupRequired;
    if (mfaToken != null) result.mfaToken = mfaToken;
    if (mfaExpiresMs != null) result.mfaExpiresMs = mfaExpiresMs;
    if (availableMethods != null)
      result.availableMethods.addAll(availableMethods);
    return result;
  }

  LoginResponse._();

  factory LoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginResponse()..mergeFromBuffer(data, registry);
  factory LoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: LoginResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'mfaRequired')
    ..aOB(3, _omitFieldNames ? '' : 'mfaSetupRequired')
    ..aOS(4, _omitFieldNames ? '' : 'mfaToken')
    ..aInt64(5, _omitFieldNames ? '' : 'mfaExpiresMs')
    ..pc<MfaMethod>(
        6, _omitFieldNames ? '' : 'availableMethods', $pb.PbFieldType.KE,
        valueOf: MfaMethod.valueOf,
        enumValues: MfaMethod.values,
        defaultEnumValue: MfaMethod.MFA_METHOD_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginResponse copyWith(void Function(LoginResponse) updates) =>
      super.copyWith((message) => updates(message as LoginResponse))
          as LoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginResponse() / LoginResponse.new instead')
  static LoginResponse create() => LoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => LoginResponse._();
  @$core.override
  LoginResponse createEmptyInstance() => LoginResponse._();
  @$core.pragma('dart2js:noInline')
  static LoginResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginResponse>(
          LoginResponse.$_createMessage);
  static LoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get mfaRequired => $_getBF(1);
  @$pb.TagNumber(2)
  set mfaRequired($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMfaRequired() => $_has(1);
  @$pb.TagNumber(2)
  void clearMfaRequired() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get mfaSetupRequired => $_getBF(2);
  @$pb.TagNumber(3)
  set mfaSetupRequired($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMfaSetupRequired() => $_has(2);
  @$pb.TagNumber(3)
  void clearMfaSetupRequired() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mfaToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set mfaToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMfaToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearMfaToken() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get mfaExpiresMs => $_getI64(4);
  @$pb.TagNumber(5)
  set mfaExpiresMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMfaExpiresMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearMfaExpiresMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<MfaMethod> get availableMethods => $_getList(5);
}

class RefreshTokenResponse extends $pb.GeneratedMessage {
  factory RefreshTokenResponse({
    AuthTokens? tokens,
  }) {
    final result = RefreshTokenResponse._();
    if (tokens != null) result.tokens = tokens;
    return result;
  }

  RefreshTokenResponse._();

  factory RefreshTokenResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenResponse()..mergeFromBuffer(data, registry);
  factory RefreshTokenResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshTokenResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RefreshTokenResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenResponse copyWith(void Function(RefreshTokenResponse) updates) =>
      super.copyWith((message) => updates(message as RefreshTokenResponse))
          as RefreshTokenResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshTokenResponse() / RefreshTokenResponse.new instead')
  static RefreshTokenResponse create() => RefreshTokenResponse._();
  static $pb.GeneratedMessage $_createMessage() => RefreshTokenResponse._();
  @$core.override
  RefreshTokenResponse createEmptyInstance() => RefreshTokenResponse._();
  @$core.pragma('dart2js:noInline')
  static RefreshTokenResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshTokenResponse>(
          RefreshTokenResponse.$_createMessage);
  static RefreshTokenResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);
}

class PasskeyInfo extends $pb.GeneratedMessage {
  factory PasskeyInfo({
    $core.String? passkeyId,
    $core.String? label,
    $fixnum.Int64? createdAtMs,
    $fixnum.Int64? lastUsedAtMs,
  }) {
    final result = PasskeyInfo._();
    if (passkeyId != null) result.passkeyId = passkeyId;
    if (label != null) result.label = label;
    if (createdAtMs != null) result.createdAtMs = createdAtMs;
    if (lastUsedAtMs != null) result.lastUsedAtMs = lastUsedAtMs;
    return result;
  }

  PasskeyInfo._();

  factory PasskeyInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PasskeyInfo()..mergeFromBuffer(data, registry);
  factory PasskeyInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PasskeyInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PasskeyInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: PasskeyInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'passkeyId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aInt64(3, _omitFieldNames ? '' : 'createdAtMs')
    ..aInt64(4, _omitFieldNames ? '' : 'lastUsedAtMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PasskeyInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PasskeyInfo copyWith(void Function(PasskeyInfo) updates) =>
      super.copyWith((message) => updates(message as PasskeyInfo))
          as PasskeyInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PasskeyInfo() / PasskeyInfo.new instead')
  static PasskeyInfo create() => PasskeyInfo._();
  static $pb.GeneratedMessage $_createMessage() => PasskeyInfo._();
  @$core.override
  PasskeyInfo createEmptyInstance() => PasskeyInfo._();
  @$core.pragma('dart2js:noInline')
  static PasskeyInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PasskeyInfo>(
          PasskeyInfo.$_createMessage);
  static PasskeyInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get passkeyId => $_getSZ(0);
  @$pb.TagNumber(1)
  set passkeyId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPasskeyId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPasskeyId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createdAtMs => $_getI64(2);
  @$pb.TagNumber(3)
  set createdAtMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatedAtMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedAtMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get lastUsedAtMs => $_getI64(3);
  @$pb.TagNumber(4)
  set lastUsedAtMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLastUsedAtMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastUsedAtMs() => $_clearField(4);
}

class GetMfaStatusRequest extends $pb.GeneratedMessage {
  factory GetMfaStatusRequest() => GetMfaStatusRequest._();

  GetMfaStatusRequest._();

  factory GetMfaStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMfaStatusRequest()..mergeFromBuffer(data, registry);
  factory GetMfaStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMfaStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMfaStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: GetMfaStatusRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMfaStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMfaStatusRequest copyWith(void Function(GetMfaStatusRequest) updates) =>
      super.copyWith((message) => updates(message as GetMfaStatusRequest))
          as GetMfaStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetMfaStatusRequest() / GetMfaStatusRequest.new instead')
  static GetMfaStatusRequest create() => GetMfaStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetMfaStatusRequest._();
  @$core.override
  GetMfaStatusRequest createEmptyInstance() => GetMfaStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetMfaStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMfaStatusRequest>(
          GetMfaStatusRequest.$_createMessage);
  static GetMfaStatusRequest? _defaultInstance;
}

class GetMfaStatusResponse extends $pb.GeneratedMessage {
  factory GetMfaStatusResponse({
    MfaPolicy? mfaPolicy,
    $core.bool? totpEnabled,
    $core.bool? passkeyEnabled,
    $core.Iterable<PasskeyInfo>? passkeys,
    $core.int? recoveryCodesRemaining,
    $core.Iterable<MfaMethod>? availableMethods,
  }) {
    final result = GetMfaStatusResponse._();
    if (mfaPolicy != null) result.mfaPolicy = mfaPolicy;
    if (totpEnabled != null) result.totpEnabled = totpEnabled;
    if (passkeyEnabled != null) result.passkeyEnabled = passkeyEnabled;
    if (passkeys != null) result.passkeys.addAll(passkeys);
    if (recoveryCodesRemaining != null)
      result.recoveryCodesRemaining = recoveryCodesRemaining;
    if (availableMethods != null)
      result.availableMethods.addAll(availableMethods);
    return result;
  }

  GetMfaStatusResponse._();

  factory GetMfaStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMfaStatusResponse()..mergeFromBuffer(data, registry);
  factory GetMfaStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMfaStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMfaStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: GetMfaStatusResponse.$_createMessage)
    ..aE<MfaPolicy>(1, _omitFieldNames ? '' : 'mfaPolicy',
        enumValues: MfaPolicy.values)
    ..aOB(2, _omitFieldNames ? '' : 'totpEnabled')
    ..aOB(3, _omitFieldNames ? '' : 'passkeyEnabled')
    ..pPM<PasskeyInfo>(4, _omitFieldNames ? '' : 'passkeys',
        subBuilder: PasskeyInfo.$_createMessage)
    ..aI(5, _omitFieldNames ? '' : 'recoveryCodesRemaining')
    ..pc<MfaMethod>(
        6, _omitFieldNames ? '' : 'availableMethods', $pb.PbFieldType.KE,
        valueOf: MfaMethod.valueOf,
        enumValues: MfaMethod.values,
        defaultEnumValue: MfaMethod.MFA_METHOD_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMfaStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMfaStatusResponse copyWith(void Function(GetMfaStatusResponse) updates) =>
      super.copyWith((message) => updates(message as GetMfaStatusResponse))
          as GetMfaStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetMfaStatusResponse() / GetMfaStatusResponse.new instead')
  static GetMfaStatusResponse create() => GetMfaStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetMfaStatusResponse._();
  @$core.override
  GetMfaStatusResponse createEmptyInstance() => GetMfaStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetMfaStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMfaStatusResponse>(
          GetMfaStatusResponse.$_createMessage);
  static GetMfaStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  MfaPolicy get mfaPolicy => $_getN(0);
  @$pb.TagNumber(1)
  set mfaPolicy(MfaPolicy value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMfaPolicy() => $_has(0);
  @$pb.TagNumber(1)
  void clearMfaPolicy() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get totpEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set totpEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotpEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotpEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get passkeyEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set passkeyEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPasskeyEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearPasskeyEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<PasskeyInfo> get passkeys => $_getList(3);

  @$pb.TagNumber(5)
  $core.int get recoveryCodesRemaining => $_getIZ(4);
  @$pb.TagNumber(5)
  set recoveryCodesRemaining($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRecoveryCodesRemaining() => $_has(4);
  @$pb.TagNumber(5)
  void clearRecoveryCodesRemaining() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<MfaMethod> get availableMethods => $_getList(5);
}

class BeginTotpEnrollRequest extends $pb.GeneratedMessage {
  factory BeginTotpEnrollRequest() => BeginTotpEnrollRequest._();

  BeginTotpEnrollRequest._();

  factory BeginTotpEnrollRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginTotpEnrollRequest()..mergeFromBuffer(data, registry);
  factory BeginTotpEnrollRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginTotpEnrollRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginTotpEnrollRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginTotpEnrollRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginTotpEnrollRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginTotpEnrollRequest copyWith(
          void Function(BeginTotpEnrollRequest) updates) =>
      super.copyWith((message) => updates(message as BeginTotpEnrollRequest))
          as BeginTotpEnrollRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginTotpEnrollRequest() / BeginTotpEnrollRequest.new instead')
  static BeginTotpEnrollRequest create() => BeginTotpEnrollRequest._();
  static $pb.GeneratedMessage $_createMessage() => BeginTotpEnrollRequest._();
  @$core.override
  BeginTotpEnrollRequest createEmptyInstance() => BeginTotpEnrollRequest._();
  @$core.pragma('dart2js:noInline')
  static BeginTotpEnrollRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginTotpEnrollRequest>(
          BeginTotpEnrollRequest.$_createMessage);
  static BeginTotpEnrollRequest? _defaultInstance;
}

class BeginTotpEnrollResponse extends $pb.GeneratedMessage {
  factory BeginTotpEnrollResponse({
    $core.String? secretBase32,
    $core.String? otpauthUri,
    $core.String? issuer,
    $core.String? accountName,
  }) {
    final result = BeginTotpEnrollResponse._();
    if (secretBase32 != null) result.secretBase32 = secretBase32;
    if (otpauthUri != null) result.otpauthUri = otpauthUri;
    if (issuer != null) result.issuer = issuer;
    if (accountName != null) result.accountName = accountName;
    return result;
  }

  BeginTotpEnrollResponse._();

  factory BeginTotpEnrollResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginTotpEnrollResponse()..mergeFromBuffer(data, registry);
  factory BeginTotpEnrollResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginTotpEnrollResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginTotpEnrollResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginTotpEnrollResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'secretBase32')
    ..aOS(2, _omitFieldNames ? '' : 'otpauthUri')
    ..aOS(3, _omitFieldNames ? '' : 'issuer')
    ..aOS(4, _omitFieldNames ? '' : 'accountName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginTotpEnrollResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginTotpEnrollResponse copyWith(
          void Function(BeginTotpEnrollResponse) updates) =>
      super.copyWith((message) => updates(message as BeginTotpEnrollResponse))
          as BeginTotpEnrollResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginTotpEnrollResponse() / BeginTotpEnrollResponse.new instead')
  static BeginTotpEnrollResponse create() => BeginTotpEnrollResponse._();
  static $pb.GeneratedMessage $_createMessage() => BeginTotpEnrollResponse._();
  @$core.override
  BeginTotpEnrollResponse createEmptyInstance() => BeginTotpEnrollResponse._();
  @$core.pragma('dart2js:noInline')
  static BeginTotpEnrollResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginTotpEnrollResponse>(
          BeginTotpEnrollResponse.$_createMessage);
  static BeginTotpEnrollResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get secretBase32 => $_getSZ(0);
  @$pb.TagNumber(1)
  set secretBase32($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecretBase32() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecretBase32() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get otpauthUri => $_getSZ(1);
  @$pb.TagNumber(2)
  set otpauthUri($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOtpauthUri() => $_has(1);
  @$pb.TagNumber(2)
  void clearOtpauthUri() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get issuer => $_getSZ(2);
  @$pb.TagNumber(3)
  set issuer($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIssuer() => $_has(2);
  @$pb.TagNumber(3)
  void clearIssuer() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get accountName => $_getSZ(3);
  @$pb.TagNumber(4)
  set accountName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountName() => $_has(3);
  @$pb.TagNumber(4)
  void clearAccountName() => $_clearField(4);
}

class ConfirmTotpEnrollRequest extends $pb.GeneratedMessage {
  factory ConfirmTotpEnrollRequest({
    $core.String? code,
  }) {
    final result = ConfirmTotpEnrollRequest._();
    if (code != null) result.code = code;
    return result;
  }

  ConfirmTotpEnrollRequest._();

  factory ConfirmTotpEnrollRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfirmTotpEnrollRequest()..mergeFromBuffer(data, registry);
  factory ConfirmTotpEnrollRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfirmTotpEnrollRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConfirmTotpEnrollRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ConfirmTotpEnrollRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfirmTotpEnrollRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfirmTotpEnrollRequest copyWith(
          void Function(ConfirmTotpEnrollRequest) updates) =>
      super.copyWith((message) => updates(message as ConfirmTotpEnrollRequest))
          as ConfirmTotpEnrollRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ConfirmTotpEnrollRequest() / ConfirmTotpEnrollRequest.new instead')
  static ConfirmTotpEnrollRequest create() => ConfirmTotpEnrollRequest._();
  static $pb.GeneratedMessage $_createMessage() => ConfirmTotpEnrollRequest._();
  @$core.override
  ConfirmTotpEnrollRequest createEmptyInstance() =>
      ConfirmTotpEnrollRequest._();
  @$core.pragma('dart2js:noInline')
  static ConfirmTotpEnrollRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConfirmTotpEnrollRequest>(
          ConfirmTotpEnrollRequest.$_createMessage);
  static ConfirmTotpEnrollRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

class ConfirmTotpEnrollResponse extends $pb.GeneratedMessage {
  factory ConfirmTotpEnrollResponse({
    AuthTokens? tokens,
    $core.Iterable<$core.String>? recoveryCodes,
  }) {
    final result = ConfirmTotpEnrollResponse._();
    if (tokens != null) result.tokens = tokens;
    if (recoveryCodes != null) result.recoveryCodes.addAll(recoveryCodes);
    return result;
  }

  ConfirmTotpEnrollResponse._();

  factory ConfirmTotpEnrollResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfirmTotpEnrollResponse()..mergeFromBuffer(data, registry);
  factory ConfirmTotpEnrollResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfirmTotpEnrollResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConfirmTotpEnrollResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ConfirmTotpEnrollResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'recoveryCodes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfirmTotpEnrollResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfirmTotpEnrollResponse copyWith(
          void Function(ConfirmTotpEnrollResponse) updates) =>
      super.copyWith((message) => updates(message as ConfirmTotpEnrollResponse))
          as ConfirmTotpEnrollResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ConfirmTotpEnrollResponse() / ConfirmTotpEnrollResponse.new instead')
  static ConfirmTotpEnrollResponse create() => ConfirmTotpEnrollResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ConfirmTotpEnrollResponse._();
  @$core.override
  ConfirmTotpEnrollResponse createEmptyInstance() =>
      ConfirmTotpEnrollResponse._();
  @$core.pragma('dart2js:noInline')
  static ConfirmTotpEnrollResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConfirmTotpEnrollResponse>(
          ConfirmTotpEnrollResponse.$_createMessage);
  static ConfirmTotpEnrollResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get recoveryCodes => $_getList(1);
}

class DisableTotpRequest extends $pb.GeneratedMessage {
  factory DisableTotpRequest({
    $core.String? currentPassword,
    $core.String? totpCode,
  }) {
    final result = DisableTotpRequest._();
    if (currentPassword != null) result.currentPassword = currentPassword;
    if (totpCode != null) result.totpCode = totpCode;
    return result;
  }

  DisableTotpRequest._();

  factory DisableTotpRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisableTotpRequest()..mergeFromBuffer(data, registry);
  factory DisableTotpRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisableTotpRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DisableTotpRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DisableTotpRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'currentPassword')
    ..aOS(2, _omitFieldNames ? '' : 'totpCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisableTotpRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisableTotpRequest copyWith(void Function(DisableTotpRequest) updates) =>
      super.copyWith((message) => updates(message as DisableTotpRequest))
          as DisableTotpRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DisableTotpRequest() / DisableTotpRequest.new instead')
  static DisableTotpRequest create() => DisableTotpRequest._();
  static $pb.GeneratedMessage $_createMessage() => DisableTotpRequest._();
  @$core.override
  DisableTotpRequest createEmptyInstance() => DisableTotpRequest._();
  @$core.pragma('dart2js:noInline')
  static DisableTotpRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DisableTotpRequest>(
          DisableTotpRequest.$_createMessage);
  static DisableTotpRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get currentPassword => $_getSZ(0);
  @$pb.TagNumber(1)
  set currentPassword($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentPassword() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentPassword() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get totpCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set totpCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotpCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotpCode() => $_clearField(2);
}

class DisableTotpResponse extends $pb.GeneratedMessage {
  factory DisableTotpResponse() => DisableTotpResponse._();

  DisableTotpResponse._();

  factory DisableTotpResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisableTotpResponse()..mergeFromBuffer(data, registry);
  factory DisableTotpResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisableTotpResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DisableTotpResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DisableTotpResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisableTotpResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisableTotpResponse copyWith(void Function(DisableTotpResponse) updates) =>
      super.copyWith((message) => updates(message as DisableTotpResponse))
          as DisableTotpResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use DisableTotpResponse() / DisableTotpResponse.new instead')
  static DisableTotpResponse create() => DisableTotpResponse._();
  static $pb.GeneratedMessage $_createMessage() => DisableTotpResponse._();
  @$core.override
  DisableTotpResponse createEmptyInstance() => DisableTotpResponse._();
  @$core.pragma('dart2js:noInline')
  static DisableTotpResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DisableTotpResponse>(
          DisableTotpResponse.$_createMessage);
  static DisableTotpResponse? _defaultInstance;
}

class VerifyTotpRequest extends $pb.GeneratedMessage {
  factory VerifyTotpRequest({
    $core.String? code,
  }) {
    final result = VerifyTotpRequest._();
    if (code != null) result.code = code;
    return result;
  }

  VerifyTotpRequest._();

  factory VerifyTotpRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyTotpRequest()..mergeFromBuffer(data, registry);
  factory VerifyTotpRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyTotpRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VerifyTotpRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: VerifyTotpRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyTotpRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyTotpRequest copyWith(void Function(VerifyTotpRequest) updates) =>
      super.copyWith((message) => updates(message as VerifyTotpRequest))
          as VerifyTotpRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VerifyTotpRequest() / VerifyTotpRequest.new instead')
  static VerifyTotpRequest create() => VerifyTotpRequest._();
  static $pb.GeneratedMessage $_createMessage() => VerifyTotpRequest._();
  @$core.override
  VerifyTotpRequest createEmptyInstance() => VerifyTotpRequest._();
  @$core.pragma('dart2js:noInline')
  static VerifyTotpRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VerifyTotpRequest>(
          VerifyTotpRequest.$_createMessage);
  static VerifyTotpRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

class VerifyTotpResponse extends $pb.GeneratedMessage {
  factory VerifyTotpResponse({
    AuthTokens? tokens,
  }) {
    final result = VerifyTotpResponse._();
    if (tokens != null) result.tokens = tokens;
    return result;
  }

  VerifyTotpResponse._();

  factory VerifyTotpResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyTotpResponse()..mergeFromBuffer(data, registry);
  factory VerifyTotpResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyTotpResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VerifyTotpResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: VerifyTotpResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyTotpResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyTotpResponse copyWith(void Function(VerifyTotpResponse) updates) =>
      super.copyWith((message) => updates(message as VerifyTotpResponse))
          as VerifyTotpResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VerifyTotpResponse() / VerifyTotpResponse.new instead')
  static VerifyTotpResponse create() => VerifyTotpResponse._();
  static $pb.GeneratedMessage $_createMessage() => VerifyTotpResponse._();
  @$core.override
  VerifyTotpResponse createEmptyInstance() => VerifyTotpResponse._();
  @$core.pragma('dart2js:noInline')
  static VerifyTotpResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VerifyTotpResponse>(
          VerifyTotpResponse.$_createMessage);
  static VerifyTotpResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);
}

class VerifyRecoveryCodeRequest extends $pb.GeneratedMessage {
  factory VerifyRecoveryCodeRequest({
    $core.String? code,
  }) {
    final result = VerifyRecoveryCodeRequest._();
    if (code != null) result.code = code;
    return result;
  }

  VerifyRecoveryCodeRequest._();

  factory VerifyRecoveryCodeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyRecoveryCodeRequest()..mergeFromBuffer(data, registry);
  factory VerifyRecoveryCodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyRecoveryCodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VerifyRecoveryCodeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: VerifyRecoveryCodeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyRecoveryCodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyRecoveryCodeRequest copyWith(
          void Function(VerifyRecoveryCodeRequest) updates) =>
      super.copyWith((message) => updates(message as VerifyRecoveryCodeRequest))
          as VerifyRecoveryCodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use VerifyRecoveryCodeRequest() / VerifyRecoveryCodeRequest.new instead')
  static VerifyRecoveryCodeRequest create() => VerifyRecoveryCodeRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      VerifyRecoveryCodeRequest._();
  @$core.override
  VerifyRecoveryCodeRequest createEmptyInstance() =>
      VerifyRecoveryCodeRequest._();
  @$core.pragma('dart2js:noInline')
  static VerifyRecoveryCodeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VerifyRecoveryCodeRequest>(
          VerifyRecoveryCodeRequest.$_createMessage);
  static VerifyRecoveryCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

class VerifyRecoveryCodeResponse extends $pb.GeneratedMessage {
  factory VerifyRecoveryCodeResponse({
    AuthTokens? tokens,
  }) {
    final result = VerifyRecoveryCodeResponse._();
    if (tokens != null) result.tokens = tokens;
    return result;
  }

  VerifyRecoveryCodeResponse._();

  factory VerifyRecoveryCodeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyRecoveryCodeResponse()..mergeFromBuffer(data, registry);
  factory VerifyRecoveryCodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VerifyRecoveryCodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VerifyRecoveryCodeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: VerifyRecoveryCodeResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyRecoveryCodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerifyRecoveryCodeResponse copyWith(
          void Function(VerifyRecoveryCodeResponse) updates) =>
      super.copyWith(
              (message) => updates(message as VerifyRecoveryCodeResponse))
          as VerifyRecoveryCodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use VerifyRecoveryCodeResponse() / VerifyRecoveryCodeResponse.new instead')
  static VerifyRecoveryCodeResponse create() => VerifyRecoveryCodeResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      VerifyRecoveryCodeResponse._();
  @$core.override
  VerifyRecoveryCodeResponse createEmptyInstance() =>
      VerifyRecoveryCodeResponse._();
  @$core.pragma('dart2js:noInline')
  static VerifyRecoveryCodeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VerifyRecoveryCodeResponse>(
          VerifyRecoveryCodeResponse.$_createMessage);
  static VerifyRecoveryCodeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);
}

class BeginPasskeyRegisterRequest extends $pb.GeneratedMessage {
  factory BeginPasskeyRegisterRequest({
    $core.String? label,
  }) {
    final result = BeginPasskeyRegisterRequest._();
    if (label != null) result.label = label;
    return result;
  }

  BeginPasskeyRegisterRequest._();

  factory BeginPasskeyRegisterRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyRegisterRequest()..mergeFromBuffer(data, registry);
  factory BeginPasskeyRegisterRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyRegisterRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginPasskeyRegisterRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginPasskeyRegisterRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyRegisterRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyRegisterRequest copyWith(
          void Function(BeginPasskeyRegisterRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BeginPasskeyRegisterRequest))
          as BeginPasskeyRegisterRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginPasskeyRegisterRequest() / BeginPasskeyRegisterRequest.new instead')
  static BeginPasskeyRegisterRequest create() =>
      BeginPasskeyRegisterRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      BeginPasskeyRegisterRequest._();
  @$core.override
  BeginPasskeyRegisterRequest createEmptyInstance() =>
      BeginPasskeyRegisterRequest._();
  @$core.pragma('dart2js:noInline')
  static BeginPasskeyRegisterRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginPasskeyRegisterRequest>(
          BeginPasskeyRegisterRequest.$_createMessage);
  static BeginPasskeyRegisterRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);
}

class BeginPasskeyRegisterResponse extends $pb.GeneratedMessage {
  factory BeginPasskeyRegisterResponse({
    $core.String? challengeId,
    $core.String? optionsJson,
  }) {
    final result = BeginPasskeyRegisterResponse._();
    if (challengeId != null) result.challengeId = challengeId;
    if (optionsJson != null) result.optionsJson = optionsJson;
    return result;
  }

  BeginPasskeyRegisterResponse._();

  factory BeginPasskeyRegisterResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyRegisterResponse()..mergeFromBuffer(data, registry);
  factory BeginPasskeyRegisterResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyRegisterResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginPasskeyRegisterResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginPasskeyRegisterResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'optionsJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyRegisterResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyRegisterResponse copyWith(
          void Function(BeginPasskeyRegisterResponse) updates) =>
      super.copyWith(
              (message) => updates(message as BeginPasskeyRegisterResponse))
          as BeginPasskeyRegisterResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginPasskeyRegisterResponse() / BeginPasskeyRegisterResponse.new instead')
  static BeginPasskeyRegisterResponse create() =>
      BeginPasskeyRegisterResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BeginPasskeyRegisterResponse._();
  @$core.override
  BeginPasskeyRegisterResponse createEmptyInstance() =>
      BeginPasskeyRegisterResponse._();
  @$core.pragma('dart2js:noInline')
  static BeginPasskeyRegisterResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginPasskeyRegisterResponse>(
          BeginPasskeyRegisterResponse.$_createMessage);
  static BeginPasskeyRegisterResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get optionsJson => $_getSZ(1);
  @$pb.TagNumber(2)
  set optionsJson($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOptionsJson() => $_has(1);
  @$pb.TagNumber(2)
  void clearOptionsJson() => $_clearField(2);
}

class FinishPasskeyRegisterRequest extends $pb.GeneratedMessage {
  factory FinishPasskeyRegisterRequest({
    $core.String? challengeId,
    $core.String? label,
    $core.String? credentialJson,
  }) {
    final result = FinishPasskeyRegisterRequest._();
    if (challengeId != null) result.challengeId = challengeId;
    if (label != null) result.label = label;
    if (credentialJson != null) result.credentialJson = credentialJson;
    return result;
  }

  FinishPasskeyRegisterRequest._();

  factory FinishPasskeyRegisterRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyRegisterRequest()..mergeFromBuffer(data, registry);
  factory FinishPasskeyRegisterRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyRegisterRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinishPasskeyRegisterRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: FinishPasskeyRegisterRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'credentialJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyRegisterRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyRegisterRequest copyWith(
          void Function(FinishPasskeyRegisterRequest) updates) =>
      super.copyWith(
              (message) => updates(message as FinishPasskeyRegisterRequest))
          as FinishPasskeyRegisterRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FinishPasskeyRegisterRequest() / FinishPasskeyRegisterRequest.new instead')
  static FinishPasskeyRegisterRequest create() =>
      FinishPasskeyRegisterRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      FinishPasskeyRegisterRequest._();
  @$core.override
  FinishPasskeyRegisterRequest createEmptyInstance() =>
      FinishPasskeyRegisterRequest._();
  @$core.pragma('dart2js:noInline')
  static FinishPasskeyRegisterRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishPasskeyRegisterRequest>(
          FinishPasskeyRegisterRequest.$_createMessage);
  static FinishPasskeyRegisterRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get credentialJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set credentialJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCredentialJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearCredentialJson() => $_clearField(3);
}

class FinishPasskeyRegisterResponse extends $pb.GeneratedMessage {
  factory FinishPasskeyRegisterResponse({
    PasskeyInfo? passkey,
    AuthTokens? tokens,
    $core.Iterable<$core.String>? recoveryCodes,
  }) {
    final result = FinishPasskeyRegisterResponse._();
    if (passkey != null) result.passkey = passkey;
    if (tokens != null) result.tokens = tokens;
    if (recoveryCodes != null) result.recoveryCodes.addAll(recoveryCodes);
    return result;
  }

  FinishPasskeyRegisterResponse._();

  factory FinishPasskeyRegisterResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyRegisterResponse()..mergeFromBuffer(data, registry);
  factory FinishPasskeyRegisterResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyRegisterResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinishPasskeyRegisterResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: FinishPasskeyRegisterResponse.$_createMessage)
    ..aOM<PasskeyInfo>(1, _omitFieldNames ? '' : 'passkey',
        subBuilder: PasskeyInfo.$_createMessage)
    ..aOM<AuthTokens>(2, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'recoveryCodes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyRegisterResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyRegisterResponse copyWith(
          void Function(FinishPasskeyRegisterResponse) updates) =>
      super.copyWith(
              (message) => updates(message as FinishPasskeyRegisterResponse))
          as FinishPasskeyRegisterResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FinishPasskeyRegisterResponse() / FinishPasskeyRegisterResponse.new instead')
  static FinishPasskeyRegisterResponse create() =>
      FinishPasskeyRegisterResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      FinishPasskeyRegisterResponse._();
  @$core.override
  FinishPasskeyRegisterResponse createEmptyInstance() =>
      FinishPasskeyRegisterResponse._();
  @$core.pragma('dart2js:noInline')
  static FinishPasskeyRegisterResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishPasskeyRegisterResponse>(
          FinishPasskeyRegisterResponse.$_createMessage);
  static FinishPasskeyRegisterResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PasskeyInfo get passkey => $_getN(0);
  @$pb.TagNumber(1)
  set passkey(PasskeyInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPasskey() => $_has(0);
  @$pb.TagNumber(1)
  void clearPasskey() => $_clearField(1);
  @$pb.TagNumber(1)
  PasskeyInfo ensurePasskey() => $_ensure(0);

  @$pb.TagNumber(2)
  AuthTokens get tokens => $_getN(1);
  @$pb.TagNumber(2)
  set tokens(AuthTokens value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearTokens() => $_clearField(2);
  @$pb.TagNumber(2)
  AuthTokens ensureTokens() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get recoveryCodes => $_getList(2);
}

class BeginPasskeyLoginRequest extends $pb.GeneratedMessage {
  factory BeginPasskeyLoginRequest() => BeginPasskeyLoginRequest._();

  BeginPasskeyLoginRequest._();

  factory BeginPasskeyLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyLoginRequest()..mergeFromBuffer(data, registry);
  factory BeginPasskeyLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginPasskeyLoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginPasskeyLoginRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyLoginRequest copyWith(
          void Function(BeginPasskeyLoginRequest) updates) =>
      super.copyWith((message) => updates(message as BeginPasskeyLoginRequest))
          as BeginPasskeyLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginPasskeyLoginRequest() / BeginPasskeyLoginRequest.new instead')
  static BeginPasskeyLoginRequest create() => BeginPasskeyLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => BeginPasskeyLoginRequest._();
  @$core.override
  BeginPasskeyLoginRequest createEmptyInstance() =>
      BeginPasskeyLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static BeginPasskeyLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginPasskeyLoginRequest>(
          BeginPasskeyLoginRequest.$_createMessage);
  static BeginPasskeyLoginRequest? _defaultInstance;
}

class BeginPasskeyLoginResponse extends $pb.GeneratedMessage {
  factory BeginPasskeyLoginResponse({
    $core.String? challengeId,
    $core.String? optionsJson,
  }) {
    final result = BeginPasskeyLoginResponse._();
    if (challengeId != null) result.challengeId = challengeId;
    if (optionsJson != null) result.optionsJson = optionsJson;
    return result;
  }

  BeginPasskeyLoginResponse._();

  factory BeginPasskeyLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyLoginResponse()..mergeFromBuffer(data, registry);
  factory BeginPasskeyLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BeginPasskeyLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BeginPasskeyLoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: BeginPasskeyLoginResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'optionsJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BeginPasskeyLoginResponse copyWith(
          void Function(BeginPasskeyLoginResponse) updates) =>
      super.copyWith((message) => updates(message as BeginPasskeyLoginResponse))
          as BeginPasskeyLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BeginPasskeyLoginResponse() / BeginPasskeyLoginResponse.new instead')
  static BeginPasskeyLoginResponse create() => BeginPasskeyLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BeginPasskeyLoginResponse._();
  @$core.override
  BeginPasskeyLoginResponse createEmptyInstance() =>
      BeginPasskeyLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static BeginPasskeyLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BeginPasskeyLoginResponse>(
          BeginPasskeyLoginResponse.$_createMessage);
  static BeginPasskeyLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get optionsJson => $_getSZ(1);
  @$pb.TagNumber(2)
  set optionsJson($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOptionsJson() => $_has(1);
  @$pb.TagNumber(2)
  void clearOptionsJson() => $_clearField(2);
}

class FinishPasskeyLoginRequest extends $pb.GeneratedMessage {
  factory FinishPasskeyLoginRequest({
    $core.String? challengeId,
    $core.String? credentialJson,
  }) {
    final result = FinishPasskeyLoginRequest._();
    if (challengeId != null) result.challengeId = challengeId;
    if (credentialJson != null) result.credentialJson = credentialJson;
    return result;
  }

  FinishPasskeyLoginRequest._();

  factory FinishPasskeyLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyLoginRequest()..mergeFromBuffer(data, registry);
  factory FinishPasskeyLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinishPasskeyLoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: FinishPasskeyLoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'credentialJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyLoginRequest copyWith(
          void Function(FinishPasskeyLoginRequest) updates) =>
      super.copyWith((message) => updates(message as FinishPasskeyLoginRequest))
          as FinishPasskeyLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FinishPasskeyLoginRequest() / FinishPasskeyLoginRequest.new instead')
  static FinishPasskeyLoginRequest create() => FinishPasskeyLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      FinishPasskeyLoginRequest._();
  @$core.override
  FinishPasskeyLoginRequest createEmptyInstance() =>
      FinishPasskeyLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static FinishPasskeyLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishPasskeyLoginRequest>(
          FinishPasskeyLoginRequest.$_createMessage);
  static FinishPasskeyLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get credentialJson => $_getSZ(1);
  @$pb.TagNumber(2)
  set credentialJson($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCredentialJson() => $_has(1);
  @$pb.TagNumber(2)
  void clearCredentialJson() => $_clearField(2);
}

class FinishPasskeyLoginResponse extends $pb.GeneratedMessage {
  factory FinishPasskeyLoginResponse({
    AuthTokens? tokens,
  }) {
    final result = FinishPasskeyLoginResponse._();
    if (tokens != null) result.tokens = tokens;
    return result;
  }

  FinishPasskeyLoginResponse._();

  factory FinishPasskeyLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyLoginResponse()..mergeFromBuffer(data, registry);
  factory FinishPasskeyLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishPasskeyLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinishPasskeyLoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: FinishPasskeyLoginResponse.$_createMessage)
    ..aOM<AuthTokens>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: AuthTokens.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishPasskeyLoginResponse copyWith(
          void Function(FinishPasskeyLoginResponse) updates) =>
      super.copyWith(
              (message) => updates(message as FinishPasskeyLoginResponse))
          as FinishPasskeyLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FinishPasskeyLoginResponse() / FinishPasskeyLoginResponse.new instead')
  static FinishPasskeyLoginResponse create() => FinishPasskeyLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      FinishPasskeyLoginResponse._();
  @$core.override
  FinishPasskeyLoginResponse createEmptyInstance() =>
      FinishPasskeyLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static FinishPasskeyLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishPasskeyLoginResponse>(
          FinishPasskeyLoginResponse.$_createMessage);
  static FinishPasskeyLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AuthTokens get tokens => $_getN(0);
  @$pb.TagNumber(1)
  set tokens(AuthTokens value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokens() => $_clearField(1);
  @$pb.TagNumber(1)
  AuthTokens ensureTokens() => $_ensure(0);
}

class DeletePasskeyRequest extends $pb.GeneratedMessage {
  factory DeletePasskeyRequest({
    $core.String? passkeyId,
  }) {
    final result = DeletePasskeyRequest._();
    if (passkeyId != null) result.passkeyId = passkeyId;
    return result;
  }

  DeletePasskeyRequest._();

  factory DeletePasskeyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePasskeyRequest()..mergeFromBuffer(data, registry);
  factory DeletePasskeyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePasskeyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeletePasskeyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DeletePasskeyRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'passkeyId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePasskeyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePasskeyRequest copyWith(void Function(DeletePasskeyRequest) updates) =>
      super.copyWith((message) => updates(message as DeletePasskeyRequest))
          as DeletePasskeyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeletePasskeyRequest() / DeletePasskeyRequest.new instead')
  static DeletePasskeyRequest create() => DeletePasskeyRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeletePasskeyRequest._();
  @$core.override
  DeletePasskeyRequest createEmptyInstance() => DeletePasskeyRequest._();
  @$core.pragma('dart2js:noInline')
  static DeletePasskeyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePasskeyRequest>(
          DeletePasskeyRequest.$_createMessage);
  static DeletePasskeyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get passkeyId => $_getSZ(0);
  @$pb.TagNumber(1)
  set passkeyId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPasskeyId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPasskeyId() => $_clearField(1);
}

class DeletePasskeyResponse extends $pb.GeneratedMessage {
  factory DeletePasskeyResponse() => DeletePasskeyResponse._();

  DeletePasskeyResponse._();

  factory DeletePasskeyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePasskeyResponse()..mergeFromBuffer(data, registry);
  factory DeletePasskeyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePasskeyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeletePasskeyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DeletePasskeyResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePasskeyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePasskeyResponse copyWith(
          void Function(DeletePasskeyResponse) updates) =>
      super.copyWith((message) => updates(message as DeletePasskeyResponse))
          as DeletePasskeyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeletePasskeyResponse() / DeletePasskeyResponse.new instead')
  static DeletePasskeyResponse create() => DeletePasskeyResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeletePasskeyResponse._();
  @$core.override
  DeletePasskeyResponse createEmptyInstance() => DeletePasskeyResponse._();
  @$core.pragma('dart2js:noInline')
  static DeletePasskeyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePasskeyResponse>(
          DeletePasskeyResponse.$_createMessage);
  static DeletePasskeyResponse? _defaultInstance;
}

class RegenerateRecoveryCodesRequest extends $pb.GeneratedMessage {
  factory RegenerateRecoveryCodesRequest({
    $core.String? currentPassword,
    $core.String? totpCode,
  }) {
    final result = RegenerateRecoveryCodesRequest._();
    if (currentPassword != null) result.currentPassword = currentPassword;
    if (totpCode != null) result.totpCode = totpCode;
    return result;
  }

  RegenerateRecoveryCodesRequest._();

  factory RegenerateRecoveryCodesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateRecoveryCodesRequest()..mergeFromBuffer(data, registry);
  factory RegenerateRecoveryCodesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateRecoveryCodesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegenerateRecoveryCodesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RegenerateRecoveryCodesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'currentPassword')
    ..aOS(2, _omitFieldNames ? '' : 'totpCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateRecoveryCodesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateRecoveryCodesRequest copyWith(
          void Function(RegenerateRecoveryCodesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RegenerateRecoveryCodesRequest))
          as RegenerateRecoveryCodesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegenerateRecoveryCodesRequest() / RegenerateRecoveryCodesRequest.new instead')
  static RegenerateRecoveryCodesRequest create() =>
      RegenerateRecoveryCodesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RegenerateRecoveryCodesRequest._();
  @$core.override
  RegenerateRecoveryCodesRequest createEmptyInstance() =>
      RegenerateRecoveryCodesRequest._();
  @$core.pragma('dart2js:noInline')
  static RegenerateRecoveryCodesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegenerateRecoveryCodesRequest>(
          RegenerateRecoveryCodesRequest.$_createMessage);
  static RegenerateRecoveryCodesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get currentPassword => $_getSZ(0);
  @$pb.TagNumber(1)
  set currentPassword($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentPassword() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentPassword() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get totpCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set totpCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotpCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotpCode() => $_clearField(2);
}

class RegenerateRecoveryCodesResponse extends $pb.GeneratedMessage {
  factory RegenerateRecoveryCodesResponse({
    $core.Iterable<$core.String>? recoveryCodes,
  }) {
    final result = RegenerateRecoveryCodesResponse._();
    if (recoveryCodes != null) result.recoveryCodes.addAll(recoveryCodes);
    return result;
  }

  RegenerateRecoveryCodesResponse._();

  factory RegenerateRecoveryCodesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateRecoveryCodesResponse()..mergeFromBuffer(data, registry);
  factory RegenerateRecoveryCodesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateRecoveryCodesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegenerateRecoveryCodesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RegenerateRecoveryCodesResponse.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'recoveryCodes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateRecoveryCodesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateRecoveryCodesResponse copyWith(
          void Function(RegenerateRecoveryCodesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RegenerateRecoveryCodesResponse))
          as RegenerateRecoveryCodesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegenerateRecoveryCodesResponse() / RegenerateRecoveryCodesResponse.new instead')
  static RegenerateRecoveryCodesResponse create() =>
      RegenerateRecoveryCodesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RegenerateRecoveryCodesResponse._();
  @$core.override
  RegenerateRecoveryCodesResponse createEmptyInstance() =>
      RegenerateRecoveryCodesResponse._();
  @$core.pragma('dart2js:noInline')
  static RegenerateRecoveryCodesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegenerateRecoveryCodesResponse>(
          RegenerateRecoveryCodesResponse.$_createMessage);
  static RegenerateRecoveryCodesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get recoveryCodes => $_getList(0);
}

class RelayTokenInfo extends $pb.GeneratedMessage {
  factory RelayTokenInfo({
    $core.String? tokenId,
    $core.String? label,
    $core.String? tokenPrefix,
    $fixnum.Int64? createdAtMs,
    $fixnum.Int64? expiresAtMs,
    $fixnum.Int64? revokedAtMs,
    $fixnum.Int64? lastUsedAtMs,
  }) {
    final result = RelayTokenInfo._();
    if (tokenId != null) result.tokenId = tokenId;
    if (label != null) result.label = label;
    if (tokenPrefix != null) result.tokenPrefix = tokenPrefix;
    if (createdAtMs != null) result.createdAtMs = createdAtMs;
    if (expiresAtMs != null) result.expiresAtMs = expiresAtMs;
    if (revokedAtMs != null) result.revokedAtMs = revokedAtMs;
    if (lastUsedAtMs != null) result.lastUsedAtMs = lastUsedAtMs;
    return result;
  }

  RelayTokenInfo._();

  factory RelayTokenInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RelayTokenInfo()..mergeFromBuffer(data, registry);
  factory RelayTokenInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RelayTokenInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RelayTokenInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RelayTokenInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tokenId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'tokenPrefix')
    ..aInt64(4, _omitFieldNames ? '' : 'createdAtMs')
    ..aInt64(5, _omitFieldNames ? '' : 'expiresAtMs')
    ..aInt64(6, _omitFieldNames ? '' : 'revokedAtMs')
    ..aInt64(7, _omitFieldNames ? '' : 'lastUsedAtMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RelayTokenInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RelayTokenInfo copyWith(void Function(RelayTokenInfo) updates) =>
      super.copyWith((message) => updates(message as RelayTokenInfo))
          as RelayTokenInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RelayTokenInfo() / RelayTokenInfo.new instead')
  static RelayTokenInfo create() => RelayTokenInfo._();
  static $pb.GeneratedMessage $_createMessage() => RelayTokenInfo._();
  @$core.override
  RelayTokenInfo createEmptyInstance() => RelayTokenInfo._();
  @$core.pragma('dart2js:noInline')
  static RelayTokenInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RelayTokenInfo>(
          RelayTokenInfo.$_createMessage);
  static RelayTokenInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tokenId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tokenId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTokenId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokenId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get tokenPrefix => $_getSZ(2);
  @$pb.TagNumber(3)
  set tokenPrefix($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTokenPrefix() => $_has(2);
  @$pb.TagNumber(3)
  void clearTokenPrefix() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdAtMs => $_getI64(3);
  @$pb.TagNumber(4)
  set createdAtMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedAtMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedAtMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get expiresAtMs => $_getI64(4);
  @$pb.TagNumber(5)
  set expiresAtMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpiresAtMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiresAtMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get revokedAtMs => $_getI64(5);
  @$pb.TagNumber(6)
  set revokedAtMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRevokedAtMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearRevokedAtMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastUsedAtMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastUsedAtMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastUsedAtMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastUsedAtMs() => $_clearField(7);
}

class ListRelayTokensRequest extends $pb.GeneratedMessage {
  factory ListRelayTokensRequest() => ListRelayTokensRequest._();

  ListRelayTokensRequest._();

  factory ListRelayTokensRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRelayTokensRequest()..mergeFromBuffer(data, registry);
  factory ListRelayTokensRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRelayTokensRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListRelayTokensRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListRelayTokensRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRelayTokensRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRelayTokensRequest copyWith(
          void Function(ListRelayTokensRequest) updates) =>
      super.copyWith((message) => updates(message as ListRelayTokensRequest))
          as ListRelayTokensRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListRelayTokensRequest() / ListRelayTokensRequest.new instead')
  static ListRelayTokensRequest create() => ListRelayTokensRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListRelayTokensRequest._();
  @$core.override
  ListRelayTokensRequest createEmptyInstance() => ListRelayTokensRequest._();
  @$core.pragma('dart2js:noInline')
  static ListRelayTokensRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRelayTokensRequest>(
          ListRelayTokensRequest.$_createMessage);
  static ListRelayTokensRequest? _defaultInstance;
}

class ListRelayTokensResponse extends $pb.GeneratedMessage {
  factory ListRelayTokensResponse({
    $core.Iterable<RelayTokenInfo>? tokens,
  }) {
    final result = ListRelayTokensResponse._();
    if (tokens != null) result.tokens.addAll(tokens);
    return result;
  }

  ListRelayTokensResponse._();

  factory ListRelayTokensResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRelayTokensResponse()..mergeFromBuffer(data, registry);
  factory ListRelayTokensResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRelayTokensResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListRelayTokensResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListRelayTokensResponse.$_createMessage)
    ..pPM<RelayTokenInfo>(1, _omitFieldNames ? '' : 'tokens',
        subBuilder: RelayTokenInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRelayTokensResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRelayTokensResponse copyWith(
          void Function(ListRelayTokensResponse) updates) =>
      super.copyWith((message) => updates(message as ListRelayTokensResponse))
          as ListRelayTokensResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListRelayTokensResponse() / ListRelayTokensResponse.new instead')
  static ListRelayTokensResponse create() => ListRelayTokensResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListRelayTokensResponse._();
  @$core.override
  ListRelayTokensResponse createEmptyInstance() => ListRelayTokensResponse._();
  @$core.pragma('dart2js:noInline')
  static ListRelayTokensResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRelayTokensResponse>(
          ListRelayTokensResponse.$_createMessage);
  static ListRelayTokensResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RelayTokenInfo> get tokens => $_getList(0);
}

class RevokeRelayTokenRequest extends $pb.GeneratedMessage {
  factory RevokeRelayTokenRequest({
    $core.String? tokenId,
  }) {
    final result = RevokeRelayTokenRequest._();
    if (tokenId != null) result.tokenId = tokenId;
    return result;
  }

  RevokeRelayTokenRequest._();

  factory RevokeRelayTokenRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeRelayTokenRequest()..mergeFromBuffer(data, registry);
  factory RevokeRelayTokenRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeRelayTokenRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeRelayTokenRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeRelayTokenRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tokenId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeRelayTokenRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeRelayTokenRequest copyWith(
          void Function(RevokeRelayTokenRequest) updates) =>
      super.copyWith((message) => updates(message as RevokeRelayTokenRequest))
          as RevokeRelayTokenRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeRelayTokenRequest() / RevokeRelayTokenRequest.new instead')
  static RevokeRelayTokenRequest create() => RevokeRelayTokenRequest._();
  static $pb.GeneratedMessage $_createMessage() => RevokeRelayTokenRequest._();
  @$core.override
  RevokeRelayTokenRequest createEmptyInstance() => RevokeRelayTokenRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeRelayTokenRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeRelayTokenRequest>(
          RevokeRelayTokenRequest.$_createMessage);
  static RevokeRelayTokenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tokenId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tokenId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTokenId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTokenId() => $_clearField(1);
}

class RevokeRelayTokenResponse extends $pb.GeneratedMessage {
  factory RevokeRelayTokenResponse() => RevokeRelayTokenResponse._();

  RevokeRelayTokenResponse._();

  factory RevokeRelayTokenResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeRelayTokenResponse()..mergeFromBuffer(data, registry);
  factory RevokeRelayTokenResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeRelayTokenResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeRelayTokenResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeRelayTokenResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeRelayTokenResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeRelayTokenResponse copyWith(
          void Function(RevokeRelayTokenResponse) updates) =>
      super.copyWith((message) => updates(message as RevokeRelayTokenResponse))
          as RevokeRelayTokenResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeRelayTokenResponse() / RevokeRelayTokenResponse.new instead')
  static RevokeRelayTokenResponse create() => RevokeRelayTokenResponse._();
  static $pb.GeneratedMessage $_createMessage() => RevokeRelayTokenResponse._();
  @$core.override
  RevokeRelayTokenResponse createEmptyInstance() =>
      RevokeRelayTokenResponse._();
  @$core.pragma('dart2js:noInline')
  static RevokeRelayTokenResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeRelayTokenResponse>(
          RevokeRelayTokenResponse.$_createMessage);
  static RevokeRelayTokenResponse? _defaultInstance;
}

class ListMyNodesRequest extends $pb.GeneratedMessage {
  factory ListMyNodesRequest() => ListMyNodesRequest._();

  ListMyNodesRequest._();

  factory ListMyNodesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNodesRequest()..mergeFromBuffer(data, registry);
  factory ListMyNodesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNodesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyNodesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListMyNodesRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNodesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNodesRequest copyWith(void Function(ListMyNodesRequest) updates) =>
      super.copyWith((message) => updates(message as ListMyNodesRequest))
          as ListMyNodesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListMyNodesRequest() / ListMyNodesRequest.new instead')
  static ListMyNodesRequest create() => ListMyNodesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMyNodesRequest._();
  @$core.override
  ListMyNodesRequest createEmptyInstance() => ListMyNodesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMyNodesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyNodesRequest>(
          ListMyNodesRequest.$_createMessage);
  static ListMyNodesRequest? _defaultInstance;
}

class DirectEndpointHint extends $pb.GeneratedMessage {
  factory DirectEndpointHint({
    $core.String? kind,
    $core.String? addr,
  }) {
    final result = DirectEndpointHint._();
    if (kind != null) result.kind = kind;
    if (addr != null) result.addr = addr;
    return result;
  }

  DirectEndpointHint._();

  factory DirectEndpointHint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointHint()..mergeFromBuffer(data, registry);
  factory DirectEndpointHint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointHint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectEndpointHint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DirectEndpointHint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'addr')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointHint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointHint copyWith(void Function(DirectEndpointHint) updates) =>
      super.copyWith((message) => updates(message as DirectEndpointHint))
          as DirectEndpointHint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DirectEndpointHint() / DirectEndpointHint.new instead')
  static DirectEndpointHint create() => DirectEndpointHint._();
  static $pb.GeneratedMessage $_createMessage() => DirectEndpointHint._();
  @$core.override
  DirectEndpointHint createEmptyInstance() => DirectEndpointHint._();
  @$core.pragma('dart2js:noInline')
  static DirectEndpointHint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DirectEndpointHint>(
          DirectEndpointHint.$_createMessage);
  static DirectEndpointHint? _defaultInstance;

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

class NodeInfo extends $pb.GeneratedMessage {
  factory NodeInfo({
    $core.String? daemonId,
    $core.String? hostname,
    $core.String? osArch,
    $core.List<$core.int>? daemonStaticPubkey,
    $core.String? pubkeyFingerprint,
    $core.bool? online,
    $fixnum.Int64? lastSeenUnixMs,
    $core.String? relayTokenId,
    $core.Iterable<DirectEndpointHint>? directEndpoints,
    $core.String? directCertSha256,
    $fixnum.Int64? directMetaTsMs,
    $core.List<$core.int>? directMetaSig,
  }) {
    final result = NodeInfo._();
    if (daemonId != null) result.daemonId = daemonId;
    if (hostname != null) result.hostname = hostname;
    if (osArch != null) result.osArch = osArch;
    if (daemonStaticPubkey != null)
      result.daemonStaticPubkey = daemonStaticPubkey;
    if (pubkeyFingerprint != null) result.pubkeyFingerprint = pubkeyFingerprint;
    if (online != null) result.online = online;
    if (lastSeenUnixMs != null) result.lastSeenUnixMs = lastSeenUnixMs;
    if (relayTokenId != null) result.relayTokenId = relayTokenId;
    if (directEndpoints != null) result.directEndpoints.addAll(directEndpoints);
    if (directCertSha256 != null) result.directCertSha256 = directCertSha256;
    if (directMetaTsMs != null) result.directMetaTsMs = directMetaTsMs;
    if (directMetaSig != null) result.directMetaSig = directMetaSig;
    return result;
  }

  NodeInfo._();

  factory NodeInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeInfo()..mergeFromBuffer(data, registry);
  factory NodeInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NodeInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: NodeInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonId')
    ..aOS(2, _omitFieldNames ? '' : 'hostname')
    ..aOS(3, _omitFieldNames ? '' : 'osArch')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'daemonStaticPubkey', $pb.PbFieldType.OY)
    ..aOS(5, _omitFieldNames ? '' : 'pubkeyFingerprint')
    ..aOB(6, _omitFieldNames ? '' : 'online')
    ..aInt64(7, _omitFieldNames ? '' : 'lastSeenUnixMs')
    ..aOS(8, _omitFieldNames ? '' : 'relayTokenId')
    ..pPM<DirectEndpointHint>(9, _omitFieldNames ? '' : 'directEndpoints',
        subBuilder: DirectEndpointHint.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'directCertSha256')
    ..aInt64(11, _omitFieldNames ? '' : 'directMetaTsMs')
    ..a<$core.List<$core.int>>(
        12, _omitFieldNames ? '' : 'directMetaSig', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeInfo copyWith(void Function(NodeInfo) updates) =>
      super.copyWith((message) => updates(message as NodeInfo)) as NodeInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NodeInfo() / NodeInfo.new instead')
  static NodeInfo create() => NodeInfo._();
  static $pb.GeneratedMessage $_createMessage() => NodeInfo._();
  @$core.override
  NodeInfo createEmptyInstance() => NodeInfo._();
  @$core.pragma('dart2js:noInline')
  static NodeInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NodeInfo>(NodeInfo.$_createMessage);
  static NodeInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonId => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hostname => $_getSZ(1);
  @$pb.TagNumber(2)
  set hostname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostname() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostname() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get osArch => $_getSZ(2);
  @$pb.TagNumber(3)
  set osArch($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOsArch() => $_has(2);
  @$pb.TagNumber(3)
  void clearOsArch() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get daemonStaticPubkey => $_getN(3);
  @$pb.TagNumber(4)
  set daemonStaticPubkey($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDaemonStaticPubkey() => $_has(3);
  @$pb.TagNumber(4)
  void clearDaemonStaticPubkey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get pubkeyFingerprint => $_getSZ(4);
  @$pb.TagNumber(5)
  set pubkeyFingerprint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPubkeyFingerprint() => $_has(4);
  @$pb.TagNumber(5)
  void clearPubkeyFingerprint() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get online => $_getBF(5);
  @$pb.TagNumber(6)
  set online($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOnline() => $_has(5);
  @$pb.TagNumber(6)
  void clearOnline() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastSeenUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastSeenUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastSeenUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastSeenUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get relayTokenId => $_getSZ(7);
  @$pb.TagNumber(8)
  set relayTokenId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRelayTokenId() => $_has(7);
  @$pb.TagNumber(8)
  void clearRelayTokenId() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<DirectEndpointHint> get directEndpoints => $_getList(8);

  @$pb.TagNumber(10)
  $core.String get directCertSha256 => $_getSZ(9);
  @$pb.TagNumber(10)
  set directCertSha256($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDirectCertSha256() => $_has(9);
  @$pb.TagNumber(10)
  void clearDirectCertSha256() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get directMetaTsMs => $_getI64(10);
  @$pb.TagNumber(11)
  set directMetaTsMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDirectMetaTsMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearDirectMetaTsMs() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.List<$core.int> get directMetaSig => $_getN(11);
  @$pb.TagNumber(12)
  set directMetaSig($core.List<$core.int> value) => $_setBytes(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDirectMetaSig() => $_has(11);
  @$pb.TagNumber(12)
  void clearDirectMetaSig() => $_clearField(12);
}

class ListMyNodesResponse extends $pb.GeneratedMessage {
  factory ListMyNodesResponse({
    $core.Iterable<NodeInfo>? nodes,
  }) {
    final result = ListMyNodesResponse._();
    if (nodes != null) result.nodes.addAll(nodes);
    return result;
  }

  ListMyNodesResponse._();

  factory ListMyNodesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNodesResponse()..mergeFromBuffer(data, registry);
  factory ListMyNodesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNodesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyNodesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListMyNodesResponse.$_createMessage)
    ..pPM<NodeInfo>(1, _omitFieldNames ? '' : 'nodes',
        subBuilder: NodeInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNodesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNodesResponse copyWith(void Function(ListMyNodesResponse) updates) =>
      super.copyWith((message) => updates(message as ListMyNodesResponse))
          as ListMyNodesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListMyNodesResponse() / ListMyNodesResponse.new instead')
  static ListMyNodesResponse create() => ListMyNodesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListMyNodesResponse._();
  @$core.override
  ListMyNodesResponse createEmptyInstance() => ListMyNodesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMyNodesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyNodesResponse>(
          ListMyNodesResponse.$_createMessage);
  static ListMyNodesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<NodeInfo> get nodes => $_getList(0);
}

class RemoveMyNodeRequest extends $pb.GeneratedMessage {
  factory RemoveMyNodeRequest({
    $core.String? daemonId,
  }) {
    final result = RemoveMyNodeRequest._();
    if (daemonId != null) result.daemonId = daemonId;
    return result;
  }

  RemoveMyNodeRequest._();

  factory RemoveMyNodeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMyNodeRequest()..mergeFromBuffer(data, registry);
  factory RemoveMyNodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMyNodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMyNodeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RemoveMyNodeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMyNodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMyNodeRequest copyWith(void Function(RemoveMyNodeRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveMyNodeRequest))
          as RemoveMyNodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RemoveMyNodeRequest() / RemoveMyNodeRequest.new instead')
  static RemoveMyNodeRequest create() => RemoveMyNodeRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMyNodeRequest._();
  @$core.override
  RemoveMyNodeRequest createEmptyInstance() => RemoveMyNodeRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveMyNodeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMyNodeRequest>(
          RemoveMyNodeRequest.$_createMessage);
  static RemoveMyNodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonId => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonId() => $_clearField(1);
}

class RemoveMyNodeResponse extends $pb.GeneratedMessage {
  factory RemoveMyNodeResponse() => RemoveMyNodeResponse._();

  RemoveMyNodeResponse._();

  factory RemoveMyNodeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMyNodeResponse()..mergeFromBuffer(data, registry);
  factory RemoveMyNodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMyNodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMyNodeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RemoveMyNodeResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMyNodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMyNodeResponse copyWith(void Function(RemoveMyNodeResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveMyNodeResponse))
          as RemoveMyNodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveMyNodeResponse() / RemoveMyNodeResponse.new instead')
  static RemoveMyNodeResponse create() => RemoveMyNodeResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMyNodeResponse._();
  @$core.override
  RemoveMyNodeResponse createEmptyInstance() => RemoveMyNodeResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveMyNodeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMyNodeResponse>(
          RemoveMyNodeResponse.$_createMessage);
  static RemoveMyNodeResponse? _defaultInstance;
}

class OpenRelaySessionRequest extends $pb.GeneratedMessage {
  factory OpenRelaySessionRequest({
    $core.String? daemonId,
  }) {
    final result = OpenRelaySessionRequest._();
    if (daemonId != null) result.daemonId = daemonId;
    return result;
  }

  OpenRelaySessionRequest._();

  factory OpenRelaySessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenRelaySessionRequest()..mergeFromBuffer(data, registry);
  factory OpenRelaySessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenRelaySessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OpenRelaySessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: OpenRelaySessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenRelaySessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenRelaySessionRequest copyWith(
          void Function(OpenRelaySessionRequest) updates) =>
      super.copyWith((message) => updates(message as OpenRelaySessionRequest))
          as OpenRelaySessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use OpenRelaySessionRequest() / OpenRelaySessionRequest.new instead')
  static OpenRelaySessionRequest create() => OpenRelaySessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => OpenRelaySessionRequest._();
  @$core.override
  OpenRelaySessionRequest createEmptyInstance() => OpenRelaySessionRequest._();
  @$core.pragma('dart2js:noInline')
  static OpenRelaySessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OpenRelaySessionRequest>(
          OpenRelaySessionRequest.$_createMessage);
  static OpenRelaySessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonId => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonId() => $_clearField(1);
}

class OpenRelaySessionResponse extends $pb.GeneratedMessage {
  factory OpenRelaySessionResponse({
    $core.String? sessionId,
    $core.String? clientTicket,
    $core.List<$core.int>? daemonStaticPubkey,
    $core.String? pubkeyFingerprint,
    $core.String? relayWsPath,
    $fixnum.Int64? expiresAtUnixMs,
  }) {
    final result = OpenRelaySessionResponse._();
    if (sessionId != null) result.sessionId = sessionId;
    if (clientTicket != null) result.clientTicket = clientTicket;
    if (daemonStaticPubkey != null)
      result.daemonStaticPubkey = daemonStaticPubkey;
    if (pubkeyFingerprint != null) result.pubkeyFingerprint = pubkeyFingerprint;
    if (relayWsPath != null) result.relayWsPath = relayWsPath;
    if (expiresAtUnixMs != null) result.expiresAtUnixMs = expiresAtUnixMs;
    return result;
  }

  OpenRelaySessionResponse._();

  factory OpenRelaySessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenRelaySessionResponse()..mergeFromBuffer(data, registry);
  factory OpenRelaySessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenRelaySessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OpenRelaySessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: OpenRelaySessionResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'clientTicket')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'daemonStaticPubkey', $pb.PbFieldType.OY)
    ..aOS(4, _omitFieldNames ? '' : 'pubkeyFingerprint')
    ..aOS(5, _omitFieldNames ? '' : 'relayWsPath')
    ..aInt64(6, _omitFieldNames ? '' : 'expiresAtUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenRelaySessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenRelaySessionResponse copyWith(
          void Function(OpenRelaySessionResponse) updates) =>
      super.copyWith((message) => updates(message as OpenRelaySessionResponse))
          as OpenRelaySessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use OpenRelaySessionResponse() / OpenRelaySessionResponse.new instead')
  static OpenRelaySessionResponse create() => OpenRelaySessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => OpenRelaySessionResponse._();
  @$core.override
  OpenRelaySessionResponse createEmptyInstance() =>
      OpenRelaySessionResponse._();
  @$core.pragma('dart2js:noInline')
  static OpenRelaySessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OpenRelaySessionResponse>(
          OpenRelaySessionResponse.$_createMessage);
  static OpenRelaySessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientTicket => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientTicket($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientTicket() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientTicket() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get daemonStaticPubkey => $_getN(2);
  @$pb.TagNumber(3)
  set daemonStaticPubkey($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDaemonStaticPubkey() => $_has(2);
  @$pb.TagNumber(3)
  void clearDaemonStaticPubkey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pubkeyFingerprint => $_getSZ(3);
  @$pb.TagNumber(4)
  set pubkeyFingerprint($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPubkeyFingerprint() => $_has(3);
  @$pb.TagNumber(4)
  void clearPubkeyFingerprint() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get relayWsPath => $_getSZ(4);
  @$pb.TagNumber(5)
  set relayWsPath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRelayWsPath() => $_has(4);
  @$pb.TagNumber(5)
  void clearRelayWsPath() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get expiresAtUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set expiresAtUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasExpiresAtUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearExpiresAtUnixMs() => $_clearField(6);
}

class DaemonPairingLinkInfo extends $pb.GeneratedMessage {
  factory DaemonPairingLinkInfo({
    $core.String? linkId,
    $core.String? label,
    $core.String? codePrefix,
    $fixnum.Int64? createdAtMs,
    $fixnum.Int64? expiresAtMs,
    $fixnum.Int64? consumedAtMs,
    $fixnum.Int64? revokedAtMs,
    $core.String? issuedTokenId,
  }) {
    final result = DaemonPairingLinkInfo._();
    if (linkId != null) result.linkId = linkId;
    if (label != null) result.label = label;
    if (codePrefix != null) result.codePrefix = codePrefix;
    if (createdAtMs != null) result.createdAtMs = createdAtMs;
    if (expiresAtMs != null) result.expiresAtMs = expiresAtMs;
    if (consumedAtMs != null) result.consumedAtMs = consumedAtMs;
    if (revokedAtMs != null) result.revokedAtMs = revokedAtMs;
    if (issuedTokenId != null) result.issuedTokenId = issuedTokenId;
    return result;
  }

  DaemonPairingLinkInfo._();

  factory DaemonPairingLinkInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonPairingLinkInfo()..mergeFromBuffer(data, registry);
  factory DaemonPairingLinkInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonPairingLinkInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DaemonPairingLinkInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: DaemonPairingLinkInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'codePrefix')
    ..aInt64(4, _omitFieldNames ? '' : 'createdAtMs')
    ..aInt64(5, _omitFieldNames ? '' : 'expiresAtMs')
    ..aInt64(6, _omitFieldNames ? '' : 'consumedAtMs')
    ..aInt64(7, _omitFieldNames ? '' : 'revokedAtMs')
    ..aOS(8, _omitFieldNames ? '' : 'issuedTokenId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonPairingLinkInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonPairingLinkInfo copyWith(
          void Function(DaemonPairingLinkInfo) updates) =>
      super.copyWith((message) => updates(message as DaemonPairingLinkInfo))
          as DaemonPairingLinkInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DaemonPairingLinkInfo() / DaemonPairingLinkInfo.new instead')
  static DaemonPairingLinkInfo create() => DaemonPairingLinkInfo._();
  static $pb.GeneratedMessage $_createMessage() => DaemonPairingLinkInfo._();
  @$core.override
  DaemonPairingLinkInfo createEmptyInstance() => DaemonPairingLinkInfo._();
  @$core.pragma('dart2js:noInline')
  static DaemonPairingLinkInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DaemonPairingLinkInfo>(
          DaemonPairingLinkInfo.$_createMessage);
  static DaemonPairingLinkInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get codePrefix => $_getSZ(2);
  @$pb.TagNumber(3)
  set codePrefix($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCodePrefix() => $_has(2);
  @$pb.TagNumber(3)
  void clearCodePrefix() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdAtMs => $_getI64(3);
  @$pb.TagNumber(4)
  set createdAtMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedAtMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedAtMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get expiresAtMs => $_getI64(4);
  @$pb.TagNumber(5)
  set expiresAtMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpiresAtMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiresAtMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get consumedAtMs => $_getI64(5);
  @$pb.TagNumber(6)
  set consumedAtMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasConsumedAtMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearConsumedAtMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get revokedAtMs => $_getI64(6);
  @$pb.TagNumber(7)
  set revokedAtMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRevokedAtMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearRevokedAtMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get issuedTokenId => $_getSZ(7);
  @$pb.TagNumber(8)
  set issuedTokenId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIssuedTokenId() => $_has(7);
  @$pb.TagNumber(8)
  void clearIssuedTokenId() => $_clearField(8);
}

class CreateDaemonPairingLinkRequest extends $pb.GeneratedMessage {
  factory CreateDaemonPairingLinkRequest({
    $core.String? label,
    $fixnum.Int64? ttlSec,
  }) {
    final result = CreateDaemonPairingLinkRequest._();
    if (label != null) result.label = label;
    if (ttlSec != null) result.ttlSec = ttlSec;
    return result;
  }

  CreateDaemonPairingLinkRequest._();

  factory CreateDaemonPairingLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDaemonPairingLinkRequest()..mergeFromBuffer(data, registry);
  factory CreateDaemonPairingLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDaemonPairingLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDaemonPairingLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: CreateDaemonPairingLinkRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aInt64(2, _omitFieldNames ? '' : 'ttlSec')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDaemonPairingLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDaemonPairingLinkRequest copyWith(
          void Function(CreateDaemonPairingLinkRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CreateDaemonPairingLinkRequest))
          as CreateDaemonPairingLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDaemonPairingLinkRequest() / CreateDaemonPairingLinkRequest.new instead')
  static CreateDaemonPairingLinkRequest create() =>
      CreateDaemonPairingLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateDaemonPairingLinkRequest._();
  @$core.override
  CreateDaemonPairingLinkRequest createEmptyInstance() =>
      CreateDaemonPairingLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateDaemonPairingLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDaemonPairingLinkRequest>(
          CreateDaemonPairingLinkRequest.$_createMessage);
  static CreateDaemonPairingLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get ttlSec => $_getI64(1);
  @$pb.TagNumber(2)
  set ttlSec($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTtlSec() => $_has(1);
  @$pb.TagNumber(2)
  void clearTtlSec() => $_clearField(2);
}

class CreateDaemonPairingLinkResponse extends $pb.GeneratedMessage {
  factory CreateDaemonPairingLinkResponse({
    DaemonPairingLinkInfo? link,
    $core.String? plaintextCode,
  }) {
    final result = CreateDaemonPairingLinkResponse._();
    if (link != null) result.link = link;
    if (plaintextCode != null) result.plaintextCode = plaintextCode;
    return result;
  }

  CreateDaemonPairingLinkResponse._();

  factory CreateDaemonPairingLinkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDaemonPairingLinkResponse()..mergeFromBuffer(data, registry);
  factory CreateDaemonPairingLinkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDaemonPairingLinkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDaemonPairingLinkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: CreateDaemonPairingLinkResponse.$_createMessage)
    ..aOM<DaemonPairingLinkInfo>(1, _omitFieldNames ? '' : 'link',
        subBuilder: DaemonPairingLinkInfo.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'plaintextCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDaemonPairingLinkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDaemonPairingLinkResponse copyWith(
          void Function(CreateDaemonPairingLinkResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateDaemonPairingLinkResponse))
          as CreateDaemonPairingLinkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDaemonPairingLinkResponse() / CreateDaemonPairingLinkResponse.new instead')
  static CreateDaemonPairingLinkResponse create() =>
      CreateDaemonPairingLinkResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateDaemonPairingLinkResponse._();
  @$core.override
  CreateDaemonPairingLinkResponse createEmptyInstance() =>
      CreateDaemonPairingLinkResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateDaemonPairingLinkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDaemonPairingLinkResponse>(
          CreateDaemonPairingLinkResponse.$_createMessage);
  static CreateDaemonPairingLinkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  DaemonPairingLinkInfo get link => $_getN(0);
  @$pb.TagNumber(1)
  set link(DaemonPairingLinkInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLink() => $_has(0);
  @$pb.TagNumber(1)
  void clearLink() => $_clearField(1);
  @$pb.TagNumber(1)
  DaemonPairingLinkInfo ensureLink() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get plaintextCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set plaintextCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlaintextCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlaintextCode() => $_clearField(2);
}

class ListDaemonPairingLinksRequest extends $pb.GeneratedMessage {
  factory ListDaemonPairingLinksRequest() => ListDaemonPairingLinksRequest._();

  ListDaemonPairingLinksRequest._();

  factory ListDaemonPairingLinksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDaemonPairingLinksRequest()..mergeFromBuffer(data, registry);
  factory ListDaemonPairingLinksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDaemonPairingLinksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDaemonPairingLinksRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListDaemonPairingLinksRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDaemonPairingLinksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDaemonPairingLinksRequest copyWith(
          void Function(ListDaemonPairingLinksRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListDaemonPairingLinksRequest))
          as ListDaemonPairingLinksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDaemonPairingLinksRequest() / ListDaemonPairingLinksRequest.new instead')
  static ListDaemonPairingLinksRequest create() =>
      ListDaemonPairingLinksRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListDaemonPairingLinksRequest._();
  @$core.override
  ListDaemonPairingLinksRequest createEmptyInstance() =>
      ListDaemonPairingLinksRequest._();
  @$core.pragma('dart2js:noInline')
  static ListDaemonPairingLinksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDaemonPairingLinksRequest>(
          ListDaemonPairingLinksRequest.$_createMessage);
  static ListDaemonPairingLinksRequest? _defaultInstance;
}

class ListDaemonPairingLinksResponse extends $pb.GeneratedMessage {
  factory ListDaemonPairingLinksResponse({
    $core.Iterable<DaemonPairingLinkInfo>? links,
  }) {
    final result = ListDaemonPairingLinksResponse._();
    if (links != null) result.links.addAll(links);
    return result;
  }

  ListDaemonPairingLinksResponse._();

  factory ListDaemonPairingLinksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDaemonPairingLinksResponse()..mergeFromBuffer(data, registry);
  factory ListDaemonPairingLinksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDaemonPairingLinksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDaemonPairingLinksResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListDaemonPairingLinksResponse.$_createMessage)
    ..pPM<DaemonPairingLinkInfo>(1, _omitFieldNames ? '' : 'links',
        subBuilder: DaemonPairingLinkInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDaemonPairingLinksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDaemonPairingLinksResponse copyWith(
          void Function(ListDaemonPairingLinksResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListDaemonPairingLinksResponse))
          as ListDaemonPairingLinksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDaemonPairingLinksResponse() / ListDaemonPairingLinksResponse.new instead')
  static ListDaemonPairingLinksResponse create() =>
      ListDaemonPairingLinksResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListDaemonPairingLinksResponse._();
  @$core.override
  ListDaemonPairingLinksResponse createEmptyInstance() =>
      ListDaemonPairingLinksResponse._();
  @$core.pragma('dart2js:noInline')
  static ListDaemonPairingLinksResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDaemonPairingLinksResponse>(
          ListDaemonPairingLinksResponse.$_createMessage);
  static ListDaemonPairingLinksResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DaemonPairingLinkInfo> get links => $_getList(0);
}

class RevokeDaemonPairingLinkRequest extends $pb.GeneratedMessage {
  factory RevokeDaemonPairingLinkRequest({
    $core.String? linkId,
  }) {
    final result = RevokeDaemonPairingLinkRequest._();
    if (linkId != null) result.linkId = linkId;
    return result;
  }

  RevokeDaemonPairingLinkRequest._();

  factory RevokeDaemonPairingLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDaemonPairingLinkRequest()..mergeFromBuffer(data, registry);
  factory RevokeDaemonPairingLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDaemonPairingLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDaemonPairingLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeDaemonPairingLinkRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDaemonPairingLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDaemonPairingLinkRequest copyWith(
          void Function(RevokeDaemonPairingLinkRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RevokeDaemonPairingLinkRequest))
          as RevokeDaemonPairingLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeDaemonPairingLinkRequest() / RevokeDaemonPairingLinkRequest.new instead')
  static RevokeDaemonPairingLinkRequest create() =>
      RevokeDaemonPairingLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RevokeDaemonPairingLinkRequest._();
  @$core.override
  RevokeDaemonPairingLinkRequest createEmptyInstance() =>
      RevokeDaemonPairingLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeDaemonPairingLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDaemonPairingLinkRequest>(
          RevokeDaemonPairingLinkRequest.$_createMessage);
  static RevokeDaemonPairingLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);
}

class RevokeDaemonPairingLinkResponse extends $pb.GeneratedMessage {
  factory RevokeDaemonPairingLinkResponse() =>
      RevokeDaemonPairingLinkResponse._();

  RevokeDaemonPairingLinkResponse._();

  factory RevokeDaemonPairingLinkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDaemonPairingLinkResponse()..mergeFromBuffer(data, registry);
  factory RevokeDaemonPairingLinkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDaemonPairingLinkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDaemonPairingLinkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeDaemonPairingLinkResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDaemonPairingLinkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDaemonPairingLinkResponse copyWith(
          void Function(RevokeDaemonPairingLinkResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RevokeDaemonPairingLinkResponse))
          as RevokeDaemonPairingLinkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeDaemonPairingLinkResponse() / RevokeDaemonPairingLinkResponse.new instead')
  static RevokeDaemonPairingLinkResponse create() =>
      RevokeDaemonPairingLinkResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RevokeDaemonPairingLinkResponse._();
  @$core.override
  RevokeDaemonPairingLinkResponse createEmptyInstance() =>
      RevokeDaemonPairingLinkResponse._();
  @$core.pragma('dart2js:noInline')
  static RevokeDaemonPairingLinkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDaemonPairingLinkResponse>(
          RevokeDaemonPairingLinkResponse.$_createMessage);
  static RevokeDaemonPairingLinkResponse? _defaultInstance;
}

class ExchangeDaemonPairingKeyRequest extends $pb.GeneratedMessage {
  factory ExchangeDaemonPairingKeyRequest({
    $core.String? pairingCode,
    $core.String? daemonId,
    $core.String? hostname,
    $core.String? osArch,
    $core.String? label,
  }) {
    final result = ExchangeDaemonPairingKeyRequest._();
    if (pairingCode != null) result.pairingCode = pairingCode;
    if (daemonId != null) result.daemonId = daemonId;
    if (hostname != null) result.hostname = hostname;
    if (osArch != null) result.osArch = osArch;
    if (label != null) result.label = label;
    return result;
  }

  ExchangeDaemonPairingKeyRequest._();

  factory ExchangeDaemonPairingKeyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExchangeDaemonPairingKeyRequest()..mergeFromBuffer(data, registry);
  factory ExchangeDaemonPairingKeyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExchangeDaemonPairingKeyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExchangeDaemonPairingKeyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ExchangeDaemonPairingKeyRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pairingCode')
    ..aOS(2, _omitFieldNames ? '' : 'daemonId')
    ..aOS(3, _omitFieldNames ? '' : 'hostname')
    ..aOS(4, _omitFieldNames ? '' : 'osArch')
    ..aOS(5, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExchangeDaemonPairingKeyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExchangeDaemonPairingKeyRequest copyWith(
          void Function(ExchangeDaemonPairingKeyRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ExchangeDaemonPairingKeyRequest))
          as ExchangeDaemonPairingKeyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExchangeDaemonPairingKeyRequest() / ExchangeDaemonPairingKeyRequest.new instead')
  static ExchangeDaemonPairingKeyRequest create() =>
      ExchangeDaemonPairingKeyRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExchangeDaemonPairingKeyRequest._();
  @$core.override
  ExchangeDaemonPairingKeyRequest createEmptyInstance() =>
      ExchangeDaemonPairingKeyRequest._();
  @$core.pragma('dart2js:noInline')
  static ExchangeDaemonPairingKeyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExchangeDaemonPairingKeyRequest>(
          ExchangeDaemonPairingKeyRequest.$_createMessage);
  static ExchangeDaemonPairingKeyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pairingCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set pairingCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPairingCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairingCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get daemonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set daemonId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDaemonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDaemonId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get hostname => $_getSZ(2);
  @$pb.TagNumber(3)
  set hostname($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHostname() => $_has(2);
  @$pb.TagNumber(3)
  void clearHostname() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get osArch => $_getSZ(3);
  @$pb.TagNumber(4)
  set osArch($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOsArch() => $_has(3);
  @$pb.TagNumber(4)
  void clearOsArch() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get label => $_getSZ(4);
  @$pb.TagNumber(5)
  set label($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLabel() => $_has(4);
  @$pb.TagNumber(5)
  void clearLabel() => $_clearField(5);
}

class ExchangeDaemonPairingKeyResponse extends $pb.GeneratedMessage {
  factory ExchangeDaemonPairingKeyResponse({
    $core.String? relayToken,
    RelayTokenInfo? token,
    $core.String? hubVersion,
    $core.String? username,
  }) {
    final result = ExchangeDaemonPairingKeyResponse._();
    if (relayToken != null) result.relayToken = relayToken;
    if (token != null) result.token = token;
    if (hubVersion != null) result.hubVersion = hubVersion;
    if (username != null) result.username = username;
    return result;
  }

  ExchangeDaemonPairingKeyResponse._();

  factory ExchangeDaemonPairingKeyResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExchangeDaemonPairingKeyResponse()..mergeFromBuffer(data, registry);
  factory ExchangeDaemonPairingKeyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExchangeDaemonPairingKeyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExchangeDaemonPairingKeyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ExchangeDaemonPairingKeyResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'relayToken')
    ..aOM<RelayTokenInfo>(2, _omitFieldNames ? '' : 'token',
        subBuilder: RelayTokenInfo.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'hubVersion')
    ..aOS(4, _omitFieldNames ? '' : 'username')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExchangeDaemonPairingKeyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExchangeDaemonPairingKeyResponse copyWith(
          void Function(ExchangeDaemonPairingKeyResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ExchangeDaemonPairingKeyResponse))
          as ExchangeDaemonPairingKeyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExchangeDaemonPairingKeyResponse() / ExchangeDaemonPairingKeyResponse.new instead')
  static ExchangeDaemonPairingKeyResponse create() =>
      ExchangeDaemonPairingKeyResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExchangeDaemonPairingKeyResponse._();
  @$core.override
  ExchangeDaemonPairingKeyResponse createEmptyInstance() =>
      ExchangeDaemonPairingKeyResponse._();
  @$core.pragma('dart2js:noInline')
  static ExchangeDaemonPairingKeyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExchangeDaemonPairingKeyResponse>(
          ExchangeDaemonPairingKeyResponse.$_createMessage);
  static ExchangeDaemonPairingKeyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get relayToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set relayToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRelayToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelayToken() => $_clearField(1);

  @$pb.TagNumber(2)
  RelayTokenInfo get token => $_getN(1);
  @$pb.TagNumber(2)
  set token(RelayTokenInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearToken() => $_clearField(2);
  @$pb.TagNumber(2)
  RelayTokenInfo ensureToken() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get hubVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set hubVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHubVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearHubVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get username => $_getSZ(3);
  @$pb.TagNumber(4)
  set username($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUsername() => $_has(3);
  @$pb.TagNumber(4)
  void clearUsername() => $_clearField(4);
}

class OAuthGrantInfo extends $pb.GeneratedMessage {
  factory OAuthGrantInfo({
    $core.String? grantId,
    $core.String? clientId,
    $core.String? deviceName,
    $core.String? platform,
    $core.String? scope,
    $fixnum.Int64? createdAtMs,
    $fixnum.Int64? lastUsedAtMs,
    $fixnum.Int64? revokedAtMs,
  }) {
    final result = OAuthGrantInfo._();
    if (grantId != null) result.grantId = grantId;
    if (clientId != null) result.clientId = clientId;
    if (deviceName != null) result.deviceName = deviceName;
    if (platform != null) result.platform = platform;
    if (scope != null) result.scope = scope;
    if (createdAtMs != null) result.createdAtMs = createdAtMs;
    if (lastUsedAtMs != null) result.lastUsedAtMs = lastUsedAtMs;
    if (revokedAtMs != null) result.revokedAtMs = revokedAtMs;
    return result;
  }

  OAuthGrantInfo._();

  factory OAuthGrantInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OAuthGrantInfo()..mergeFromBuffer(data, registry);
  factory OAuthGrantInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OAuthGrantInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OAuthGrantInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: OAuthGrantInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceName')
    ..aOS(4, _omitFieldNames ? '' : 'platform')
    ..aOS(5, _omitFieldNames ? '' : 'scope')
    ..aInt64(6, _omitFieldNames ? '' : 'createdAtMs')
    ..aInt64(7, _omitFieldNames ? '' : 'lastUsedAtMs')
    ..aInt64(8, _omitFieldNames ? '' : 'revokedAtMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OAuthGrantInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OAuthGrantInfo copyWith(void Function(OAuthGrantInfo) updates) =>
      super.copyWith((message) => updates(message as OAuthGrantInfo))
          as OAuthGrantInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OAuthGrantInfo() / OAuthGrantInfo.new instead')
  static OAuthGrantInfo create() => OAuthGrantInfo._();
  static $pb.GeneratedMessage $_createMessage() => OAuthGrantInfo._();
  @$core.override
  OAuthGrantInfo createEmptyInstance() => OAuthGrantInfo._();
  @$core.pragma('dart2js:noInline')
  static OAuthGrantInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OAuthGrantInfo>(
          OAuthGrantInfo.$_createMessage);
  static OAuthGrantInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);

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
  $core.String get platform => $_getSZ(3);
  @$pb.TagNumber(4)
  set platform($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get scope => $_getSZ(4);
  @$pb.TagNumber(5)
  set scope($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdAtMs => $_getI64(5);
  @$pb.TagNumber(6)
  set createdAtMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAtMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAtMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastUsedAtMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastUsedAtMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastUsedAtMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastUsedAtMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get revokedAtMs => $_getI64(7);
  @$pb.TagNumber(8)
  set revokedAtMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRevokedAtMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearRevokedAtMs() => $_clearField(8);
}

class CreateOAuthAuthorizationCodeRequest extends $pb.GeneratedMessage {
  factory CreateOAuthAuthorizationCodeRequest({
    $core.String? clientId,
    $core.String? redirectUri,
    $core.String? codeChallenge,
    $core.String? codeChallengeMethod,
    $core.String? state,
    $core.String? scope,
    $core.String? deviceName,
  }) {
    final result = CreateOAuthAuthorizationCodeRequest._();
    if (clientId != null) result.clientId = clientId;
    if (redirectUri != null) result.redirectUri = redirectUri;
    if (codeChallenge != null) result.codeChallenge = codeChallenge;
    if (codeChallengeMethod != null)
      result.codeChallengeMethod = codeChallengeMethod;
    if (state != null) result.state = state;
    if (scope != null) result.scope = scope;
    if (deviceName != null) result.deviceName = deviceName;
    return result;
  }

  CreateOAuthAuthorizationCodeRequest._();

  factory CreateOAuthAuthorizationCodeRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateOAuthAuthorizationCodeRequest()..mergeFromBuffer(data, registry);
  factory CreateOAuthAuthorizationCodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateOAuthAuthorizationCodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateOAuthAuthorizationCodeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: CreateOAuthAuthorizationCodeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'redirectUri')
    ..aOS(3, _omitFieldNames ? '' : 'codeChallenge')
    ..aOS(4, _omitFieldNames ? '' : 'codeChallengeMethod')
    ..aOS(5, _omitFieldNames ? '' : 'state')
    ..aOS(6, _omitFieldNames ? '' : 'scope')
    ..aOS(7, _omitFieldNames ? '' : 'deviceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateOAuthAuthorizationCodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateOAuthAuthorizationCodeRequest copyWith(
          void Function(CreateOAuthAuthorizationCodeRequest) updates) =>
      super.copyWith((message) =>
              updates(message as CreateOAuthAuthorizationCodeRequest))
          as CreateOAuthAuthorizationCodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateOAuthAuthorizationCodeRequest() / CreateOAuthAuthorizationCodeRequest.new instead')
  static CreateOAuthAuthorizationCodeRequest create() =>
      CreateOAuthAuthorizationCodeRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateOAuthAuthorizationCodeRequest._();
  @$core.override
  CreateOAuthAuthorizationCodeRequest createEmptyInstance() =>
      CreateOAuthAuthorizationCodeRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateOAuthAuthorizationCodeRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              CreateOAuthAuthorizationCodeRequest>(
          CreateOAuthAuthorizationCodeRequest.$_createMessage);
  static CreateOAuthAuthorizationCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get redirectUri => $_getSZ(1);
  @$pb.TagNumber(2)
  set redirectUri($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRedirectUri() => $_has(1);
  @$pb.TagNumber(2)
  void clearRedirectUri() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get codeChallenge => $_getSZ(2);
  @$pb.TagNumber(3)
  set codeChallenge($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCodeChallenge() => $_has(2);
  @$pb.TagNumber(3)
  void clearCodeChallenge() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get codeChallengeMethod => $_getSZ(3);
  @$pb.TagNumber(4)
  set codeChallengeMethod($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCodeChallengeMethod() => $_has(3);
  @$pb.TagNumber(4)
  void clearCodeChallengeMethod() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get state => $_getSZ(4);
  @$pb.TagNumber(5)
  set state($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasState() => $_has(4);
  @$pb.TagNumber(5)
  void clearState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get scope => $_getSZ(5);
  @$pb.TagNumber(6)
  set scope($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasScope() => $_has(5);
  @$pb.TagNumber(6)
  void clearScope() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get deviceName => $_getSZ(6);
  @$pb.TagNumber(7)
  set deviceName($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeviceName() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeviceName() => $_clearField(7);
}

class CreateOAuthAuthorizationCodeResponse extends $pb.GeneratedMessage {
  factory CreateOAuthAuthorizationCodeResponse({
    $core.String? code,
    $core.String? redirectTo,
    $fixnum.Int64? expiresAtMs,
  }) {
    final result = CreateOAuthAuthorizationCodeResponse._();
    if (code != null) result.code = code;
    if (redirectTo != null) result.redirectTo = redirectTo;
    if (expiresAtMs != null) result.expiresAtMs = expiresAtMs;
    return result;
  }

  CreateOAuthAuthorizationCodeResponse._();

  factory CreateOAuthAuthorizationCodeResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateOAuthAuthorizationCodeResponse()..mergeFromBuffer(data, registry);
  factory CreateOAuthAuthorizationCodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateOAuthAuthorizationCodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateOAuthAuthorizationCodeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: CreateOAuthAuthorizationCodeResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'redirectTo')
    ..aInt64(3, _omitFieldNames ? '' : 'expiresAtMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateOAuthAuthorizationCodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateOAuthAuthorizationCodeResponse copyWith(
          void Function(CreateOAuthAuthorizationCodeResponse) updates) =>
      super.copyWith((message) =>
              updates(message as CreateOAuthAuthorizationCodeResponse))
          as CreateOAuthAuthorizationCodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateOAuthAuthorizationCodeResponse() / CreateOAuthAuthorizationCodeResponse.new instead')
  static CreateOAuthAuthorizationCodeResponse create() =>
      CreateOAuthAuthorizationCodeResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateOAuthAuthorizationCodeResponse._();
  @$core.override
  CreateOAuthAuthorizationCodeResponse createEmptyInstance() =>
      CreateOAuthAuthorizationCodeResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateOAuthAuthorizationCodeResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              CreateOAuthAuthorizationCodeResponse>(
          CreateOAuthAuthorizationCodeResponse.$_createMessage);
  static CreateOAuthAuthorizationCodeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get redirectTo => $_getSZ(1);
  @$pb.TagNumber(2)
  set redirectTo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRedirectTo() => $_has(1);
  @$pb.TagNumber(2)
  void clearRedirectTo() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expiresAtMs => $_getI64(2);
  @$pb.TagNumber(3)
  set expiresAtMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpiresAtMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpiresAtMs() => $_clearField(3);
}

class ListOAuthGrantsRequest extends $pb.GeneratedMessage {
  factory ListOAuthGrantsRequest() => ListOAuthGrantsRequest._();

  ListOAuthGrantsRequest._();

  factory ListOAuthGrantsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListOAuthGrantsRequest()..mergeFromBuffer(data, registry);
  factory ListOAuthGrantsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListOAuthGrantsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListOAuthGrantsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListOAuthGrantsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOAuthGrantsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOAuthGrantsRequest copyWith(
          void Function(ListOAuthGrantsRequest) updates) =>
      super.copyWith((message) => updates(message as ListOAuthGrantsRequest))
          as ListOAuthGrantsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListOAuthGrantsRequest() / ListOAuthGrantsRequest.new instead')
  static ListOAuthGrantsRequest create() => ListOAuthGrantsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListOAuthGrantsRequest._();
  @$core.override
  ListOAuthGrantsRequest createEmptyInstance() => ListOAuthGrantsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListOAuthGrantsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListOAuthGrantsRequest>(
          ListOAuthGrantsRequest.$_createMessage);
  static ListOAuthGrantsRequest? _defaultInstance;
}

class ListOAuthGrantsResponse extends $pb.GeneratedMessage {
  factory ListOAuthGrantsResponse({
    $core.Iterable<OAuthGrantInfo>? grants,
  }) {
    final result = ListOAuthGrantsResponse._();
    if (grants != null) result.grants.addAll(grants);
    return result;
  }

  ListOAuthGrantsResponse._();

  factory ListOAuthGrantsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListOAuthGrantsResponse()..mergeFromBuffer(data, registry);
  factory ListOAuthGrantsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListOAuthGrantsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListOAuthGrantsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: ListOAuthGrantsResponse.$_createMessage)
    ..pPM<OAuthGrantInfo>(1, _omitFieldNames ? '' : 'grants',
        subBuilder: OAuthGrantInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOAuthGrantsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOAuthGrantsResponse copyWith(
          void Function(ListOAuthGrantsResponse) updates) =>
      super.copyWith((message) => updates(message as ListOAuthGrantsResponse))
          as ListOAuthGrantsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListOAuthGrantsResponse() / ListOAuthGrantsResponse.new instead')
  static ListOAuthGrantsResponse create() => ListOAuthGrantsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListOAuthGrantsResponse._();
  @$core.override
  ListOAuthGrantsResponse createEmptyInstance() => ListOAuthGrantsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListOAuthGrantsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListOAuthGrantsResponse>(
          ListOAuthGrantsResponse.$_createMessage);
  static ListOAuthGrantsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<OAuthGrantInfo> get grants => $_getList(0);
}

class RevokeOAuthGrantRequest extends $pb.GeneratedMessage {
  factory RevokeOAuthGrantRequest({
    $core.String? grantId,
  }) {
    final result = RevokeOAuthGrantRequest._();
    if (grantId != null) result.grantId = grantId;
    return result;
  }

  RevokeOAuthGrantRequest._();

  factory RevokeOAuthGrantRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeOAuthGrantRequest()..mergeFromBuffer(data, registry);
  factory RevokeOAuthGrantRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeOAuthGrantRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeOAuthGrantRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeOAuthGrantRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeOAuthGrantRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeOAuthGrantRequest copyWith(
          void Function(RevokeOAuthGrantRequest) updates) =>
      super.copyWith((message) => updates(message as RevokeOAuthGrantRequest))
          as RevokeOAuthGrantRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeOAuthGrantRequest() / RevokeOAuthGrantRequest.new instead')
  static RevokeOAuthGrantRequest create() => RevokeOAuthGrantRequest._();
  static $pb.GeneratedMessage $_createMessage() => RevokeOAuthGrantRequest._();
  @$core.override
  RevokeOAuthGrantRequest createEmptyInstance() => RevokeOAuthGrantRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeOAuthGrantRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeOAuthGrantRequest>(
          RevokeOAuthGrantRequest.$_createMessage);
  static RevokeOAuthGrantRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);
}

class RevokeOAuthGrantResponse extends $pb.GeneratedMessage {
  factory RevokeOAuthGrantResponse() => RevokeOAuthGrantResponse._();

  RevokeOAuthGrantResponse._();

  factory RevokeOAuthGrantResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeOAuthGrantResponse()..mergeFromBuffer(data, registry);
  factory RevokeOAuthGrantResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeOAuthGrantResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeOAuthGrantResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.hub.v1'),
      createEmptyInstance: RevokeOAuthGrantResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeOAuthGrantResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeOAuthGrantResponse copyWith(
          void Function(RevokeOAuthGrantResponse) updates) =>
      super.copyWith((message) => updates(message as RevokeOAuthGrantResponse))
          as RevokeOAuthGrantResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeOAuthGrantResponse() / RevokeOAuthGrantResponse.new instead')
  static RevokeOAuthGrantResponse create() => RevokeOAuthGrantResponse._();
  static $pb.GeneratedMessage $_createMessage() => RevokeOAuthGrantResponse._();
  @$core.override
  RevokeOAuthGrantResponse createEmptyInstance() =>
      RevokeOAuthGrantResponse._();
  @$core.pragma('dart2js:noInline')
  static RevokeOAuthGrantResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeOAuthGrantResponse>(
          RevokeOAuthGrantResponse.$_createMessage);
  static RevokeOAuthGrantResponse? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
