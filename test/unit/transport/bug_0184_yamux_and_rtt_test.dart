/// BUG 0184 移动端传输层专项单元测试（严格遵守 `spec/0003` <= 400 行）。
///
/// 覆盖：
/// - D4：`YamuxStream.add()` 发送窗口耗尽恢复时严格串行保序零乱序；
/// - L4：`YamuxSession` 控制帧高优插队于排队 Data 帧之前；
/// - L5：线性双端队列分片读缓冲跨小片边界无损解析；
/// - D5：`YamuxSession` 周期保活 Ping 实时上报 RTT、超时触发 `onClosed` 及
///   `TunnelClientTransportConnector` 双向 `done` 信号与二次 `connect()` 隔离；
/// - L2：`HubRelayClient` Happy Eyeballs 并发回退消除 900ms 串行超时与连接复用。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  group('BUG 0184 · YamuxStream 串行写队列与流控保序（D4）', () {
    test('发送窗口耗尽挂起后并发调用 add() 绝不交错乱序且 FIN 严格殿后', () async {
      final c2s = StreamController<List<int>>();
      final s2c = StreamController<List<int>>();
      final received = BytesBuilder(copy: false);
      final recvDone = Completer<void>();

      // 服务端不自动扩容超过 256 KiB 的初始窗口，确保客户端写超 256 KiB 必定挂起等待 WindowUpdate。
      final serverSession = YamuxSession(
        isClient: false,
        maxStreamWindowSize: YamuxProtocol.initialWindowSize,
        incomingBytes: c2s.stream,
        sendBytes: s2c.add,
        onIncomingStream: (stream) {
          stream.incoming.listen(
            received.add,
            onDone: () {
              if (!recvDone.isCompleted) {
                recvDone.complete();
              }
            },
          );
        },
      );
      final clientSession = YamuxSession(
        isClient: true,
        keepAliveInterval: Duration.zero,
        incomingBytes: s2c.stream,
        sendBytes: c2s.add,
      );

      final stream = clientSession.openStream();
      // 连续构造三块差异明显的载荷，总计 384 KiB > 256 KiB 初始发送窗口。
      final blockA = Uint8List.fromList(List<int>.filled(270 * 1024, 0xA1));
      final blockB = Uint8List.fromList(List<int>.filled(70 * 1024, 0xB2));
      final blockC = Uint8List.fromList(List<int>.filled(44 * 1024, 0xC3));

      // 模拟 http2 同步连续多次 add() + 随后 close()，验证写链严格串行不撕裂字节流。
      stream.add(blockA);
      stream.add(blockB);
      stream.add(blockC);
      unawaited(stream.close());

      await recvDone.future.timeout(const Duration(seconds: 10));
      final actual = received.takeBytes();
      final expected = Uint8List(blockA.length + blockB.length + blockC.length)
        ..setRange(0, blockA.length, blockA)
        ..setRange(blockA.length, blockA.length + blockB.length, blockB)
        ..setRange(
          blockA.length + blockB.length,
          blockA.length + blockB.length + blockC.length,
          blockC,
        );

      expect(actual.length, equals(expected.length));
      expect(actual, equals(expected));

      await clientSession.close();
      await serverSession.close();
      await c2s.close();
      await s2c.close();
    });
  });

  group('BUG 0184 · YamuxSession 控制帧高优插队、线性读缓冲与周期保活（L4/L5/D5）', () {
    test('慢写背压排队期间 Ping 控制帧在单帧间隙插队于后续 Data 帧之前发出', () async {
      final rx = StreamController<List<int>>();
      final sentFrameTypes = <int>[];
      Completer<void>? gate;

      final session = YamuxSession(
        isClient: true,
        keepAliveInterval: Duration.zero,
        incomingBytes: rx.stream,
        sendBytes: (Uint8List frameBytes) async {
          sentFrameTypes.add(frameBytes[1]);
          if (gate != null) {
            final current = gate!;
            gate = null;
            await current.future;
          }
        },
      );

      final stream = session.openStream();
      // 放行 SYN 帧后开启单帧背压门控。
      await Future<void>.delayed(Duration.zero);
      sentFrameTypes.clear();

      final firstFrameGate = Completer<void>();
      gate = firstFrameGate;
      // 写入 3 帧（96 KiB）数据：第 1 帧进入 sendBytes 被 gate 卡住，第 2/3 帧在 dataQueue 排队。
      final bigData = Uint8List(YamuxProtocol.maxFramePayload * 3);
      final writeFuture = stream.writeAsync(bigData);
      await Future<void>.delayed(Duration.zero);

      // 在第 1 帧阻塞期间发起 Ping(SYN)，必须进入 controlQueue 插队到第 2/3 Data 帧之前。
      unawaited(session.ping().catchError((Object _) => 0));
      await Future<void>.delayed(Duration.zero);

      // 放行第 1 帧，校验紧随其后发出的一定是 Ping 控制帧而非第二块 Data 帧。
      firstFrameGate.complete();
      await writeFuture;

      expect(sentFrameTypes.length, greaterThanOrEqualTo(4));
      expect(sentFrameTypes[0], equals(YamuxProtocol.typeData));
      expect(sentFrameTypes[1], equals(YamuxProtocol.typePing));

      await session.close();
      await rx.close();
    });

    test('跨小碎片边界入站解析无损且周期保活上报 RTT、失联触发 onClosed', () async {
      final c2s = StreamController<List<int>>();
      final s2c = StreamController<List<int>>();
      var dropResponses = false;
      final rttSamples = <int>[];
      final closedCompleter = Completer<Object?>();

      final server = YamuxSession(
        isClient: false,
        incomingBytes: c2s.stream,
        sendBytes: (bytes) {
          if (dropResponses) {
            return;
          }
          // 刻意切成 5 字节不规则碎片，检验 _ChunkedByteBuffer 跨片帧头与负载重组。
          for (var i = 0; i < bytes.length; i += 5) {
            final end = i + 5 > bytes.length ? bytes.length : i + 5;
            s2c.add(bytes.sublist(i, end));
          }
        },
      );
      final client = YamuxSession(
        isClient: true,
        keepAliveInterval: const Duration(milliseconds: 35),
        keepAliveTimeout: const Duration(milliseconds: 90),
        incomingBytes: s2c.stream,
        sendBytes: c2s.add,
        onPingRtt: rttSamples.add,
        onClosed: (err) {
          if (!closedCompleter.isCompleted) {
            closedCompleter.complete(err);
          }
        },
      );

      final directRtt = await client.ping();
      expect(directRtt, greaterThanOrEqualTo(0));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(rttSamples, isNotEmpty);

      // 模拟黑洞断链不再回复 Ping ACK，验证保活超时自动触发 onClosed。
      dropResponses = true;
      final closeReason = await closedCompleter.future.timeout(
        const Duration(seconds: 2),
      );
      expect(closeReason, isA<TimeoutException>());
      expect(client.isClosed, isTrue);

      await server.close();
      await c2s.close();
      await s2c.close();
    });

    test('TunnelClientTransportConnector 双向感知远端关流且每次 connect 独立 done', () async {
      final stream1In = StreamController<List<int>>();
      final stream2In = StreamController<List<int>>();
      var openCount = 0;
      final fakeTunnel = _FakeSwitchingTunnel(<TunnelByteStream>[
        _FakeByteStream(stream1In),
        _FakeByteStream(stream2In),
      ], onOpen: () => openCount++);

      final connector = TunnelClientTransportConnector(
        tunnel: fakeTunnel,
        authority: 'daemon.verdor.tunnel',
      );

      await connector.connect();
      final done1 = connector.done;
      var done1Completed = false;
      unawaited(done1.then((_) => done1Completed = true));

      // 远端关闭入站流（本地未调 sink.close），done1 必须立刻完成而非永久半盲。
      await stream1In.close();
      await done1.timeout(const Duration(seconds: 1));
      expect(done1Completed, isTrue);

      // 第二次 connect() 必须返回全新未完成的 done2。
      await connector.connect();
      final done2 = connector.done;
      var done2Completed = false;
      unawaited(done2.then((_) => done2Completed = true));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(done2Completed, isFalse);
      expect(openCount, equals(2));

      await stream2In.close();
      await done2.timeout(const Duration(seconds: 1));
      expect(done2Completed, isTrue);
    });
  });

  group('BUG 0184 · HubRelayClient Happy Eyeballs 并发回退消除 900ms 惩罚（L2）', () {
    test('遇仅 HTTP/1.1 反代在 220ms 窗口内极速回退 Connect 并记忆偏好', () async {
      HubRelayClient.clearConnectPreferredHubsForTest();
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      var connectHits = 0;
      server.listen((HttpRequest req) async {
        connectHits++;
        req.response.statusCode = HttpStatus.ok;
        req.response.headers.contentType = ContentType.json;
        req.response.write(jsonEncode(<String, dynamic>{'nodes': <dynamic>[]}));
        await req.response.close();
      });

      final hubUrl = 'http://127.0.0.1:${server.port}';
      final client = HubRelayClient.connect(
        hubUrl,
        connectRaceDelay: const Duration(milliseconds: 60),
      );
      try {
        final sw1 = Stopwatch()..start();
        final nodes1 = await client.listMyNodes(accessToken: 'tok-1');
        sw1.stop();
        expect(nodes1, isEmpty);
        expect(sw1.elapsedMilliseconds, lessThan(600));
        expect(HubRelayClient.exportConnectPreferredHubs(), contains(hubUrl));

        // 第二次调用直接走 Connect 复用 Keep-Alive，零探测开销。
        final sw2 = Stopwatch()..start();
        final nodes2 = await client.listMyNodes(accessToken: 'tok-1');
        sw2.stop();
        expect(nodes2, isEmpty);
        expect(sw2.elapsedMilliseconds, lessThan(300));
        expect(connectHits, equals(2));
      } finally {
        await client.close();
        await server.close(force: true);
        HubRelayClient.clearConnectPreferredHubsForTest();
      }
    });
  });
}

class _FakeByteStream implements TunnelByteStream {
  _FakeByteStream(this._controller);
  final StreamController<List<int>> _controller;

  @override
  Stream<List<int>> get incoming => _controller.stream;

  @override
  void add(List<int> data) {}

  @override
  Future<void> close() async {
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }
}

class _FakeSwitchingTunnel implements TunnelTransport {
  _FakeSwitchingTunnel(this._streams, {required this.onOpen});
  final List<TunnelByteStream> _streams;
  final void Function() onOpen;
  int _idx = 0;

  @override
  bool get isConnected => true;

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) async {}

  @override
  Future<TunnelByteStream> openStream() async {
    onOpen();
    return _streams[_idx++];
  }

  @override
  Future<int> measureRtt({Duration timeout = const Duration(seconds: 10)}) async => 5;

  @override
  Future<void> close() async {}
}
