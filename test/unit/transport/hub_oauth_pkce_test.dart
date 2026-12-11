/// `VerdorHub` OAuth2（PKCE S256）授权、刷新、吊销与 Connect JSON 回退纯 Dart 单测。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';

void main() {
  group('HubOAuthService URL 推导与 PKCE S256 契约', () {
    test('normalizeHubUri 与 deriveRelayWsUri 正确映射协议与查询票据', () {
      expect(
        HubOAuthService.normalizeHubUri('hub.verdor.dev/').toString(),
        equals('https://hub.verdor.dev'),
      );
      expect(
        HubOAuthService.normalizeHubUri('127.0.0.1:8080/').toString(),
        equals('http://127.0.0.1:8080'),
      );
      expect(
        HubOAuthService.deriveRelayWsUri(
          hubEndpoint: 'https://hub.verdor.dev',
          relayWsPath: '/bridge/v1/relay/client',
          clientTicket: 't+1/2',
        ).toString(),
        equals('wss://hub.verdor.dev/bridge/v1/relay/client?ticket=t%2B1%2F2'),
      );
    });

    test('OAuthPkcePair.generate 符合 RFC 7636 S256 挑战摘要格式', () {
      final pkce = OAuthPkcePair.generate();
      expect(pkce.codeVerifier.length, greaterThanOrEqualTo(43));
      final recomputed = base64Url
          .encode(sha256.convert(ascii.encode(pkce.codeVerifier)).bytes)
          .replaceAll('=', '');
      expect(pkce.codeChallenge, equals(recomputed));
    });
  });

  group('真实本地 HttpServer 模拟 VerdorHub OAuth2 与 Connect RPC 回退', () {
    late HttpServer hubHttp;
    late String hubUrl;
    var revokeCalled = false;

    setUpAll(() async {
      hubHttp = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      hubUrl = 'http://127.0.0.1:${hubHttp.port}';

      hubHttp.listen((HttpRequest req) async {
        final path = req.uri.path;
        final body = await utf8.decodeStream(req);
        if (path == '/oauth/token') {
          final form = Uri.splitQueryString(body);
          final grantType = form['grant_type'];
          if (grantType == 'authorization_code') {
            if (form['client_id'] != verdorMobileOAuthClientId ||
                form['code'] != 'vhuba_test_code') {
              req.response.statusCode = HttpStatus.badRequest;
              req.response.write(jsonEncode(<String, String>{
                'error': 'invalid_grant',
                'error_description': 'code mismatch',
              }));
              await req.response.close();
              return;
            }
            req.response.statusCode = HttpStatus.ok;
            req.response.write(jsonEncode(<String, dynamic>{
              'access_token': 'oauth-access-1',
              'token_type': 'Bearer',
              'expires_in': 900,
              'access_expires_ms':
                  DateTime.now().millisecondsSinceEpoch + 900 * 1000,
              'refresh_token': 'oauth-refresh-1',
              'refresh_expires_ms':
                  DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
              'scope': 'relay',
              'grant_id': 'grant-mobile-1',
              'user_id': 'u-1',
              'username': 'xiao_lfeng',
              'role': 'owner',
            }));
            await req.response.close();
            return;
          }
          if (grantType == 'refresh_token') {
            req.response.statusCode = HttpStatus.ok;
            req.response.write(jsonEncode(<String, dynamic>{
              'access_token': 'oauth-access-2',
              'token_type': 'Bearer',
              'expires_in': 900,
              'access_expires_ms':
                  DateTime.now().millisecondsSinceEpoch + 900 * 1000,
              'refresh_token': 'oauth-refresh-2',
              'refresh_expires_ms':
                  DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
              'scope': 'relay',
              'grant_id': 'grant-mobile-1',
              'user_id': 'u-1',
              'username': 'xiao_lfeng',
              'role': 'owner',
            }));
            await req.response.close();
            return;
          }
        } else if (path == '/oauth/revoke') {
          revokeCalled = true;
          req.response.statusCode = HttpStatus.ok;
          req.response.write('{"revoked":true}');
          await req.response.close();
          return;
        } else if (path == '/verdor.hub.v1.NodeDirectoryService/ListMyNodes') {
          req.response.statusCode = HttpStatus.ok;
          req.response.headers.contentType = ContentType.json;
          req.response.write(jsonEncode(<String, dynamic>{
            'nodes': <Map<String, dynamic>>[
              <String, dynamic>{
                'daemonId': 'mbp-real-1',
                'hostname': 'MacBook-Pro',
                'osArch': 'darwin/arm64',
                'pubkeyFingerprint': 'a1b2-c3d4',
                'online': true,
              },
            ],
          }));
          await req.response.close();
          return;
        }

        req.response.statusCode = HttpStatus.notFound;
        await req.response.close();
      });
    });

    tearDownAll(() async {
      await hubHttp.close(force: true);
    });

    test('回环回调自动捕获授权码 -> /oauth/token 兑换 -> refresh 轮换 -> /oauth/revoke', () async {
      final oauth = HubOAuthService();
      final capturedCode = Completer<String>();
      final pending = await oauth.prepareAuthorization(
        hubInput: hubUrl,
        useLoopbackCallback: true,
        onLoopbackCode: capturedCode.complete,
      );

      expect(
        () => oauth.extractAuthorizationCode(
          rawInput: '${pending.redirectUri}?code=vhuba_bad&state=wrong_state',
          expectedState: pending.state,
        ),
        throwsA(
          isA<VerdorError>().having(
            (e) => e.kind,
            'kind',
            VerdorErrorKind.unauthorized,
          ),
        ),
      );

      // 真实访问本地回环回调 URI 模拟系统浏览器回跳
      final httpClient = HttpClient();
      final cbUri = Uri.parse(pending.redirectUri).replace(
        queryParameters: <String, String>{
          'code': 'vhuba_test_code',
          'state': pending.state,
        },
      );
      final cbReq = await httpClient.getUrl(cbUri);
      final cbResp = await cbReq.close();
      expect(cbResp.statusCode, equals(HttpStatus.ok));
      await cbResp.drain<void>();
      httpClient.close(force: true);

      final code = await capturedCode.future.timeout(const Duration(seconds: 5));
      expect(code, equals('vhuba_test_code'));

      final session = await oauth.exchangeAuthorizationCode(
        pending: pending,
        code: code,
      );
      expect(session.username, equals('xiao_lfeng'));
      expect(session.accessToken, equals('oauth-access-1'));
      expect(session.grantId, equals('grant-mobile-1'));

      final refreshed = await oauth.refreshOAuthSession(session);
      expect(refreshed.accessToken, equals('oauth-access-2'));
      expect(refreshed.refreshToken, equals('oauth-refresh-2'));

      await oauth.revokeSessionBestEffort(refreshed);
      expect(revokeCalled, isTrue);
    });

    test('HubRelayClient 遇纯 HTTP/1.1 Connect 服务器自动回退成功获取节点', () async {
      final client = HubRelayClient.connect(hubUrl);
      final nodes = await client.listMyNodes(accessToken: 'oauth-access-1');
      expect(nodes.length, equals(1));
      expect(nodes.first.daemonId, equals('mbp-real-1'));
      expect(nodes.first.hostname, equals('MacBook-Pro'));
      expect(nodes.first.online, isTrue);
      await client.close();
    });
  });
}
