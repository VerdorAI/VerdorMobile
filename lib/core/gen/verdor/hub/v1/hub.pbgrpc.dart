// This is a generated file - do not edit.
//
// Generated from verdor/hub/v1/hub.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'hub.pb.dart' as $0;

export 'hub.pb.dart';

/// AuthService 提供 VerdorHub 账号策略查询、注册、登录、令牌轮换与改密接口。
@$pb.GrpcServiceName('verdor.hub.v1.AuthService')
class AuthServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  AuthServiceClient(super.channel, {super.options, super.interceptors});

  /// 查询当前 Hub 部署策略（开放注册 / 唯一账号模式、是否已初始化主账号、MFA 策略与 Passkey 可用性）。
  $grpc.ResponseFuture<$0.GetServerPolicyResponse> getServerPolicy(
    $0.GetServerPolicyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getServerPolicy, request, options: options);
  }

  /// 注册新账号；当部署策略为唯一账号模式时返回 PERMISSION_DENIED。
  $grpc.ResponseFuture<$0.RegisterResponse> register(
    $0.RegisterRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$register, request, options: options);
  }

  /// 使用用户名与密码登录，根据 MFA 策略返回正式令牌对或受限 MFA 临时票据。
  $grpc.ResponseFuture<$0.LoginResponse> login(
    $0.LoginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$login, request, options: options);
  }

  /// 使用未吊销的 Refresh Token 轮换获取新令牌对；重放已使用令牌将吊销整族。
  $grpc.ResponseFuture<$0.RefreshTokenResponse> refreshToken(
    $0.RefreshTokenRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$refreshToken, request, options: options);
  }

  /// 主动登出并吊销提交的 Refresh Token。
  $grpc.ResponseFuture<$0.LogoutResponse> logout(
    $0.LogoutRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$logout, request, options: options);
  }

  /// 修改当前登录账号密码并吊销名下全部历史 Refresh Token。
  $grpc.ResponseFuture<$0.ChangePasswordResponse> changePassword(
    $0.ChangePasswordRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$changePassword, request, options: options);
  }

  // method descriptors

  static final _$getServerPolicy =
      $grpc.ClientMethod<$0.GetServerPolicyRequest, $0.GetServerPolicyResponse>(
          '/verdor.hub.v1.AuthService/GetServerPolicy',
          ($0.GetServerPolicyRequest value) => value.writeToBuffer(),
          $0.GetServerPolicyResponse.fromBuffer);
  static final _$register =
      $grpc.ClientMethod<$0.RegisterRequest, $0.RegisterResponse>(
          '/verdor.hub.v1.AuthService/Register',
          ($0.RegisterRequest value) => value.writeToBuffer(),
          $0.RegisterResponse.fromBuffer);
  static final _$login = $grpc.ClientMethod<$0.LoginRequest, $0.LoginResponse>(
      '/verdor.hub.v1.AuthService/Login',
      ($0.LoginRequest value) => value.writeToBuffer(),
      $0.LoginResponse.fromBuffer);
  static final _$refreshToken =
      $grpc.ClientMethod<$0.RefreshTokenRequest, $0.RefreshTokenResponse>(
          '/verdor.hub.v1.AuthService/RefreshToken',
          ($0.RefreshTokenRequest value) => value.writeToBuffer(),
          $0.RefreshTokenResponse.fromBuffer);
  static final _$logout =
      $grpc.ClientMethod<$0.LogoutRequest, $0.LogoutResponse>(
          '/verdor.hub.v1.AuthService/Logout',
          ($0.LogoutRequest value) => value.writeToBuffer(),
          $0.LogoutResponse.fromBuffer);
  static final _$changePassword =
      $grpc.ClientMethod<$0.ChangePasswordRequest, $0.ChangePasswordResponse>(
          '/verdor.hub.v1.AuthService/ChangePassword',
          ($0.ChangePasswordRequest value) => value.writeToBuffer(),
          $0.ChangePasswordResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.AuthService')
abstract class AuthServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.AuthService';

  AuthServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.GetServerPolicyRequest,
            $0.GetServerPolicyResponse>(
        'GetServerPolicy',
        getServerPolicy_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetServerPolicyRequest.fromBuffer(value),
        ($0.GetServerPolicyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RegisterRequest, $0.RegisterResponse>(
        'Register',
        register_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RegisterRequest.fromBuffer(value),
        ($0.RegisterResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.LoginRequest, $0.LoginResponse>(
        'Login',
        login_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LoginRequest.fromBuffer(value),
        ($0.LoginResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RefreshTokenRequest, $0.RefreshTokenResponse>(
            'RefreshToken',
            refreshToken_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RefreshTokenRequest.fromBuffer(value),
            ($0.RefreshTokenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.LogoutRequest, $0.LogoutResponse>(
        'Logout',
        logout_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LogoutRequest.fromBuffer(value),
        ($0.LogoutResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ChangePasswordRequest,
            $0.ChangePasswordResponse>(
        'ChangePassword',
        changePassword_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ChangePasswordRequest.fromBuffer(value),
        ($0.ChangePasswordResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetServerPolicyResponse> getServerPolicy_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetServerPolicyRequest> $request) async {
    return getServerPolicy($call, await $request);
  }

  $async.Future<$0.GetServerPolicyResponse> getServerPolicy(
      $grpc.ServiceCall call, $0.GetServerPolicyRequest request);

  $async.Future<$0.RegisterResponse> register_Pre($grpc.ServiceCall $call,
      $async.Future<$0.RegisterRequest> $request) async {
    return register($call, await $request);
  }

  $async.Future<$0.RegisterResponse> register(
      $grpc.ServiceCall call, $0.RegisterRequest request);

  $async.Future<$0.LoginResponse> login_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.LoginRequest> $request) async {
    return login($call, await $request);
  }

  $async.Future<$0.LoginResponse> login(
      $grpc.ServiceCall call, $0.LoginRequest request);

  $async.Future<$0.RefreshTokenResponse> refreshToken_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RefreshTokenRequest> $request) async {
    return refreshToken($call, await $request);
  }

  $async.Future<$0.RefreshTokenResponse> refreshToken(
      $grpc.ServiceCall call, $0.RefreshTokenRequest request);

  $async.Future<$0.LogoutResponse> logout_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.LogoutRequest> $request) async {
    return logout($call, await $request);
  }

  $async.Future<$0.LogoutResponse> logout(
      $grpc.ServiceCall call, $0.LogoutRequest request);

  $async.Future<$0.ChangePasswordResponse> changePassword_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ChangePasswordRequest> $request) async {
    return changePassword($call, await $request);
  }

  $async.Future<$0.ChangePasswordResponse> changePassword(
      $grpc.ServiceCall call, $0.ChangePasswordRequest request);
}

/// MfaService 提供二次验证（TOTP、WebAuthn Passkey 与一次性恢复码）绑定、验证与管理接口。
@$pb.GrpcServiceName('verdor.hub.v1.MfaService')
class MfaServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  MfaServiceClient(super.channel, {super.options, super.interceptors});

  /// 查询当前账号 MFA 状态（允许 full / mfa_verify / mfa_enroll 三态令牌调用）。
  $grpc.ResponseFuture<$0.GetMfaStatusResponse> getMfaStatus(
    $0.GetMfaStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMfaStatus, request, options: options);
  }

  /// 启动 TOTP 绑定，返回 Base32 密钥与 otpauth URI。
  $grpc.ResponseFuture<$0.BeginTotpEnrollResponse> beginTotpEnroll(
    $0.BeginTotpEnrollRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$beginTotpEnroll, request, options: options);
  }

  /// 提交 6 位动态码确认 TOTP 绑定；若由 mfa_enroll 令牌触发则同时签发正式令牌与 10 组一次性恢复码。
  $grpc.ResponseFuture<$0.ConfirmTotpEnrollResponse> confirmTotpEnroll(
    $0.ConfirmTotpEnrollRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$confirmTotpEnroll, request, options: options);
  }

  /// 关闭 TOTP；当策略强制且无其它活跃因子时拒绝。
  $grpc.ResponseFuture<$0.DisableTotpResponse> disableTotp(
    $0.DisableTotpRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$disableTotp, request, options: options);
  }

  /// 登录二步验证：校验 6 位 TOTP 码并签发正式会话令牌。
  $grpc.ResponseFuture<$0.VerifyTotpResponse> verifyTotp(
    $0.VerifyTotpRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$verifyTotp, request, options: options);
  }

  /// 登录二步验证：消费一次性恢复码并签发正式会话令牌。
  $grpc.ResponseFuture<$0.VerifyRecoveryCodeResponse> verifyRecoveryCode(
    $0.VerifyRecoveryCodeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$verifyRecoveryCode, request, options: options);
  }

  /// 启动 WebAuthn Passkey 注册，返回标准 CreationOptions JSON。
  $grpc.ResponseFuture<$0.BeginPasskeyRegisterResponse> beginPasskeyRegister(
    $0.BeginPasskeyRegisterRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$beginPasskeyRegister, request, options: options);
  }

  /// 完成 WebAuthn Passkey 注册并持久化公钥凭据。
  $grpc.ResponseFuture<$0.FinishPasskeyRegisterResponse> finishPasskeyRegister(
    $0.FinishPasskeyRegisterRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$finishPasskeyRegister, request, options: options);
  }

  /// 启动 WebAuthn Passkey 登录验证，返回标准 RequestOptions JSON。
  $grpc.ResponseFuture<$0.BeginPasskeyLoginResponse> beginPasskeyLogin(
    $0.BeginPasskeyLoginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$beginPasskeyLogin, request, options: options);
  }

  /// 完成 WebAuthn Passkey 登录验证并签发正式会话令牌。
  $grpc.ResponseFuture<$0.FinishPasskeyLoginResponse> finishPasskeyLogin(
    $0.FinishPasskeyLoginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$finishPasskeyLogin, request, options: options);
  }

  /// 删除指定 Passkey；当策略强制且无其它活跃因子时拒绝。
  $grpc.ResponseFuture<$0.DeletePasskeyResponse> deletePasskey(
    $0.DeletePasskeyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deletePasskey, request, options: options);
  }

  /// 重新签发 10 组一次性恢复码（需 full 令牌与当前密码或 TOTP 二次确认）。
  $grpc.ResponseFuture<$0.RegenerateRecoveryCodesResponse>
      regenerateRecoveryCodes(
    $0.RegenerateRecoveryCodesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$regenerateRecoveryCodes, request,
        options: options);
  }

  // method descriptors

  static final _$getMfaStatus =
      $grpc.ClientMethod<$0.GetMfaStatusRequest, $0.GetMfaStatusResponse>(
          '/verdor.hub.v1.MfaService/GetMfaStatus',
          ($0.GetMfaStatusRequest value) => value.writeToBuffer(),
          $0.GetMfaStatusResponse.fromBuffer);
  static final _$beginTotpEnroll =
      $grpc.ClientMethod<$0.BeginTotpEnrollRequest, $0.BeginTotpEnrollResponse>(
          '/verdor.hub.v1.MfaService/BeginTotpEnroll',
          ($0.BeginTotpEnrollRequest value) => value.writeToBuffer(),
          $0.BeginTotpEnrollResponse.fromBuffer);
  static final _$confirmTotpEnroll = $grpc.ClientMethod<
          $0.ConfirmTotpEnrollRequest, $0.ConfirmTotpEnrollResponse>(
      '/verdor.hub.v1.MfaService/ConfirmTotpEnroll',
      ($0.ConfirmTotpEnrollRequest value) => value.writeToBuffer(),
      $0.ConfirmTotpEnrollResponse.fromBuffer);
  static final _$disableTotp =
      $grpc.ClientMethod<$0.DisableTotpRequest, $0.DisableTotpResponse>(
          '/verdor.hub.v1.MfaService/DisableTotp',
          ($0.DisableTotpRequest value) => value.writeToBuffer(),
          $0.DisableTotpResponse.fromBuffer);
  static final _$verifyTotp =
      $grpc.ClientMethod<$0.VerifyTotpRequest, $0.VerifyTotpResponse>(
          '/verdor.hub.v1.MfaService/VerifyTotp',
          ($0.VerifyTotpRequest value) => value.writeToBuffer(),
          $0.VerifyTotpResponse.fromBuffer);
  static final _$verifyRecoveryCode = $grpc.ClientMethod<
          $0.VerifyRecoveryCodeRequest, $0.VerifyRecoveryCodeResponse>(
      '/verdor.hub.v1.MfaService/VerifyRecoveryCode',
      ($0.VerifyRecoveryCodeRequest value) => value.writeToBuffer(),
      $0.VerifyRecoveryCodeResponse.fromBuffer);
  static final _$beginPasskeyRegister = $grpc.ClientMethod<
          $0.BeginPasskeyRegisterRequest, $0.BeginPasskeyRegisterResponse>(
      '/verdor.hub.v1.MfaService/BeginPasskeyRegister',
      ($0.BeginPasskeyRegisterRequest value) => value.writeToBuffer(),
      $0.BeginPasskeyRegisterResponse.fromBuffer);
  static final _$finishPasskeyRegister = $grpc.ClientMethod<
          $0.FinishPasskeyRegisterRequest, $0.FinishPasskeyRegisterResponse>(
      '/verdor.hub.v1.MfaService/FinishPasskeyRegister',
      ($0.FinishPasskeyRegisterRequest value) => value.writeToBuffer(),
      $0.FinishPasskeyRegisterResponse.fromBuffer);
  static final _$beginPasskeyLogin = $grpc.ClientMethod<
          $0.BeginPasskeyLoginRequest, $0.BeginPasskeyLoginResponse>(
      '/verdor.hub.v1.MfaService/BeginPasskeyLogin',
      ($0.BeginPasskeyLoginRequest value) => value.writeToBuffer(),
      $0.BeginPasskeyLoginResponse.fromBuffer);
  static final _$finishPasskeyLogin = $grpc.ClientMethod<
          $0.FinishPasskeyLoginRequest, $0.FinishPasskeyLoginResponse>(
      '/verdor.hub.v1.MfaService/FinishPasskeyLogin',
      ($0.FinishPasskeyLoginRequest value) => value.writeToBuffer(),
      $0.FinishPasskeyLoginResponse.fromBuffer);
  static final _$deletePasskey =
      $grpc.ClientMethod<$0.DeletePasskeyRequest, $0.DeletePasskeyResponse>(
          '/verdor.hub.v1.MfaService/DeletePasskey',
          ($0.DeletePasskeyRequest value) => value.writeToBuffer(),
          $0.DeletePasskeyResponse.fromBuffer);
  static final _$regenerateRecoveryCodes = $grpc.ClientMethod<
          $0.RegenerateRecoveryCodesRequest,
          $0.RegenerateRecoveryCodesResponse>(
      '/verdor.hub.v1.MfaService/RegenerateRecoveryCodes',
      ($0.RegenerateRecoveryCodesRequest value) => value.writeToBuffer(),
      $0.RegenerateRecoveryCodesResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.MfaService')
abstract class MfaServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.MfaService';

  MfaServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.GetMfaStatusRequest, $0.GetMfaStatusResponse>(
            'GetMfaStatus',
            getMfaStatus_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetMfaStatusRequest.fromBuffer(value),
            ($0.GetMfaStatusResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BeginTotpEnrollRequest,
            $0.BeginTotpEnrollResponse>(
        'BeginTotpEnroll',
        beginTotpEnroll_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BeginTotpEnrollRequest.fromBuffer(value),
        ($0.BeginTotpEnrollResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ConfirmTotpEnrollRequest,
            $0.ConfirmTotpEnrollResponse>(
        'ConfirmTotpEnroll',
        confirmTotpEnroll_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ConfirmTotpEnrollRequest.fromBuffer(value),
        ($0.ConfirmTotpEnrollResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DisableTotpRequest, $0.DisableTotpResponse>(
            'DisableTotp',
            disableTotp_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DisableTotpRequest.fromBuffer(value),
            ($0.DisableTotpResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.VerifyTotpRequest, $0.VerifyTotpResponse>(
        'VerifyTotp',
        verifyTotp_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.VerifyTotpRequest.fromBuffer(value),
        ($0.VerifyTotpResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.VerifyRecoveryCodeRequest,
            $0.VerifyRecoveryCodeResponse>(
        'VerifyRecoveryCode',
        verifyRecoveryCode_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.VerifyRecoveryCodeRequest.fromBuffer(value),
        ($0.VerifyRecoveryCodeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BeginPasskeyRegisterRequest,
            $0.BeginPasskeyRegisterResponse>(
        'BeginPasskeyRegister',
        beginPasskeyRegister_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BeginPasskeyRegisterRequest.fromBuffer(value),
        ($0.BeginPasskeyRegisterResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.FinishPasskeyRegisterRequest,
            $0.FinishPasskeyRegisterResponse>(
        'FinishPasskeyRegister',
        finishPasskeyRegister_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.FinishPasskeyRegisterRequest.fromBuffer(value),
        ($0.FinishPasskeyRegisterResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BeginPasskeyLoginRequest,
            $0.BeginPasskeyLoginResponse>(
        'BeginPasskeyLogin',
        beginPasskeyLogin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BeginPasskeyLoginRequest.fromBuffer(value),
        ($0.BeginPasskeyLoginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.FinishPasskeyLoginRequest,
            $0.FinishPasskeyLoginResponse>(
        'FinishPasskeyLogin',
        finishPasskeyLogin_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.FinishPasskeyLoginRequest.fromBuffer(value),
        ($0.FinishPasskeyLoginResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeletePasskeyRequest, $0.DeletePasskeyResponse>(
            'DeletePasskey',
            deletePasskey_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeletePasskeyRequest.fromBuffer(value),
            ($0.DeletePasskeyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RegenerateRecoveryCodesRequest,
            $0.RegenerateRecoveryCodesResponse>(
        'RegenerateRecoveryCodes',
        regenerateRecoveryCodes_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RegenerateRecoveryCodesRequest.fromBuffer(value),
        ($0.RegenerateRecoveryCodesResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetMfaStatusResponse> getMfaStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetMfaStatusRequest> $request) async {
    return getMfaStatus($call, await $request);
  }

  $async.Future<$0.GetMfaStatusResponse> getMfaStatus(
      $grpc.ServiceCall call, $0.GetMfaStatusRequest request);

  $async.Future<$0.BeginTotpEnrollResponse> beginTotpEnroll_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BeginTotpEnrollRequest> $request) async {
    return beginTotpEnroll($call, await $request);
  }

  $async.Future<$0.BeginTotpEnrollResponse> beginTotpEnroll(
      $grpc.ServiceCall call, $0.BeginTotpEnrollRequest request);

  $async.Future<$0.ConfirmTotpEnrollResponse> confirmTotpEnroll_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ConfirmTotpEnrollRequest> $request) async {
    return confirmTotpEnroll($call, await $request);
  }

  $async.Future<$0.ConfirmTotpEnrollResponse> confirmTotpEnroll(
      $grpc.ServiceCall call, $0.ConfirmTotpEnrollRequest request);

  $async.Future<$0.DisableTotpResponse> disableTotp_Pre($grpc.ServiceCall $call,
      $async.Future<$0.DisableTotpRequest> $request) async {
    return disableTotp($call, await $request);
  }

  $async.Future<$0.DisableTotpResponse> disableTotp(
      $grpc.ServiceCall call, $0.DisableTotpRequest request);

  $async.Future<$0.VerifyTotpResponse> verifyTotp_Pre($grpc.ServiceCall $call,
      $async.Future<$0.VerifyTotpRequest> $request) async {
    return verifyTotp($call, await $request);
  }

  $async.Future<$0.VerifyTotpResponse> verifyTotp(
      $grpc.ServiceCall call, $0.VerifyTotpRequest request);

  $async.Future<$0.VerifyRecoveryCodeResponse> verifyRecoveryCode_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.VerifyRecoveryCodeRequest> $request) async {
    return verifyRecoveryCode($call, await $request);
  }

  $async.Future<$0.VerifyRecoveryCodeResponse> verifyRecoveryCode(
      $grpc.ServiceCall call, $0.VerifyRecoveryCodeRequest request);

  $async.Future<$0.BeginPasskeyRegisterResponse> beginPasskeyRegister_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BeginPasskeyRegisterRequest> $request) async {
    return beginPasskeyRegister($call, await $request);
  }

  $async.Future<$0.BeginPasskeyRegisterResponse> beginPasskeyRegister(
      $grpc.ServiceCall call, $0.BeginPasskeyRegisterRequest request);

  $async.Future<$0.FinishPasskeyRegisterResponse> finishPasskeyRegister_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.FinishPasskeyRegisterRequest> $request) async {
    return finishPasskeyRegister($call, await $request);
  }

  $async.Future<$0.FinishPasskeyRegisterResponse> finishPasskeyRegister(
      $grpc.ServiceCall call, $0.FinishPasskeyRegisterRequest request);

  $async.Future<$0.BeginPasskeyLoginResponse> beginPasskeyLogin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BeginPasskeyLoginRequest> $request) async {
    return beginPasskeyLogin($call, await $request);
  }

  $async.Future<$0.BeginPasskeyLoginResponse> beginPasskeyLogin(
      $grpc.ServiceCall call, $0.BeginPasskeyLoginRequest request);

  $async.Future<$0.FinishPasskeyLoginResponse> finishPasskeyLogin_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.FinishPasskeyLoginRequest> $request) async {
    return finishPasskeyLogin($call, await $request);
  }

  $async.Future<$0.FinishPasskeyLoginResponse> finishPasskeyLogin(
      $grpc.ServiceCall call, $0.FinishPasskeyLoginRequest request);

  $async.Future<$0.DeletePasskeyResponse> deletePasskey_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeletePasskeyRequest> $request) async {
    return deletePasskey($call, await $request);
  }

  $async.Future<$0.DeletePasskeyResponse> deletePasskey(
      $grpc.ServiceCall call, $0.DeletePasskeyRequest request);

  $async.Future<$0.RegenerateRecoveryCodesResponse> regenerateRecoveryCodes_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RegenerateRecoveryCodesRequest> $request) async {
    return regenerateRecoveryCodes($call, await $request);
  }

  $async.Future<$0.RegenerateRecoveryCodesResponse> regenerateRecoveryCodes(
      $grpc.ServiceCall call, $0.RegenerateRecoveryCodesRequest request);
}

/// RelayTokenService 管理账号名下已兑换签发的长期 vhub_ 节点令牌（仅支持列表查询与吊销；
/// 所有长期 vhub_ 令牌统一经由 DaemonPairingService 临时密钥兑换产生，不支持手动创建）。
@$pb.GrpcServiceName('verdor.hub.v1.RelayTokenService')
class RelayTokenServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  RelayTokenServiceClient(super.channel, {super.options, super.interceptors});

  /// 列出当前账号名下全部长期节点令牌的脱敏元数据。
  $grpc.ResponseFuture<$0.ListRelayTokensResponse> listRelayTokens(
    $0.ListRelayTokensRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listRelayTokens, request, options: options);
  }

  /// 吊销指定令牌并立即踢下线所有凭该令牌在线的 Daemon 控制连接与宿主机远程访问。
  $grpc.ResponseFuture<$0.RevokeRelayTokenResponse> revokeRelayToken(
    $0.RevokeRelayTokenRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeRelayToken, request, options: options);
  }

  // method descriptors

  static final _$listRelayTokens =
      $grpc.ClientMethod<$0.ListRelayTokensRequest, $0.ListRelayTokensResponse>(
          '/verdor.hub.v1.RelayTokenService/ListRelayTokens',
          ($0.ListRelayTokensRequest value) => value.writeToBuffer(),
          $0.ListRelayTokensResponse.fromBuffer);
  static final _$revokeRelayToken = $grpc.ClientMethod<
          $0.RevokeRelayTokenRequest, $0.RevokeRelayTokenResponse>(
      '/verdor.hub.v1.RelayTokenService/RevokeRelayToken',
      ($0.RevokeRelayTokenRequest value) => value.writeToBuffer(),
      $0.RevokeRelayTokenResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.RelayTokenService')
abstract class RelayTokenServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.RelayTokenService';

  RelayTokenServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ListRelayTokensRequest,
            $0.ListRelayTokensResponse>(
        'ListRelayTokens',
        listRelayTokens_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListRelayTokensRequest.fromBuffer(value),
        ($0.ListRelayTokensResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeRelayTokenRequest,
            $0.RevokeRelayTokenResponse>(
        'RevokeRelayToken',
        revokeRelayToken_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RevokeRelayTokenRequest.fromBuffer(value),
        ($0.RevokeRelayTokenResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListRelayTokensResponse> listRelayTokens_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListRelayTokensRequest> $request) async {
    return listRelayTokens($call, await $request);
  }

  $async.Future<$0.ListRelayTokensResponse> listRelayTokens(
      $grpc.ServiceCall call, $0.ListRelayTokensRequest request);

  $async.Future<$0.RevokeRelayTokenResponse> revokeRelayToken_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeRelayTokenRequest> $request) async {
    return revokeRelayToken($call, await $request);
  }

  $async.Future<$0.RevokeRelayTokenResponse> revokeRelayToken(
      $grpc.ServiceCall call, $0.RevokeRelayTokenRequest request);
}

/// NodeDirectoryService 管理账号名下 Daemon 节点目录与一次性零知识中继会话票据。
@$pb.GrpcServiceName('verdor.hub.v1.NodeDirectoryService')
class NodeDirectoryServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  NodeDirectoryServiceClient(super.channel,
      {super.options, super.interceptors});

  /// 列出当前账号名下所有已登记节点（融合持久化记录与实时在线状态）。
  $grpc.ResponseFuture<$0.ListMyNodesResponse> listMyNodes(
    $0.ListMyNodesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listMyNodes, request, options: options);
  }

  /// 解绑并删除当前账号名下指定节点记录，同时立即踢下线在线控制连接。
  $grpc.ResponseFuture<$0.RemoveMyNodeResponse> removeMyNode(
    $0.RemoveMyNodeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$removeMyNode, request, options: options);
  }

  /// 申请接入指定在线节点，返回短期一次性 client_ticket 与目标端 Curve25519 公钥。
  $grpc.ResponseFuture<$0.OpenRelaySessionResponse> openRelaySession(
    $0.OpenRelaySessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$openRelaySession, request, options: options);
  }

  // method descriptors

  static final _$listMyNodes =
      $grpc.ClientMethod<$0.ListMyNodesRequest, $0.ListMyNodesResponse>(
          '/verdor.hub.v1.NodeDirectoryService/ListMyNodes',
          ($0.ListMyNodesRequest value) => value.writeToBuffer(),
          $0.ListMyNodesResponse.fromBuffer);
  static final _$removeMyNode =
      $grpc.ClientMethod<$0.RemoveMyNodeRequest, $0.RemoveMyNodeResponse>(
          '/verdor.hub.v1.NodeDirectoryService/RemoveMyNode',
          ($0.RemoveMyNodeRequest value) => value.writeToBuffer(),
          $0.RemoveMyNodeResponse.fromBuffer);
  static final _$openRelaySession = $grpc.ClientMethod<
          $0.OpenRelaySessionRequest, $0.OpenRelaySessionResponse>(
      '/verdor.hub.v1.NodeDirectoryService/OpenRelaySession',
      ($0.OpenRelaySessionRequest value) => value.writeToBuffer(),
      $0.OpenRelaySessionResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.NodeDirectoryService')
abstract class NodeDirectoryServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.NodeDirectoryService';

  NodeDirectoryServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.ListMyNodesRequest, $0.ListMyNodesResponse>(
            'ListMyNodes',
            listMyNodes_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListMyNodesRequest.fromBuffer(value),
            ($0.ListMyNodesResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RemoveMyNodeRequest, $0.RemoveMyNodeResponse>(
            'RemoveMyNode',
            removeMyNode_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RemoveMyNodeRequest.fromBuffer(value),
            ($0.RemoveMyNodeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OpenRelaySessionRequest,
            $0.OpenRelaySessionResponse>(
        'OpenRelaySession',
        openRelaySession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.OpenRelaySessionRequest.fromBuffer(value),
        ($0.OpenRelaySessionResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListMyNodesResponse> listMyNodes_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListMyNodesRequest> $request) async {
    return listMyNodes($call, await $request);
  }

  $async.Future<$0.ListMyNodesResponse> listMyNodes(
      $grpc.ServiceCall call, $0.ListMyNodesRequest request);

  $async.Future<$0.RemoveMyNodeResponse> removeMyNode_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RemoveMyNodeRequest> $request) async {
    return removeMyNode($call, await $request);
  }

  $async.Future<$0.RemoveMyNodeResponse> removeMyNode(
      $grpc.ServiceCall call, $0.RemoveMyNodeRequest request);

  $async.Future<$0.OpenRelaySessionResponse> openRelaySession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.OpenRelaySessionRequest> $request) async {
    return openRelaySession($call, await $request);
  }

  $async.Future<$0.OpenRelaySessionResponse> openRelaySession(
      $grpc.ServiceCall call, $0.OpenRelaySessionRequest request);
}

/// DaemonPairingService 管理唯一节点令牌的临时签发与长期兑换（vhubn_ 临时码 → 长期 vhub_ 令牌）。
@$pb.GrpcServiceName('verdor.hub.v1.DaemonPairingService')
class DaemonPairingServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  DaemonPairingServiceClient(super.channel,
      {super.options, super.interceptors});

  /// 创建短期一次性节点临时接入码；前端据此拼接为 https://<hub-host>#<plaintext_code> 供一键复制。
  $grpc.ResponseFuture<$0.CreateDaemonPairingLinkResponse>
      createDaemonPairingLink(
    $0.CreateDaemonPairingLinkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createDaemonPairingLink, request,
        options: options);
  }

  /// 列出当前账号名下全部节点临时配对链接（脱敏前缀、兑换状态与关联长期令牌 ID）。
  $grpc.ResponseFuture<$0.ListDaemonPairingLinksResponse>
      listDaemonPairingLinks(
    $0.ListDaemonPairingLinksRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listDaemonPairingLinks, request,
        options: options);
  }

  /// 主动吊销尚未兑换的节点临时接入码。
  $grpc.ResponseFuture<$0.RevokeDaemonPairingLinkResponse>
      revokeDaemonPairingLink(
    $0.RevokeDaemonPairingLinkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeDaemonPairingLink, request,
        options: options);
  }

  /// 免前置登录接口：宿主机 Daemon/Desktop/CLI 粘贴临时链接后原子核销，兑换并返还唯一长期 vhub_ 节点令牌。
  $grpc.ResponseFuture<$0.ExchangeDaemonPairingKeyResponse>
      exchangeDaemonPairingKey(
    $0.ExchangeDaemonPairingKeyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$exchangeDaemonPairingKey, request,
        options: options);
  }

  // method descriptors

  static final _$createDaemonPairingLink = $grpc.ClientMethod<
          $0.CreateDaemonPairingLinkRequest,
          $0.CreateDaemonPairingLinkResponse>(
      '/verdor.hub.v1.DaemonPairingService/CreateDaemonPairingLink',
      ($0.CreateDaemonPairingLinkRequest value) => value.writeToBuffer(),
      $0.CreateDaemonPairingLinkResponse.fromBuffer);
  static final _$listDaemonPairingLinks = $grpc.ClientMethod<
          $0.ListDaemonPairingLinksRequest, $0.ListDaemonPairingLinksResponse>(
      '/verdor.hub.v1.DaemonPairingService/ListDaemonPairingLinks',
      ($0.ListDaemonPairingLinksRequest value) => value.writeToBuffer(),
      $0.ListDaemonPairingLinksResponse.fromBuffer);
  static final _$revokeDaemonPairingLink = $grpc.ClientMethod<
          $0.RevokeDaemonPairingLinkRequest,
          $0.RevokeDaemonPairingLinkResponse>(
      '/verdor.hub.v1.DaemonPairingService/RevokeDaemonPairingLink',
      ($0.RevokeDaemonPairingLinkRequest value) => value.writeToBuffer(),
      $0.RevokeDaemonPairingLinkResponse.fromBuffer);
  static final _$exchangeDaemonPairingKey = $grpc.ClientMethod<
          $0.ExchangeDaemonPairingKeyRequest,
          $0.ExchangeDaemonPairingKeyResponse>(
      '/verdor.hub.v1.DaemonPairingService/ExchangeDaemonPairingKey',
      ($0.ExchangeDaemonPairingKeyRequest value) => value.writeToBuffer(),
      $0.ExchangeDaemonPairingKeyResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.DaemonPairingService')
abstract class DaemonPairingServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.DaemonPairingService';

  DaemonPairingServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CreateDaemonPairingLinkRequest,
            $0.CreateDaemonPairingLinkResponse>(
        'CreateDaemonPairingLink',
        createDaemonPairingLink_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateDaemonPairingLinkRequest.fromBuffer(value),
        ($0.CreateDaemonPairingLinkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListDaemonPairingLinksRequest,
            $0.ListDaemonPairingLinksResponse>(
        'ListDaemonPairingLinks',
        listDaemonPairingLinks_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListDaemonPairingLinksRequest.fromBuffer(value),
        ($0.ListDaemonPairingLinksResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeDaemonPairingLinkRequest,
            $0.RevokeDaemonPairingLinkResponse>(
        'RevokeDaemonPairingLink',
        revokeDaemonPairingLink_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RevokeDaemonPairingLinkRequest.fromBuffer(value),
        ($0.RevokeDaemonPairingLinkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ExchangeDaemonPairingKeyRequest,
            $0.ExchangeDaemonPairingKeyResponse>(
        'ExchangeDaemonPairingKey',
        exchangeDaemonPairingKey_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ExchangeDaemonPairingKeyRequest.fromBuffer(value),
        ($0.ExchangeDaemonPairingKeyResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CreateDaemonPairingLinkResponse> createDaemonPairingLink_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateDaemonPairingLinkRequest> $request) async {
    return createDaemonPairingLink($call, await $request);
  }

  $async.Future<$0.CreateDaemonPairingLinkResponse> createDaemonPairingLink(
      $grpc.ServiceCall call, $0.CreateDaemonPairingLinkRequest request);

  $async.Future<$0.ListDaemonPairingLinksResponse> listDaemonPairingLinks_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListDaemonPairingLinksRequest> $request) async {
    return listDaemonPairingLinks($call, await $request);
  }

  $async.Future<$0.ListDaemonPairingLinksResponse> listDaemonPairingLinks(
      $grpc.ServiceCall call, $0.ListDaemonPairingLinksRequest request);

  $async.Future<$0.RevokeDaemonPairingLinkResponse> revokeDaemonPairingLink_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeDaemonPairingLinkRequest> $request) async {
    return revokeDaemonPairingLink($call, await $request);
  }

  $async.Future<$0.RevokeDaemonPairingLinkResponse> revokeDaemonPairingLink(
      $grpc.ServiceCall call, $0.RevokeDaemonPairingLinkRequest request);

  $async.Future<$0.ExchangeDaemonPairingKeyResponse>
      exchangeDaemonPairingKey_Pre($grpc.ServiceCall $call,
          $async.Future<$0.ExchangeDaemonPairingKeyRequest> $request) async {
    return exchangeDaemonPairingKey($call, await $request);
  }

  $async.Future<$0.ExchangeDaemonPairingKeyResponse> exchangeDaemonPairingKey(
      $grpc.ServiceCall call, $0.ExchangeDaemonPairingKeyRequest request);
}

/// OAuthService 管理面向纯控制端（无本地 Daemon 配对的 Desktop、CLI 与未来移动端）的自建 OAuth2（PKCE）授权。
@$pb.GrpcServiceName('verdor.hub.v1.OAuthService')
class OAuthServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  OAuthServiceClient(super.channel, {super.options, super.interceptors});

  /// [full] 在 Hub Web 授权确认页签发一次性 OAuth2 授权码，并返回完整回调 redirect_to。
  $grpc.ResponseFuture<$0.CreateOAuthAuthorizationCodeResponse>
      createOAuthAuthorizationCode(
    $0.CreateOAuthAuthorizationCodeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createOAuthAuthorizationCode, request,
        options: options);
  }

  /// [full] 列出当前账号名下全部已授权的 OAuth2 控制端设备会话。
  $grpc.ResponseFuture<$0.ListOAuthGrantsResponse> listOAuthGrants(
    $0.ListOAuthGrantsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listOAuthGrants, request, options: options);
  }

  /// [full] 吊销指定控制端的 OAuth2 授权（连带作废关联 Refresh Token 并即时阻断访问）。
  $grpc.ResponseFuture<$0.RevokeOAuthGrantResponse> revokeOAuthGrant(
    $0.RevokeOAuthGrantRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeOAuthGrant, request, options: options);
  }

  // method descriptors

  static final _$createOAuthAuthorizationCode = $grpc.ClientMethod<
          $0.CreateOAuthAuthorizationCodeRequest,
          $0.CreateOAuthAuthorizationCodeResponse>(
      '/verdor.hub.v1.OAuthService/CreateOAuthAuthorizationCode',
      ($0.CreateOAuthAuthorizationCodeRequest value) => value.writeToBuffer(),
      $0.CreateOAuthAuthorizationCodeResponse.fromBuffer);
  static final _$listOAuthGrants =
      $grpc.ClientMethod<$0.ListOAuthGrantsRequest, $0.ListOAuthGrantsResponse>(
          '/verdor.hub.v1.OAuthService/ListOAuthGrants',
          ($0.ListOAuthGrantsRequest value) => value.writeToBuffer(),
          $0.ListOAuthGrantsResponse.fromBuffer);
  static final _$revokeOAuthGrant = $grpc.ClientMethod<
          $0.RevokeOAuthGrantRequest, $0.RevokeOAuthGrantResponse>(
      '/verdor.hub.v1.OAuthService/RevokeOAuthGrant',
      ($0.RevokeOAuthGrantRequest value) => value.writeToBuffer(),
      $0.RevokeOAuthGrantResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.hub.v1.OAuthService')
abstract class OAuthServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.hub.v1.OAuthService';

  OAuthServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CreateOAuthAuthorizationCodeRequest,
            $0.CreateOAuthAuthorizationCodeResponse>(
        'CreateOAuthAuthorizationCode',
        createOAuthAuthorizationCode_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateOAuthAuthorizationCodeRequest.fromBuffer(value),
        ($0.CreateOAuthAuthorizationCodeResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListOAuthGrantsRequest,
            $0.ListOAuthGrantsResponse>(
        'ListOAuthGrants',
        listOAuthGrants_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListOAuthGrantsRequest.fromBuffer(value),
        ($0.ListOAuthGrantsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeOAuthGrantRequest,
            $0.RevokeOAuthGrantResponse>(
        'RevokeOAuthGrant',
        revokeOAuthGrant_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RevokeOAuthGrantRequest.fromBuffer(value),
        ($0.RevokeOAuthGrantResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CreateOAuthAuthorizationCodeResponse>
      createOAuthAuthorizationCode_Pre(
          $grpc.ServiceCall $call,
          $async.Future<$0.CreateOAuthAuthorizationCodeRequest>
              $request) async {
    return createOAuthAuthorizationCode($call, await $request);
  }

  $async.Future<$0.CreateOAuthAuthorizationCodeResponse>
      createOAuthAuthorizationCode($grpc.ServiceCall call,
          $0.CreateOAuthAuthorizationCodeRequest request);

  $async.Future<$0.ListOAuthGrantsResponse> listOAuthGrants_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListOAuthGrantsRequest> $request) async {
    return listOAuthGrants($call, await $request);
  }

  $async.Future<$0.ListOAuthGrantsResponse> listOAuthGrants(
      $grpc.ServiceCall call, $0.ListOAuthGrantsRequest request);

  $async.Future<$0.RevokeOAuthGrantResponse> revokeOAuthGrant_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeOAuthGrantRequest> $request) async {
    return revokeOAuthGrant($call, await $request);
  }

  $async.Future<$0.RevokeOAuthGrantResponse> revokeOAuthGrant(
      $grpc.ServiceCall call, $0.RevokeOAuthGrantRequest request);
}
