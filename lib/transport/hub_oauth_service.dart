/// `VerdorHub` OAuth2 Authorization Code + PKCE（`S256`）授权与令牌生命周期管理。
///
/// 依据 `design/0033` 与 `VerdorHub/internal/transport/oauth_http.go`：
/// - 公开客户端标识固定为 `verdor-mobile`；
/// - 同时支持移动端深链回调（`verdor://oauth/callback`）与本机回环回调
///   （`http://127.0.0.1:<port>/oauth/callback`）；
/// - 凭据对象仅在安全存储读写时反序列化，[toString] 严格脱敏，绝不打印任何 Token。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';

/// 移动端向 `VerdorHub` 注册的公开 OAuth2 客户端标识。
const String verdorMobileOAuthClientId = 'verdor-mobile';

/// 移动端深度链接标准 OAuth2 回调 URI（受 `VerdorHub` 白名单直接放行）。
const String verdorMobileDeepLinkRedirectUri = 'verdor://oauth/callback';

/// 鉴权模式：区分 OAuth2 授权会话与账号密码直登会话。
enum HubAuthKind {
  /// 浏览器 OAuth 2.0 + PKCE（`S256`）授权登录（`scope=oauth`）。
  oauth,

  /// 账号密码直接登录（`scope=full`）。
  password,
}

/// 已登录 `VerdorHub` 账号会话凭证快照。
class HubSessionRecord {
  /// 构造会话凭证记录。
  const HubSessionRecord({
    required this.hubUrl,
    required this.username,
    required this.accessToken,
    required this.accessExpiresMs,
    required this.refreshToken,
    required this.refreshExpiresMs,
    this.userId = '',
    this.role = '',
    this.grantId = '',
    this.authKind = HubAuthKind.oauth,
  });

  /// 归一化后的 Hub 基础地址（无尾随 `/`）。
  final String hubUrl;

  /// 登录账号用户名。
  final String username;

  /// 短期访问 JWT 令牌。
  final String accessToken;

  /// 访问令牌过期时间戳（Unix 毫秒）。
  final int accessExpiresMs;

  /// 可轮换的刷新令牌。
  final String refreshToken;

  /// 刷新令牌过期时间戳（Unix 毫秒）。
  final int refreshExpiresMs;

  /// 用户唯一标识。
  final String userId;

  /// 账号角色。
  final String role;

  /// OAuth2 授权记录 ID。
  final String grantId;

  /// 鉴权来源模式。
  final HubAuthKind authKind;

  /// 距访问令牌过期不足 30 秒时返回 `true`，提示调用方提前静默续期。
  bool get isAccessExpiringSoon {
    if (accessToken.isEmpty || accessExpiresMs <= 0) {
      return true;
    }
    return DateTime.now().millisecondsSinceEpoch >= accessExpiresMs - 30000;
  }

  /// 刷新令牌是否已彻底过期。
  bool get isRefreshExpired {
    if (refreshToken.isEmpty) {
      return true;
    }
    if (refreshExpiresMs <= 0) {
      return false;
    }
    return DateTime.now().millisecondsSinceEpoch >= refreshExpiresMs;
  }

  /// 序列化为 JSON 以写入硬件安全存储。
  Map<String, dynamic> toJson() => <String, dynamic>{
    'hubUrl': hubUrl,
    'username': username,
    'accessToken': accessToken,
    'accessExpiresMs': accessExpiresMs,
    'refreshToken': refreshToken,
    'refreshExpiresMs': refreshExpiresMs,
    'userId': userId,
    'role': role,
    'grantId': grantId,
    'authKind': authKind.name,
  };

