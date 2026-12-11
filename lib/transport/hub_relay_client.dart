/// `VerdorHub` 控制面客户端（支持 gRPC h2 与 Connect JSON HTTP/1.1 自动回退）。
///
/// 依据 `design/0004`、`design/0033` 与 `design/0018`：
/// - 若远端 Hub 或其前端反代支持 HTTP/2 gRPC，优先通过 `verdor.hub.v1` 生成 Stub 通信；
/// - 若遇只代理 HTTP/1.1 的 Nginx/Cloudflare 反代导致 HTTP/2 建连失败，自动无缝切至
///   `VerdorHub` 同端口原生支持的 Connect JSON（`POST /verdor.hub.v1.<Service>/<Method>`）。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/hub/v1/hub.pbgrpc.dart' as hubv1;
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';

/// `VerdorHub` 节点目录、账密/MFA 登录与中继会话申请客户端。
class HubRelayClient {
  /// 使用已有 gRPC 通道构造客户端（用于集成测试或复用的 HTTP/2 通道）。
  HubRelayClient(
    grpc_api.ClientChannel channel, {
    this.httpFallbackBaseUri,
    HttpClient Function()? httpClientFactory,
  }) : _auth = hubv1.AuthServiceClient(channel),
       _mfa = hubv1.MfaServiceClient(channel),
       _directory = hubv1.NodeDirectoryServiceClient(channel),
       _ownedChannel = null,
       _httpClientFactory = httpClientFactory ?? HttpClient.new;

  /// 根据 `VerdorHub` 地址构造自适应客户端（gRPC HTTP/2 + Connect HTTP/1.1 自动回退）。
  factory HubRelayClient.connect(
    String hubEndpoint, {
    HttpClient Function()? httpClientFactory,
  }) {
    final hubUri = HubOAuthService.normalizeHubUri(hubEndpoint);
    final channel = GrpcChannelFactory.createHubChannel(hubUri);
    return HubRelayClient._owned(
      channel: channel,
      httpFallbackBaseUri: hubUri,
      httpClientFactory: httpClientFactory ?? HttpClient.new,
    );
  }

  HubRelayClient._owned({
    required ClientChannel channel,
    required Uri this.httpFallbackBaseUri,
    required this._httpClientFactory,
  }) : _auth = hubv1.AuthServiceClient(channel),
       _mfa = hubv1.MfaServiceClient(channel),
       _directory = hubv1.NodeDirectoryServiceClient(channel),
       _ownedChannel = channel;

  final hubv1.AuthServiceClient _auth;
  final hubv1.MfaServiceClient _mfa;
  final hubv1.NodeDirectoryServiceClient _directory;
  final ClientChannel? _ownedChannel;

  /// Connect JSON HTTP/1.1 回退基地址（可为空）。
  final Uri? httpFallbackBaseUri;
  final HttpClient Function() _httpClientFactory;
  static final Set<String> _connectPreferredHubs = <String>{};
  bool _preferConnectFallback = false;

  /// 查询 Hub 策略与 MFA 要求。
  Future<hubv1.GetServerPolicyResponse> getServerPolicy() async {
    return _callWithConnectFallback<hubv1.GetServerPolicyResponse>(
      rpcCall: () => _auth.getServerPolicy(
        hubv1.GetServerPolicyRequest(),
        options: _rpcCallOptions(),
      ),
      serviceName: 'verdor.hub.v1.AuthService',
      methodName: 'GetServerPolicy',
      requestBody: const <String, dynamic>{},
      fromConnectJson: (m) => hubv1.GetServerPolicyResponse(
        hubVersion: m['hubVersion'] as String? ?? '',
        ownerInitialized: m['ownerInitialized'] as bool? ?? false,
      ),
    );
  }

