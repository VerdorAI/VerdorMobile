/// `[MOB-01]` 真实直连 TLS 自签证书钉扎、Bearer 鉴权注入与 `vpair_ -> vdir_` 自动换票集成测试（`<= 400` 行）。
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

void main() {
  late Directory certDir;
  late Server tlsServer;
  late String certSha256Hex;
  late _DirectAuthNodeService nodeService;
  late _AuthSessionService sessionService;
  late _AuthNoticeService noticeService;

  setUpAll(() async {
    certDir = await Directory.systemTemp.createTemp('verdor_mob01_tls_');
    final certPath = '${certDir.path}/cert.pem';
    final keyPath = '${certDir.path}/key.pem';
    final genRes = await Process.run('openssl', <String>[
      'req',
      '-x509',
      '-newkey',
      'rsa:2048',
      '-keyout',
      keyPath,
      '-out',
      certPath,
      '-days',
      '1',
      '-nodes',
      '-subj',
      '/CN=127.0.0.1',
    ]);
    expect(genRes.exitCode, 0, reason: '${genRes.stderr}');

    final certPem = await File(certPath).readAsString();
    final b64Body = certPem
        .split('\n')
        .where((line) => !line.startsWith('-----') && line.trim().isNotEmpty)
        .join();
    certSha256Hex = sha256.convert(base64Decode(b64Body)).toString();

    nodeService = _DirectAuthNodeService(certSha256Hex: certSha256Hex);
    sessionService = _AuthSessionService();
    noticeService = _AuthNoticeService();

    tlsServer = Server.create(
      services: <Service>[nodeService, sessionService, noticeService],
    );
    await tlsServer.serve(
      address: InternetAddress.loopbackIPv4,
      port: 0,
      security: ServerTlsCredentials(
        certificate: await File(certPath).readAsBytes(),
        privateKey: await File(keyPath).readAsBytes(),
      ),
    );
  });

  tearDownAll(() async {
    await tlsServer.shutdown();
    if (certDir.existsSync()) {
      await certDir.delete(recursive: true);
    }
  });

  test('直连 TLS 全链路 Bearer 鉴权、缺失/失效凭据提示与 vpair_ -> vdir_ 换票闭环', () async {
    final storage = InMemorySecureStorage();
    final trust = TofuTrustStore(storage);
    final credStore = DirectCredentialStore(storage);
    final manager = DeviceConnectionManager(
      trustStore: trust,
      credentialStore: credStore,
      oauthService: HubOAuthService(),
    );
    final endpoint = '127.0.0.1:${tlsServer.port}';
    final profile = EndpointProfile(
      daemonId: EndpointProfile.directDaemonIdForEndpoint(endpoint),
      displayName: '工作室 Mac Studio',
      routeMode: ConnectionRouteMode.directTls,
      endpoint: endpoint,
      pinnedFingerprintHex: certSha256Hex,
    );

    // 1. 缺失凭据：立刻抛出清晰自然中文指引
    await expectLater(
      () => manager.connect(profile: profile),
      throwsA(
        isA<VerdorError>()
            .having((e) => e.kind, 'kind', VerdorErrorKind.unauthorized)
            .having((e) => e.userMessage, 'msg', contains('访问凭证')),
      ),
    );

    // 2. 无效凭据：服务端 UNAUTHENTICATED 转换为清晰中文指引
    await expectLater(
      () => manager.connect(profile: profile, directBearerToken: 'vdir_bad'),
      throwsA(
        isA<VerdorError>().having(
          (e) => e.kind,
          'kind',
          VerdorErrorKind.unauthorized,
        ),
      ),
    );

    // 3. 静态令牌：一元 Handshake 与流式 WatchNotices 自动注入 Bearer 头
    final staticConn = await manager.connect(
      profile: profile,
      directBearerToken: 'vdir_static_valid_1',
    );
    expect(staticConn.daemonVersion, '0.9.5');
    final notices = await GrpcNoticeRepository(staticConn.channel)
        .watchNotices(afterNoticeId: 5)
        .toList();
    expect(notices.single.noticeId, Int64(6));
    await staticConn.dispose();

    // 4. 一次性配对码 vpair_：建连后先调 IssueDirectCredential 换取持久 vdir_ 并回写安全存储
    await credStore.writeToken(
      daemonId: profile.daemonId,
      endpoint: profile.endpoint,
      token: 'vpair_once_pair_code_77',
    );
    final exchangedConn = await manager.connect(profile: profile);
    expect(nodeService.issueCallCount, 1);
    expect(
      await credStore.readToken(daemonId: profile.daemonId),
      'vdir_exchanged_durable_88',
    );
    expect(await credStore.readCredentialId(profile.daemonId), 'cred-88');

    final sessions = await GrpcSessionRepository(exchangedConn.channel)
        .listSessions(deviceId: profile.daemonId);
    expect(sessions, hasLength(1));
    await exchangedConn.dispose();

    // 5. 再次连接自动复用安全存储中的持久 vdir_，不重复消耗已核销配对码
    final reconnectConn = await manager.connect(profile: profile);
    expect(nodeService.issueCallCount, 1);
    await reconnectConn.dispose();

    // 6. DirectBearerAuthInterceptor 独立挂载在标准通道上同样覆盖一元与流式 RPC
    final loopServer = Server.create(
      services: <Service>[nodeService, noticeService],
    );
    await loopServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final loopCh = GrpcChannelFactory.createInsecureLoopbackChannel(
      port: loopServer.port!,
    );
    try {
      final interceptor = DirectBearerAuthInterceptor(
        () => 'vdir_static_valid_1',
      );
      final hs = await nodev1.NodeServiceClient(
        loopCh,
        interceptors: <ClientInterceptor>[interceptor],
      ).handshake(nodev1.HandshakeRequest(clientId: 'ic-test'));
      expect(hs.daemonId, 'daemon-direct-01');
      final frames = await noticev1.NoticeServiceClient(
        loopCh,
        interceptors: <ClientInterceptor>[interceptor],
      ).watchNotices(noticev1.WatchNoticesRequest(afterNoticeId: Int64(1))).toList();
      expect(frames, hasLength(1));
    } finally {
      await loopCh.shutdown();
      await loopServer.shutdown();
      await manager.dispose();
    }
  });
}