  /// 从 JSON 还原会话凭证。
  factory HubSessionRecord.fromJson(Map<String, dynamic> json) {
    final kindRaw = json['authKind'] as String? ?? 'oauth';
    return HubSessionRecord(
      hubUrl: (json['hubUrl'] as String? ?? '').trim(),
      username: (json['username'] as String? ?? '').trim(),
      accessToken: (json['accessToken'] as String? ?? '').trim(),
      accessExpiresMs: (json['accessExpiresMs'] as num?)?.toInt() ?? 0,
      refreshToken: (json['refreshToken'] as String? ?? '').trim(),
      refreshExpiresMs: (json['refreshExpiresMs'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as String? ?? '').trim(),
      role: (json['role'] as String? ?? '').trim(),
      grantId: (json['grantId'] as String? ?? '').trim(),
      authKind: kindRaw == HubAuthKind.password.name
          ? HubAuthKind.password
          : HubAuthKind.oauth,
    );
  }

  @override
  String toString() =>
      'HubSessionRecord(hub=$hubUrl, user=$username, authKind=$authKind, access=<redacted>)';
}

/// 待完成浏览器回调兑换的 PKCE 授权上下文（可序列化持久化防切后台重建丢失）。
class PendingOAuthRequest {
  /// 构造待决 OAuth2 授权请求上下文。
  const PendingOAuthRequest({
    required this.hubUrl,
    required this.redirectUri,
    required this.authorizeUrl,
    required this.codeVerifier,
    required this.state,
    required this.deviceName,
    required this.platform,
    required this.createdAtMs,
  });

  /// 归一化后的 Hub 地址。
  final String hubUrl;

  /// 本次授权使用的回调地址（深链或本机回环）。
  final String redirectUri;

  /// 供系统浏览器打开的完整 `/oauth/authorize` 地址。
  final String authorizeUrl;

  /// 本地留存的 PKCE 明文校验器（禁止打印日志）。
  final String codeVerifier;

  /// 防 CSRF `state` 参数。
  final String state;

  /// 当前设备展示名。
  final String deviceName;

  /// 运行平台标签（如 `harmonyos/arm64`）。
  final String platform;

  /// 创建时间（Unix 毫秒）。
  final int createdAtMs;

  /// 序列化为 JSON 暂存于安全存储。
  Map<String, dynamic> toJson() => <String, dynamic>{
    'hubUrl': hubUrl,
    'redirectUri': redirectUri,
    'authorizeUrl': authorizeUrl,
    'codeVerifier': codeVerifier,
    'state': state,
    'deviceName': deviceName,
    'platform': platform,
    'createdAtMs': createdAtMs,
  };