  /// 使用账号密码登录 `VerdorHub`（支持返回 `mfaRequired` 临时票据）。
  Future<hubv1.LoginResponse> login({
    required String username,
    required String password,
  }) async {
    return _callWithConnectFallback<hubv1.LoginResponse>(
      rpcCall: () => _auth.login(
        hubv1.LoginRequest(username: username, password: password),
        options: _rpcCallOptions(),
      ),
      serviceName: 'verdor.hub.v1.AuthService',
      methodName: 'Login',
      requestBody: <String, dynamic>{
        'username': username,
        'password': password,
      },
      fromConnectJson: (m) {
        final tokensMap = m['tokens'] as Map<String, dynamic>?;
        return hubv1.LoginResponse(
          mfaRequired: m['mfaRequired'] as bool? ?? false,
          mfaSetupRequired: m['mfaSetupRequired'] as bool? ?? false,
          mfaToken: m['mfaToken'] as String? ?? '',
          mfaExpiresMs: _parseInt64(m['mfaExpiresMs']),
          tokens: tokensMap == null ? null : _parseAuthTokens(tokensMap),
        );
      },
    );
  }

  /// 使用 6 位 TOTP 动态码完成二次验证登录。
  Future<hubv1.AuthTokens> verifyTotp({
    required String mfaToken,
    required String code,
  }) async {
    final resp = await _callWithConnectFallback<hubv1.VerifyTotpResponse>(
      rpcCall: () => _mfa.verifyTotp(
        hubv1.VerifyTotpRequest(code: code.trim()),
        options: _rpcCallOptions(accessToken: mfaToken),
      ),
      serviceName: 'verdor.hub.v1.MfaService',
      methodName: 'VerifyTotp',
      accessToken: mfaToken,
      requestBody: <String, dynamic>{'code': code.trim()},
      fromConnectJson: (m) => hubv1.VerifyTotpResponse(
        tokens: m['tokens'] is Map<String, dynamic>
            ? _parseAuthTokens(m['tokens'] as Map<String, dynamic>)
            : null,
      ),
    );
    return resp.tokens;
  }

  /// 使用 `RefreshToken` 轮换刷新会话令牌。
  Future<hubv1.AuthTokens> refreshToken({required String refreshToken}) async {
    final resp = await _callWithConnectFallback<hubv1.RefreshTokenResponse>(
      rpcCall: () => _auth.refreshToken(
        hubv1.RefreshTokenRequest(refreshToken: refreshToken),
        options: _rpcCallOptions(),
      ),
      serviceName: 'verdor.hub.v1.AuthService',
      methodName: 'RefreshToken',
      requestBody: <String, dynamic>{'refreshToken': refreshToken},
      fromConnectJson: (m) => hubv1.RefreshTokenResponse(
        tokens: m['tokens'] is Map<String, dynamic>
            ? _parseAuthTokens(m['tokens'] as Map<String, dynamic>)
            : null,
      ),
    );
    return resp.tokens;
  }

  /// 列举当前账号名下已登记的远端 Daemon 节点列表。
  Future<List<hubv1.NodeInfo>> listMyNodes({required String accessToken}) async {
    final resp = await _callWithConnectFallback<hubv1.ListMyNodesResponse>(
      rpcCall: () => _directory.listMyNodes(
        hubv1.ListMyNodesRequest(),
        options: _rpcCallOptions(accessToken: accessToken),
      ),
      serviceName: 'verdor.hub.v1.NodeDirectoryService',
      methodName: 'ListMyNodes',
      accessToken: accessToken,
      requestBody: const <String, dynamic>{},
      fromConnectJson: (m) {
        final rawNodes = m['nodes'] as List<dynamic>? ?? const <dynamic>[];
        return hubv1.ListMyNodesResponse(
          nodes: rawNodes.whereType<Map<String, dynamic>>().map((n) {
            final pubB64 = n['daemonStaticPubkey'] as String? ?? '';
            return hubv1.NodeInfo(
              daemonId: n['daemonId'] as String? ?? '',
              hostname: n['hostname'] as String? ?? '',
              osArch: n['osArch'] as String? ?? '',
              daemonStaticPubkey: pubB64.isEmpty
                  ? const <int>[]
                  : base64Decode(pubB64),
              pubkeyFingerprint: n['pubkeyFingerprint'] as String? ?? '',
              online: n['online'] as bool? ?? false,
              lastSeenUnixMs: _parseInt64(n['lastSeenUnixMs']),
              relayTokenId: n['relayTokenId'] as String? ?? '',
            );
          }).toList(growable: false),
        );
      },
    );
    return resp.nodes;
  }

