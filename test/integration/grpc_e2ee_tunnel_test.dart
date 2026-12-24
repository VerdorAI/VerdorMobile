/// 端到端 Noise NK + Yamux 密文隧道承载真实 gRPC 集成测试（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  test('端到端：Noise NK + Yamux 密文隧道承载真实 gRPC Handshake', () async {
    final server = Server.create(services: <Service>[_E2eeNodeService()]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final port = server.port!;

    final x25519 = X25519();
    final daemonStatic = await x25519.newKeyPair();
    final daemonStaticPub = (await daemonStatic.extractPublicKey()).bytes;

    final initiator = await NoiseNkHandshake.createInitiator(
      remoteStaticPubkey: daemonStaticPub,
    );
    final responder = await NoiseNkHandshake.createResponder(
      localStaticKeyPair: daemonStatic,
    );
    await responder.readMessage1(await initiator.writeMessage1());
    final (msg2, serverNoise) = await responder.writeMessage2();
    final clientNoise = await initiator.readMessage2(msg2);

    final clientDecrypted = StreamController<List<int>>();
    final serverDecrypted = StreamController<List<int>>();
    var c2sChain = Future<void>.value();
    var s2cChain = Future<void>.value();

    void pump(
      Uint8List plain,
      NoiseTransportPair sender,
      NoiseTransportPair receiver,
      StreamController<List<int>> target,
      bool isC2S,
    ) {
      Future<void> task(void _) async {
        for (final cipher in await sender.encryptChunks(plain)) {
          final decoded = await receiver.decryptFrame(cipher);
          if (!target.isClosed) {
            target.add(decoded);
          }
        }
      }

      if (isC2S) {
        c2sChain = c2sChain.then(task);
      } else {
        s2cChain = s2cChain.then(task);
      }
    }

    final serverYamux = YamuxSession(
      isClient: false,
      incomingBytes: serverDecrypted.stream,
      sendBytes: (b) =>
          pump(b, serverNoise, clientNoise, clientDecrypted, false),
      onIncomingStream: (yamuxStream) {
        unawaited(() async {
          final tcp = await Socket.connect(InternetAddress.loopbackIPv4, port);
          yamuxStream.incoming.listen(
            tcp.add,
            onDone: () => unawaited(tcp.close()),
          );
          tcp.listen(
            yamuxStream.add,
            onDone: () => unawaited(yamuxStream.close()),
          );
        }());
      },
    );
    final clientYamux = YamuxSession(
      isClient: true,
      incomingBytes: clientDecrypted.stream,
      sendBytes: (b) =>
          pump(b, clientNoise, serverNoise, serverDecrypted, true),
    );

    final tunnelChannel = GrpcChannelFactory.createTunnelChannel(
      tunnel: _InMemoryYamuxTunnel(clientYamux),
      authority: 'daemon-mbp-01.verdor.tunnel',
    );
    final resp = await GrpcNodeRepository(
      tunnelChannel,
    ).handshake(clientId: 'mobile-e2ee-test');
    expect(resp.daemonId, equals('daemon-mbp-01'));
    expect(resp.daemonVersion, equals('0.9.0'));

    await tunnelChannel.shutdown();
    await clientYamux.close();
    await serverYamux.close();
    await c2sChain;
    await s2cChain;
    await clientDecrypted.close();
    await serverDecrypted.close();
    await server.shutdown();
  });
}

class _InMemoryYamuxTunnel implements TunnelTransport {
  _InMemoryYamuxTunnel(this._yamux);
  final YamuxSession _yamux;

  @override
  bool get isConnected => !_yamux.isClosed;

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) async {}

  @override
  Future<TunnelByteStream> openStream() async => _yamux.openStream();

  @override
  Future<int> measureRtt({Duration timeout = const Duration(seconds: 10)}) =>
      _yamux.ping(timeout: timeout);

  @override
  Future<void> close() => _yamux.close();
}

class _E2eeNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async => nodev1.HandshakeResponse(
    daemonId: 'daemon-mbp-01',
    daemonVersion: '0.9.0',
    protocolVersion: 1,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