  /// 从安全存储还原未完成的授权上下文。
  factory PendingOAuthRequest.fromJson(Map<String, dynamic> json) {
    return PendingOAuthRequest(
      hubUrl: (json['hubUrl'] as String? ?? '').trim(),
      redirectUri: (json['redirectUri'] as String? ?? '').trim(),
      authorizeUrl: (json['authorizeUrl'] as String? ?? '').trim(),
      codeVerifier: (json['codeVerifier'] as String? ?? '').trim(),
      state: (json['state'] as String? ?? '').trim(),
      deviceName: (json['deviceName'] as String? ?? '').trim(),
      platform: (json['platform'] as String? ?? '').trim(),
      createdAtMs: (json['createdAtMs'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  String toString() =>
      'PendingOAuthRequest(hub=$hubUrl, redirectUri=$redirectUri)';
}

/// RFC 7636 PKCE（`S256`）随机器与摘要对。
class OAuthPkcePair {
  /// 构造 PKCE 随机器。
  const OAuthPkcePair({
    required this.state,
    required this.codeVerifier,
    required this.codeChallenge,
  });

  /// 防 CSRF 随机状态。
  final String state;

  /// 明文校验器。
  final String codeVerifier;

  /// SHA-256 Base64URL 无填充摘要。
  final String codeChallenge;

  /// 使用安全随机源生成标准 `S256` PKCE 对。
  factory OAuthPkcePair.generate() {
    final rng = Random.secure();
    final verifierBytes = List<int>.generate(32, (_) => rng.nextInt(256));
    final stateBytes = List<int>.generate(16, (_) => rng.nextInt(256));
    final verifier = HubOAuthService._base64UrlNoPad(verifierBytes);
    final challenge = HubOAuthService._base64UrlNoPad(
      sha256.convert(ascii.encode(verifier)).bytes,
    );
    final state = HubOAuthService._base64UrlNoPad(stateBytes);
    return OAuthPkcePair(
      state: state,
      codeVerifier: verifier,
      codeChallenge: challenge,
    );
  }
}

/// `VerdorHub` OAuth2（PKCE）登录、回调拦截、Token 兑换与自动续期服务。
class HubOAuthService {
  /// 构造 OAuth2 服务（可选注入 [httpClient] 供单元测试替换网络客户端）。
  HubOAuthService({HttpClient Function()? httpClientFactory})
    : _httpClientFactory = httpClientFactory ?? HttpClient.new;

  final HttpClient Function() _httpClientFactory;
  HttpServer? _loopbackServer;

  /// 规范化用户输入的中继服务器地址。
  ///
  /// - 自动剔除尾部斜杠与路径片段外多余空白；
  /// - 若未携带协议头，回环/内网地址自动补 `http://`，域名默认补 `https://`。
  static Uri normalizeHubUri(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw const VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: '请输入服务器地址后再继续。',
      );
    }
    final withScheme = trimmed.contains('://')
        ? trimmed
        : (_looksLikeLocalAddress(trimmed)
              ? 'http://$trimmed'
              : 'https://$trimmed');
    final uri = Uri.tryParse(withScheme);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      throw const VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: '服务器地址格式无效，请检查后重试。',
      );
    }
    final cleanPath = uri.path.replaceAll(RegExp(r'/+$'), '');
    return uri.replace(path: cleanPath, query: null, fragment: null);
  }

  /// 根据 `Hub` 地址与返回路径生成安全的数据面 WebSocket 地址（`wss://` / `ws://`）。
  static Uri deriveRelayWsUri({
    required String hubEndpoint,
    required String relayWsPath,
    required String clientTicket,
  }) {
    final hub = normalizeHubUri(hubEndpoint);
    final wsScheme = hub.scheme == 'https' ? 'wss' : 'ws';
    final normalizedPath = relayWsPath.trim().startsWith('/')
        ? relayWsPath.trim()
        : '/${relayWsPath.trim()}';
    final basePath = hub.path.isEmpty ? '' : hub.path;
    return hub.replace(
      scheme: wsScheme,
      path: '$basePath$normalizedPath',
      queryParameters: <String, String>{'ticket': clientTicket},
    );
  }

  /// 获取当前运行平台标识（纯 Dart `dart:io`，零 Flutter 依赖）。
  static String currentPlatformTag() {
    if (Platform.isIOS) {
      return 'ios';
    }
    if (Platform.isAndroid) {
      return 'android';
    }
    if (Platform.isMacOS) {
      return 'macos';
    }
    if (Platform.operatingSystem.toLowerCase().contains('ohos')) {
      return 'harmonyos';
    }
    return Platform.operatingSystem;
  }