  /// 为指定 [daemonId] 申请一次性中继票据与目标端 X25519 公钥。
  Future<hubv1.OpenRelaySessionResponse> openRelaySession({
    required String accessToken,
    required String daemonId,
  }) async {
    return _callWithConnectFallback<hubv1.OpenRelaySessionResponse>(
      rpcCall: () => _directory.openRelaySession(
        hubv1.OpenRelaySessionRequest(daemonId: daemonId),
        options: _rpcCallOptions(accessToken: accessToken),
      ),
      serviceName: 'verdor.hub.v1.NodeDirectoryService',
      methodName: 'OpenRelaySession',
      accessToken: accessToken,
      requestBody: <String, dynamic>{'daemonId': daemonId},
      fromConnectJson: (m) {
        final pubB64 = m['daemonStaticPubkey'] as String? ?? '';
        return hubv1.OpenRelaySessionResponse(
          sessionId: m['sessionId'] as String? ?? '',
          clientTicket: m['clientTicket'] as String? ?? '',
          daemonStaticPubkey: pubB64.isEmpty
              ? const <int>[]
              : base64Decode(pubB64),
          pubkeyFingerprint: m['pubkeyFingerprint'] as String? ?? '',
          relayWsPath: m['relayWsPath'] as String? ?? '/bridge/v1/relay/client',
          expiresAtUnixMs: _parseInt64(m['expiresAtUnixMs']),
        );
      },
    );
  }

  /// 关闭自持有的底层 gRPC 通道。
  Future<void> close() async {
    final owned = _ownedChannel;
    if (owned != null) {
      await owned.shutdown();
    }
  }

  CallOptions _rpcCallOptions({String? accessToken}) {
    final timeout = httpFallbackBaseUri != null
        ? const Duration(milliseconds: 900)
        : const Duration(seconds: 12);
    return CallOptions(
      timeout: timeout,
      metadata: accessToken == null
          ? null
          : <String, String>{'authorization': 'Bearer $accessToken'},
    );
  }