void _requireAuth(ServiceCall call, Set<String> allowedTokens) {
  final raw = call.clientMetadata?['authorization'] ?? '';
  if (!raw.startsWith('Bearer ')) {
    throw GrpcError.unauthenticated('missing bearer');
  }
  final token = raw.substring('Bearer '.length).trim();
  if (!allowedTokens.contains(token)) {
    throw GrpcError.unauthenticated('invalid token');
  }
}

class _DirectAuthNodeService extends nodev1.NodeServiceBase {
  _DirectAuthNodeService({required this.certSha256Hex});

  final String certSha256Hex;
  final Set<String> validTokens = <String>{'vdir_static_valid_1'};
  bool _pairConsumed = false;
  int issueCallCount = 0;

  @override
  Future<nodev1.IssueDirectCredentialResponse> issueDirectCredential(
    ServiceCall call,
    nodev1.IssueDirectCredentialRequest request,
  ) async {
    final raw = call.clientMetadata?['authorization'] ?? '';
    if (raw != 'Bearer vpair_once_pair_code_77' || _pairConsumed) {
      throw GrpcError.unauthenticated('pair code invalid or consumed');
    }
    _pairConsumed = true;
    issueCallCount++;
    const issued = 'vdir_exchanged_durable_88';
    validTokens.add(issued);
    return nodev1.IssueDirectCredentialResponse(
      credentialId: 'cred-88',
      bearerToken: issued,
      tokenPrefix: 'vdir_exch',
      certSha256: certSha256Hex,
    );
  }

  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async {
    _requireAuth(call, validTokens);
    return nodev1.HandshakeResponse(
      daemonId: 'daemon-direct-01',
      daemonVersion: '0.9.5',
      protocolVersion: 1,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _AuthSessionService extends sessionv1.SessionServiceBase {
  static const Set<String> _valid = <String>{
    'vdir_static_valid_1',
    'vdir_exchanged_durable_88',
  };

  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async {
    _requireAuth(call, _valid);
    return sessionv1.ListSessionsResponse(
      sessions: <sessionv1.SessionSummary>[
        sessionv1.SessionSummary(sessionId: 's1', title: '直连验证会话'),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _AuthNoticeService extends noticev1.NoticeServiceBase {
  static const Set<String> _valid = <String>{
    'vdir_static_valid_1',
    'vdir_exchanged_durable_88',
  };

  @override
  Stream<noticev1.NoticeFrame> watchNotices(
    ServiceCall call,
    noticev1.WatchNoticesRequest request,
  ) async* {
    _requireAuth(call, _valid);
    yield noticev1.NoticeFrame(noticeId: request.afterNoticeId + 1);
  }
}