  /// 启动 OAuth2 + PKCE 授权准备。
  ///
  /// 当 [useLoopbackCallback] 为 `true` 时，绑定本机随机回环端口并注册回调监听器，
  /// 通过 [onLoopbackCode] 返回浏览器回跳捕获的一次性授权码或错误。
  Future<PendingOAuthRequest> prepareAuthorization({
    required String hubInput,
    bool useLoopbackCallback = false,
    String deviceName = '幽篁移动端',
    void Function(String code)? onLoopbackCode,
    void Function(VerdorError err)? onLoopbackError,
  }) async {
    await stopLoopbackListener();

    final hubUri = normalizeHubUri(hubInput);
    final pkce = OAuthPkcePair.generate();
    final platform = currentPlatformTag();
    var redirectUri = verdorMobileDeepLinkRedirectUri;

    if (useLoopbackCallback) {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      _loopbackServer = server;
      redirectUri = 'http://127.0.0.1:${server.port}/oauth/callback';
      unawaited(
        _serveLoopbackOnce(
          server: server,
          expectedState: pkce.state,
          onCode: onLoopbackCode,
          onError: onLoopbackError,
        ),
      );
    }

    final basePath = hubUri.path.isEmpty ? '' : hubUri.path;
    final authorizeUri = hubUri.replace(
      path: '$basePath/oauth/authorize',
      queryParameters: <String, String>{
        'client_id': verdorMobileOAuthClientId,
        'redirect_uri': redirectUri,
        'response_type': 'code',
        'code_challenge': pkce.codeChallenge,
        'code_challenge_method': 'S256',
        'state': pkce.state,
        'scope': 'oauth',
        'device_name': deviceName.trim().isEmpty ? '幽篁移动端' : deviceName.trim(),
        'platform': platform,
      },
    );

    return PendingOAuthRequest(
      hubUrl: hubUri.toString(),
      redirectUri: redirectUri,
      authorizeUrl: authorizeUri.toString(),
      codeVerifier: pkce.codeVerifier,
      state: pkce.state,
      deviceName: deviceName,
      platform: platform,
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// 校验回调 URI（或用户手动粘贴的完整回调串/授权码），提取一次性授权码。
  String extractAuthorizationCode({
    required String rawInput,
    required String expectedState,
  }) {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '请输入回调链接或授权码。',
      );
    }

    // 兼容直接粘贴一次性 `vhuba_` 授权码的场景。
    if (!trimmed.contains('://') && !trimmed.contains('code=')) {
      return trimmed;
    }

    final parsed = Uri.tryParse(trimmed);
    if (parsed == null) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '回调链接格式无效，请确认已完整复制。',
      );
    }
    final state = parsed.queryParameters['state'] ?? '';
    if (expectedState.isNotEmpty && !_constantTimeEquals(state, expectedState)) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '授权安全校验未通过，请重新发起登录。',
      );
    }
    final err = parsed.queryParameters['error'];
    if (err != null && err.isNotEmpty) {
      final desc = parsed.queryParameters['error_description'] ?? '授权已取消或被拒绝';
      throw VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '登录授权未完成：$desc',
        detail: 'oauth error=$err desc=$desc',
      );
    }
    final code = (parsed.queryParameters['code'] ?? '').trim();
    if (code.isEmpty) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '回调参数中缺少授权码，请重试。',
      );
    }
    return code;
  }

  /// 调用 `POST /oauth/token`（`authorization_code` + PKCE `code_verifier`）换取正式会话令牌。
  Future<HubSessionRecord> exchangeAuthorizationCode({
    required PendingOAuthRequest pending,
    required String code,
  }) async {
    final hubUri = normalizeHubUri(pending.hubUrl);
    final basePath = hubUri.path.isEmpty ? '' : hubUri.path;
    final tokenUri = hubUri.replace(path: '$basePath/oauth/token');
    return _postTokenEndpoint(
      hubUrl: pending.hubUrl,
      tokenUri: tokenUri,
      formFields: <String, String>{
        'grant_type': 'authorization_code',
        'client_id': verdorMobileOAuthClientId,
        'code': code.trim(),
        'redirect_uri': pending.redirectUri,
        'code_verifier': pending.codeVerifier,
        'platform': pending.platform,
      },
      fallbackUsername: '',
      authKind: HubAuthKind.oauth,
    );
  }

  /// 调用 `POST /oauth/token`（`refresh_token`）轮换并续期 OAuth2 会话令牌。
  Future<HubSessionRecord> refreshOAuthSession(HubSessionRecord current) async {
    final hubUri = normalizeHubUri(current.hubUrl);
    final basePath = hubUri.path.isEmpty ? '' : hubUri.path;
    final tokenUri = hubUri.replace(path: '$basePath/oauth/token');
    return _postTokenEndpoint(
      hubUrl: current.hubUrl,
      tokenUri: tokenUri,
      formFields: <String, String>{
        'grant_type': 'refresh_token',
        'refresh_token': current.refreshToken,
      },
      fallbackUsername: current.username,
      authKind: HubAuthKind.oauth,
    );
  }

  /// 主动退出时尽力调用 `POST /oauth/revoke` 吊销远端刷新令牌（不抛出阻塞异常）。
  Future<void> revokeSessionBestEffort(HubSessionRecord current) async {
    if (current.refreshToken.isEmpty) {
      return;
    }
    final client = _httpClientFactory()
      ..connectionTimeout = const Duration(seconds: 4);
    try {
      final hubUri = normalizeHubUri(current.hubUrl);
      final basePath = hubUri.path.isEmpty ? '' : hubUri.path;
      final revokeUri = hubUri.replace(path: '$basePath/oauth/revoke');
      final req = await client.postUrl(revokeUri);
      req.headers.set(
        HttpHeaders.contentTypeHeader,
        'application/x-www-form-urlencoded',
      );
      req.write('token=${Uri.encodeQueryComponent(current.refreshToken)}');
      final resp = await req.close().timeout(const Duration(seconds: 4));
      await resp.drain<void>();
    } catch (_) {
      // 吊销尽力而为，不阻断本地凭证清理。
    } finally {
      client.close(force: true);
    }
  }

  /// 释放可能尚在监听的本地回环回调服务器。
  Future<void> stopLoopbackListener() async {
    final server = _loopbackServer;
    _loopbackServer = null;
    if (server != null) {
      await server.close(force: true);
    }
  }

  // ==========================================================================
  // 私有网络请求与回环 HTTP 服务逻辑
  // ==========================================================================

  Future<HubSessionRecord> _postTokenEndpoint({
    required String hubUrl,
    required Uri tokenUri,
    required Map<String, String> formFields,
    required String fallbackUsername,
    required HubAuthKind authKind,
  }) async {
    final client = _httpClientFactory()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.postUrl(tokenUri);
      req.headers.set(
        HttpHeaders.contentTypeHeader,
        'application/x-www-form-urlencoded',
      );
      req.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final encodedBody = formFields.entries
          .map(
            (e) =>
                '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}',
          )
          .join('&');
      req.write(encodedBody);

      final resp = await req.close().timeout(const Duration(seconds: 15));
      final bodyText = await utf8.decodeStream(resp);
      final dynamic decoded = jsonDecode(bodyText);
      if (decoded is! Map<String, dynamic>) {
        throw const VerdorError(
          kind: VerdorErrorKind.unknown,
          userMessage: '服务端返回了无法识别的授权响应。',
        );
      }
      if (resp.statusCode != HttpStatus.ok) {
        final errCode = decoded['error'] as String? ?? '';
        final errDesc = decoded['error_description'] as String? ?? '授权验证失败';
        final isGrantInvalid =
            errCode == 'invalid_grant' ||
            errCode == 'access_denied' ||
            resp.statusCode == HttpStatus.unauthorized;
        throw VerdorError(
          kind: isGrantInvalid
              ? VerdorErrorKind.unauthorized
              : VerdorErrorKind.unknown,
          userMessage: isGrantInvalid
              ? '授权已失效或被拒绝，请重新登录账号。'
              : '登录未成功：$errDesc',
          detail: 'HTTP ${resp.statusCode} $errCode: $errDesc',
        );
      }

      final accessToken = (decoded['access_token'] as String? ?? '').trim();
      final refreshToken = (decoded['refresh_token'] as String? ?? '').trim();
      if (accessToken.isEmpty || refreshToken.isEmpty) {
        throw const VerdorError(
          kind: VerdorErrorKind.unauthorized,
          userMessage: '服务器未返回有效登录凭据，请重试。',
        );
      }

      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final expiresInSec = (decoded['expires_in'] as num?)?.toInt() ?? 900;
      final accessExpiresMs =
          (decoded['access_expires_ms'] as num?)?.toInt() ??
          (nowMs + expiresInSec * 1000);
      final refreshExpiresMs =
          (decoded['refresh_expires_ms'] as num?)?.toInt() ?? 0;

      return HubSessionRecord(
        hubUrl: hubUrl,
        username: (decoded['username'] as String? ?? fallbackUsername).trim(),
        accessToken: accessToken,
        accessExpiresMs: accessExpiresMs,
        refreshToken: refreshToken,
        refreshExpiresMs: refreshExpiresMs,
        userId: (decoded['user_id'] as String? ?? '').trim(),
        role: (decoded['role'] as String? ?? '').trim(),
        grantId: (decoded['grant_id'] as String? ?? '').trim(),
        authKind: authKind,
      );
    } on VerdorError {
      rethrow;
    } on SocketException catch (e) {
      throw VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '无法连接服务器，请检查网络或服务器地址是否正确。',
        detail: '$e',
      );
    } on TimeoutException {
      throw const VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '连接服务器超时，请稍后重试。',
      );
    } on FormatException catch (e) {
      throw VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: '服务端授权响应解析失败，请确认填写的是中继服务器地址。',
        detail: '$e',
      );
    } finally {
      client.close(force: true);
    }
  }

  Future<void> _serveLoopbackOnce({
    required HttpServer server,
    required String expectedState,
    void Function(String code)? onCode,
    void Function(VerdorError err)? onError,
  }) async {
    try {
      await for (final req in server) {
        if (req.uri.path != '/oauth/callback') {
          req.response.statusCode = HttpStatus.notFound;
          await req.response.close();
          continue;
        }
        try {
          final code = extractAuthorizationCode(
            rawInput: req.uri.toString(),
            expectedState: expectedState,
          );
          await _writeLoopbackHtml(
            req.response,
            HttpStatus.ok,
            '授权成功',
            '幽篁移动端已完成身份授权，您可以关闭此网页并返回应用。',
          );
          onCode?.call(code);
          await stopLoopbackListener();
          return;
        } on VerdorError catch (err) {
          await _writeLoopbackHtml(
            req.response,
            HttpStatus.badRequest,
            '授权未完成',
            err.userMessage,
          );
          onError?.call(err);
          await stopLoopbackListener();
          return;
        }
      }
    } catch (_) {
      // 监听被主动关闭时静默退出。
    }
  }

  Future<void> _writeLoopbackHtml(
    HttpResponse response,
    int statusCode,
    String title,
    String message,
  ) async {
    response.statusCode = statusCode;
    response.headers.set(
      HttpHeaders.contentTypeHeader,
      'text/html; charset=utf-8',
    );
    response.headers.set(HttpHeaders.cacheControlHeader, 'no-store');
    response.write(
      '<!DOCTYPE html><html lang="zh-CN"><head><meta charset="utf-8">'
      '<meta name="viewport" content="width=device-width,initial-scale=1">'
      '<title>$title</title><style>body{font-family:-apple-system,sans-serif;'
      'background:#f7f8f6;color:#111311;display:flex;align-items:center;'
      'justify-content:center;min-height:100vh;margin:0;padding:24px;}'
      '.card{background:#fff;border-radius:20px;padding:28px;max-width:380px;'
      'box-shadow:0 8px 30px rgba(0,0,0,.06);}h1{font-size:18px;margin:0 0 8px;}'
      'p{font-size:14px;color:#555;line-height:1.6;margin:0;}</style></head>'
      '<body><div class="card"><h1>$title</h1><p>$message</p></div></body></html>',
    );
    await response.close();
  }

  static bool _looksLikeLocalAddress(String input) {
    final lower = input.toLowerCase();
    return lower.startsWith('127.') ||
        lower.startsWith('localhost') ||
        lower.startsWith('[::1]') ||
        lower.startsWith('10.') ||
        lower.startsWith('192.168.') ||
        lower.startsWith('100.');
  }

  static String _base64UrlNoPad(List<int> bytes) {
    return base64Url.encode(bytes).replaceAll('=', '');
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