  Future<T> _callWithConnectFallback<T>({
    required Future<T> Function() rpcCall,
    required String serviceName,
    required String methodName,
    required Map<String, dynamic> requestBody,
    required T Function(Map<String, dynamic> json) fromConnectJson,
    String? accessToken,
  }) async {
    final hubKey = httpFallbackBaseUri?.toString();
    if (hubKey != null &&
        (_preferConnectFallback || _connectPreferredHubs.contains(hubKey))) {
      return _callConnectJson<T>(
        serviceName: serviceName,
        methodName: methodName,
        requestBody: requestBody,
        fromConnectJson: fromConnectJson,
        accessToken: accessToken,
      );
    }
    try {
      return await rpcCall();
    } on GrpcError catch (e) {
      if (hubKey != null && _shouldFallbackToConnect(e)) {
        final result = await _callConnectJson<T>(
          serviceName: serviceName,
          methodName: methodName,
          requestBody: requestBody,
          fromConnectJson: fromConnectJson,
          accessToken: accessToken,
        );
        _preferConnectFallback = true;
        _connectPreferredHubs.add(hubKey);
        return result;
      }
      throw _mapGrpcError(e);
    } on SocketException catch (e) {
      throw VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '无法连接中继服务器，请确认网络畅通后重试。',
        detail: '$e',
      );
    }
  }

  bool _shouldFallbackToConnect(GrpcError e) {
    return e.code == StatusCode.unavailable ||
        e.code == StatusCode.deadlineExceeded ||
        e.code == StatusCode.unknown ||
        e.code == StatusCode.unimplemented ||
        e.code == StatusCode.internal;
  }

  Future<T> _callConnectJson<T>({
    required String serviceName,
    required String methodName,
    required Map<String, dynamic> requestBody,
    required T Function(Map<String, dynamic> json) fromConnectJson,
    String? accessToken,
  }) async {
    final base = httpFallbackBaseUri!;
    final basePath = base.path.isEmpty ? '' : base.path;
    final endpoint = base.replace(path: '$basePath/$serviceName/$methodName');
    final client = _httpClientFactory()
      ..connectionTimeout = const Duration(seconds: 12);
    try {
      final req = await client.postUrl(endpoint);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      req.headers.set('Connect-Protocol-Version', '1');
      if (accessToken != null && accessToken.isNotEmpty) {
        req.headers.set(
          HttpHeaders.authorizationHeader,
          'Bearer $accessToken',
        );
      }
      req.write(jsonEncode(requestBody));

      final resp = await req.close().timeout(const Duration(seconds: 12));
      final body = await utf8.decodeStream(resp);
      final dynamic decoded = body.trim().isEmpty
          ? <String, dynamic>{}
          : jsonDecode(body);
      final map = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{};

      if (resp.statusCode != HttpStatus.ok) {
        final code = (map['code'] as String? ?? '').toLowerCase();
        final msg = map['message'] as String? ?? '请求被服务器拒绝';
        final unauth =
            resp.statusCode == HttpStatus.unauthorized ||
            code == 'unauthenticated' ||
            code == 'permission_denied';
        throw VerdorError(
          kind: unauth ? VerdorErrorKind.unauthorized : VerdorErrorKind.unknown,
          userMessage: unauth ? '登录凭据已失效，请重新登录账号。' : msg,
          detail: 'Connect HTTP ${resp.statusCode} [$code] $msg',
        );
      }
      return fromConnectJson(map);
    } on VerdorError {
      rethrow;
    } on SocketException catch (e) {
      throw VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '无法连接中继服务器，请确认网络或服务器地址。',
        detail: '$e',
      );
    } finally {
      client.close(force: true);
    }
  }

  VerdorError _mapGrpcError(GrpcError e) {
    if (e.code == StatusCode.unauthenticated ||
        e.code == StatusCode.permissionDenied) {
      return VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '登录授权已过期或被撤销，请重新授权登录。',
        detail: '${e.codeName}: ${e.message}',
      );
    }
    if (e.code == StatusCode.unavailable || e.code == StatusCode.deadlineExceeded) {
      return VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '当前无法连接到目标主机或中继服务器。',
        detail: '${e.codeName}: ${e.message}',
      );
    }
    return VerdorError(
      kind: VerdorErrorKind.unknown,
      userMessage: (e.message ?? '').isNotEmpty ? e.message! : '操作未成功，请稍后重试。',
      detail: '${e.codeName}: ${e.message}',
    );
  }

  static Int64 _parseInt64(dynamic raw) {
    if (raw is int) {
      return Int64(raw);
    }
    if (raw is String && raw.isNotEmpty) {
      return Int64.parseInt(raw);
    }
    return Int64.ZERO;
  }

  static hubv1.AuthTokens _parseAuthTokens(Map<String, dynamic> m) {
    final userMap = m['user'] as Map<String, dynamic>?;
    return hubv1.AuthTokens(
      accessToken: m['accessToken'] as String? ?? '',
      accessExpiresMs: _parseInt64(m['accessExpiresMs']),
      refreshToken: m['refreshToken'] as String? ?? '',
      refreshExpiresMs: _parseInt64(m['refreshExpiresMs']),
      user: userMap == null
          ? null
          : hubv1.UserProfile(
              userId: userMap['userId'] as String? ?? '',
              username: userMap['username'] as String? ?? '',
              role: userMap['role'] as String? ?? '',
            ),
    );
  }
}
