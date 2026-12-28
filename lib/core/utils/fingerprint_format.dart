/// 指纹格式化与单调序号工具集（纯 Dart，零平台依赖）。
///
/// 依据 `design/0018` 提供直连 TLS / TOFU 公钥指纹分组展示与流式事件序号比较工具。
library;

/// 将原始字节序列格式化为便于人工比对的 `xxxx-xxxx` 分组十六进制指纹。
///
/// 依据 `design/0018` 用于直连 TLS 证书与 TOFU 设备公钥的人工二次校验。
String formatFingerprint(List<int> bytes, {int groupSize = 4}) {
  if (bytes.isEmpty) {
    return '';
  }
  final hex = bytes
      .map((b) => (b & 0xff).toRadixString(16).padLeft(2, '0'))
      .join();
  final buffer = StringBuffer();
  for (var i = 0; i < hex.length; i += groupSize) {
    if (i > 0) {
      buffer.write('-');
    }
    final end = (i + groupSize <= hex.length) ? i + groupSize : hex.length;
    buffer.write(hex.substring(i, end));
  }
  return buffer.toString();
}

/// 比较两条事件流序号的先后顺序。
///
/// 返回负数表示 [a] 早于 [b]，`0` 表示重复帧，正数表示 [a] 晚于 [b]。
int compareSeq(int a, int b) => a.compareTo(b);
