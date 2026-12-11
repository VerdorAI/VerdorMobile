/// 纯 Dart `Noise_NK_25519_ChaChaPoly_SHA256` 握手与传输加密态实现。
///
/// 100% 对齐 `VerdorDaemon/internal/transport/noise_conn.go` 冻结线协议常量：
/// - 协议名：`Noise_NK_25519_ChaChaPoly_SHA256`（恰好 32 字节）
/// - Prologue：`verdor-relay-v1`
/// - 单帧最大明文：`65519` 字节（`65535 - 16` 字节 Poly1305 标签）
/// - 帧映射：1:1 WebSocket Binary 帧，无额外长度前缀
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// 冻结的 Verdor Noise NK 线协议常量（与 Go `VerdorDaemon` / Rust `VerdorCLI` 对齐）。
abstract final class NoiseRelayConstants {
  /// Noise 协议全名（精确 32 字节）。
  static const String protocolName = 'Noise_NK_25519_ChaChaPoly_SHA256';

  /// 握手阶段混入的协议 Prologue。
  static const String prologue = 'verdor-relay-v1';

  /// X25519 公私钥精确字节长度。
  static const int keyLength = 32;

  /// Poly1305 MAC 标签长度。
  static const int tagLength = 16;

  /// 单条加密帧最大明文长度（65535 - 16）。
  static const int maxPlaintextBytes = 65519;
}

/// Noise 传输阶段单向对称加密态（ChaCha20-Poly1305 + 64-bit LE Nonce）。
class NoiseCipherState {
  /// 以 32 字节对称密钥初始化加密态。
  NoiseCipherState(List<int> keyBytes)
    : _secretKey = SecretKey(Uint8List.fromList(keyBytes));

  static final Chacha20 _cipher = Chacha20.poly1305Aead();
  final SecretKey _secretKey;
  int _nonce = 0;

  /// 加密 [plaintext]（可选关联数据 [ad]），输出 `ciphertext || tag16`。
  Future<Uint8List> encryptWithAd(
    List<int> ad,
    List<int> plaintext,
  ) async {
    final nonceBytes = _encodeNonce(_nonce++);
    final box = await _cipher.encrypt(
      plaintext,
      secretKey: _secretKey,
      nonce: nonceBytes,
      aad: ad,
    );
    final out = Uint8List(box.cipherText.length + box.mac.bytes.length);
    out.setRange(0, box.cipherText.length, box.cipherText);
    out.setRange(box.cipherText.length, out.length, box.mac.bytes);
    return out;
  }

  /// 解密 `ciphertext || tag16`（可选关联数据 [ad]），认证失败抛出异常。
  Future<Uint8List> decryptWithAd(
    List<int> ad,
    List<int> ciphertextAndTag,
  ) async {
    if (ciphertextAndTag.length < NoiseRelayConstants.tagLength) {
      throw const FormatException('Noise ciphertext shorter than 16-byte tag');
    }
    final splitAt = ciphertextAndTag.length - NoiseRelayConstants.tagLength;
    final cipherText = ciphertextAndTag.sublist(0, splitAt);
    final mac = Mac(ciphertextAndTag.sublist(splitAt));
    final nonceBytes = _encodeNonce(_nonce++);
    final plain = await _cipher.decrypt(
      SecretBox(cipherText, nonce: nonceBytes, mac: mac),
      secretKey: _secretKey,
      aad: ad,
    );
    return Uint8List.fromList(plain);
  }

  /// 按 Noise 规范构造 12 字节 Nonce（前 4 字节为 0，后 8 字节为 64-bit 小端计数器）。
  static Uint8List _encodeNonce(int counter) {
    final out = Uint8List(12);
    final bd = ByteData.sublistView(out);
    bd.setUint32(4, counter & 0xffffffff, Endian.little);
    bd.setUint32(8, (counter >> 32) & 0xffffffff, Endian.little);
    return out;
  }
}

/// 完成 `Noise_NK_25519_ChaChaPoly_SHA256` 握手后的双向传输会话。
class NoiseTransportPair {
  /// 构造收发双密钥态。
  const NoiseTransportPair({required this.sendCipher, required this.recvCipher});

  /// 本端发送加密态。
  final NoiseCipherState sendCipher;

  /// 本端接收解密态。
  final NoiseCipherState recvCipher;

  /// 将任意长度明文按 [NoiseRelayConstants.maxPlaintextBytes] 分片并依次加密为待发帧列表。
  Future<List<Uint8List>> encryptChunks(List<int> plaintext) async {
    if (plaintext.isEmpty) {
      return const <Uint8List>[];
    }
    final frames = <Uint8List>[];
    var offset = 0;
    while (offset < plaintext.length) {
      final end = (offset + NoiseRelayConstants.maxPlaintextBytes <=
              plaintext.length)
          ? offset + NoiseRelayConstants.maxPlaintextBytes
          : plaintext.length;
      final slice = plaintext.sublist(offset, end);
      frames.add(await sendCipher.encryptWithAd(const <int>[], slice));
      offset = end;
    }
    return frames;
  }

  /// 解密单条入站加密帧。
  Future<Uint8List> decryptFrame(List<int> frame) {
    return recvCipher.decryptWithAd(const <int>[], frame);
  }
}

/// Noise NK 握手状态机（提供客户端 Initiator 与测试用 Responder 双向实现）。
class NoiseNkHandshake {
  NoiseNkHandshake._({
    required this._ck,
    required this._h,
  });

  static final X25519 _x25519 = X25519();
  static final Sha256 _sha256 = Sha256();
  static final Hmac _hmacSha256 = Hmac.sha256();

  Uint8List _ck;
  Uint8List _h;
  NoiseCipherState? _cipher;
  SimpleKeyPair? _localEphemeral;
  List<int>? _remoteStaticPub;
  SimpleKeyPair? _localStatic;

  /// 初始化客户端（Initiator）NK 握手态，预混入对端 [remoteStaticPubkey]（32 字节）。
  static Future<NoiseNkHandshake> createInitiator({
    required List<int> remoteStaticPubkey,
    String prologue = NoiseRelayConstants.prologue,
  }) async {
    if (remoteStaticPubkey.length != NoiseRelayConstants.keyLength) {
      throw ArgumentError('Remote static pubkey must be 32 bytes');
    }
    final hs = await _initSymmetric(prologue);
    hs._remoteStaticPub = Uint8List.fromList(remoteStaticPubkey);
    await hs._mixHash(remoteStaticPubkey);
    return hs;
  }

  /// 初始化服务端（Responder）NK 握手态（用于纯 Dart 双端互通单测与本地夹具）。
  static Future<NoiseNkHandshake> createResponder({
    required SimpleKeyPair localStaticKeyPair,
    String prologue = NoiseRelayConstants.prologue,
  }) async {
    final pub = await localStaticKeyPair.extractPublicKey();
    final hs = await _initSymmetric(prologue);
    hs._localStatic = localStaticKeyPair;
    await hs._mixHash(pub.bytes);
    return hs;
  }

  /// Initiator 构造第 1 帧握手消息（`-> e, es`）。
  Future<Uint8List> writeMessage1({List<int> payload = const <int>[]}) async {
    final e = await _x25519.newKeyPair();
    _localEphemeral = e;
    final ePub = (await e.extractPublicKey()).bytes;
    await _mixHash(ePub);

    final es = await _dh(e, _remoteStaticPub!);
    await _mixKey(es);

    final encryptedPayload = await _encryptAndHash(payload);
    final out = Uint8List(ePub.length + encryptedPayload.length);
    out.setRange(0, ePub.length, ePub);
    out.setRange(ePub.length, out.length, encryptedPayload);
    return out;
  }

  /// Responder 读取并验证第 1 帧握手消息（`<- e, es`），返回附加载荷。
  Future<Uint8List> readMessage1(List<int> message) async {
    if (message.length < NoiseRelayConstants.keyLength) {
      throw const FormatException('Noise NK msg1 too short');
    }
    final rePub = message.sublist(0, NoiseRelayConstants.keyLength);
    final rest = message.sublist(NoiseRelayConstants.keyLength);
    await _mixHash(rePub);

    final es = await _dh(_localStatic!, rePub);
    await _mixKey(es);

    final payload = await _decryptAndHash(rest);
    _remoteStaticPub = Uint8List.fromList(rePub); // 暂存对端临时公钥供 msg2 计算 ee
    return payload;
  }

  /// Responder 构造第 2 帧握手消息（`-> e, ee`）并分裂出传输双密钥态。
  Future<(Uint8List message2, NoiseTransportPair transport)> writeMessage2({
    List<int> payload = const <int>[],
  }) async {
    final e = await _x25519.newKeyPair();
    final ePub = (await e.extractPublicKey()).bytes;
    await _mixHash(ePub);

    final ee = await _dh(e, _remoteStaticPub!);
    await _mixKey(ee);

    final encryptedPayload = await _encryptAndHash(payload);
    final out = Uint8List(ePub.length + encryptedPayload.length);
    out.setRange(0, ePub.length, ePub);
    out.setRange(ePub.length, out.length, encryptedPayload);

    final (cs1, cs2) = await _split();
    // Responder 侧：cs2 发送，cs1 接收（与 Go noise_conn.go 一致）。
    return (out, NoiseTransportPair(sendCipher: cs2, recvCipher: cs1));
  }

  /// Initiator 读取第 2 帧握手消息（`<- e, ee`）并分裂出传输双密钥态。
  Future<NoiseTransportPair> readMessage2(List<int> message) async {
    if (message.length < NoiseRelayConstants.keyLength) {
      throw const FormatException('Noise NK msg2 too short');
    }
    final rePub = message.sublist(0, NoiseRelayConstants.keyLength);
    final rest = message.sublist(NoiseRelayConstants.keyLength);
    await _mixHash(rePub);

    final ee = await _dh(_localEphemeral!, rePub);
    await _mixKey(ee);

    await _decryptAndHash(rest);
    final (cs1, cs2) = await _split();
    // Initiator 侧：cs1 发送，cs2 接收。
    return NoiseTransportPair(sendCipher: cs1, recvCipher: cs2);
  }

  // ==========================================================================
  // Noise 对称状态原语（SymmetricState）
  // ==========================================================================

  static Future<NoiseNkHandshake> _initSymmetric(String prologue) async {
    final nameBytes = utf8.encode(NoiseRelayConstants.protocolName);
    final Uint8List initHash;
    if (nameBytes.length <= 32) {
      initHash = Uint8List(32)..setRange(0, nameBytes.length, nameBytes);
    } else {
      initHash = Uint8List.fromList((await _sha256.hash(nameBytes)).bytes);
    }
    final hs = NoiseNkHandshake._(
      ck: Uint8List.fromList(initHash),
      h: Uint8List.fromList(initHash),
    );
    await hs._mixHash(utf8.encode(prologue));
    return hs;
  }

  Future<void> _mixHash(List<int> data) async {
    final combined = Uint8List(_h.length + data.length)
      ..setRange(0, _h.length, _h)
      ..setRange(_h.length, _h.length + data.length, data);
    _h = Uint8List.fromList((await _sha256.hash(combined)).bytes);
  }

  Future<void> _mixKey(List<int> inputKeyMaterial) async {
    final (newCk, tempK) = await _hkdf2(_ck, inputKeyMaterial);
    _ck = newCk;
    _cipher = NoiseCipherState(tempK);
  }

  Future<Uint8List> _encryptAndHash(List<int> plaintext) async {
    final ciphertext = _cipher == null
        ? Uint8List.fromList(plaintext)
        : await _cipher!.encryptWithAd(_h, plaintext);
    await _mixHash(ciphertext);
    return ciphertext;
  }

  Future<Uint8List> _decryptAndHash(List<int> ciphertext) async {
    final plaintext = _cipher == null
        ? Uint8List.fromList(ciphertext)
        : await _cipher!.decryptWithAd(_h, ciphertext);
    await _mixHash(ciphertext);
    return plaintext;
  }

  Future<(NoiseCipherState, NoiseCipherState)> _split() async {
    final (k1, k2) = await _hkdf2(_ck, const <int>[]);
    return (NoiseCipherState(k1), NoiseCipherState(k2));
  }

  Future<List<int>> _dh(SimpleKeyPair local, List<int> remotePub) async {
    final shared = await _x25519.sharedSecretKey(
      keyPair: local,
      remotePublicKey: SimplePublicKey(remotePub, type: KeyPairType.x25519),
    );
    return shared.extractBytes();
  }

  /// Noise 规范定义的双输出 HKDF-SHA256。
  static Future<(Uint8List, Uint8List)> _hkdf2(
    List<int> chainingKey,
    List<int> ikm,
  ) async {
    final tempKeyMac = await _hmacSha256.calculateMac(
      ikm,
      secretKey: SecretKey(chainingKey),
    );
    final tempKey = SecretKey(tempKeyMac.bytes);
    final out1 = (await _hmacSha256.calculateMac(
      const <int>[0x01],
      secretKey: tempKey,
    )).bytes;
    final out2Input = Uint8List(out1.length + 1)
      ..setRange(0, out1.length, out1)
      ..[out1.length] = 0x02;
    final out2 = (await _hmacSha256.calculateMac(
      out2Input,
      secretKey: tempKey,
    )).bytes;
    return (Uint8List.fromList(out1), Uint8List.fromList(out2));
  }
}
