/// 无边框沉浸式多模态媒体全屏查看器（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0083`、`design/0086`、`design/0096` 与 `spec/0007`：
/// - 采用 `PageView.builder` 横向翻页与 `InteractiveViewer` 双指自由缩放；
/// - 针对历史消息不含内联 `inlineBytes` 的图片条目，先平滑呈现 `thumbnailBytes` 过渡，
///   再按需调用 `loadHighResBytes(localPath)` 拉取宿主机原图；
/// - 严格执行 `±1` 页滑动窗口内存门控：仅解码当前页与相邻页，滑出窗口的高清字节立即驱逐以抑制内存峰值。
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 全屏媒体查看器单项数据条目。
class LightboxMediaEntry {
  /// 构造媒体查看器单项条目。
  const LightboxMediaEntry({
    required this.name,
    required this.mimeType,
    this.inlineBytes,
    this.thumbnailBytes,
    this.localPath = '',
    this.sizeBytes = 0,
  });

  /// 文件展示名称。
  final String name;

  /// 标准 MIME 类型。
  final String mimeType;

  /// 可选内联高清原始字节（输入舱草稿直接携带）。
  final Uint8List? inlineBytes;

  /// 可选低清缩略图字节（原图加载完成前平滑占位过渡）。
  final Uint8List? thumbnailBytes;

  /// 可选远端宿主机暂存路径（供 `ReadExternalFile` 按需加载原图）。
  final String localPath;

  /// 文件原始字节大小。
  final int sizeBytes;
}

/// 无边框沉浸全屏图片与附件查看器组件。
///
/// 要求挂载于全屏或具有明确宽高约束的浮层容器中；内部自行托管 [PageController] 并在
/// `State.dispose` 中释放。
class MediaLightboxViewer extends StatefulWidget {
  /// 构造全屏媒体查看器。
  const MediaLightboxViewer({
    super.key,
    required this.tokens,
    required this.entries,
    this.initialIndex = 0,
    this.loadHighResBytes,
    required this.onClose,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 待查看的媒体条目列表。
  final List<LightboxMediaEntry> entries;

  /// 打开时初始定位的条目下标。
  final int initialIndex;

  /// 按宿主机 `localPath` 异步拉取高清原图字节的回调。
  final Future<Uint8List?> Function(String localPath)? loadHighResBytes;

  /// 点击顶栏关闭按钮时的回调。
  final VoidCallback onClose;

  @override
  State<MediaLightboxViewer> createState() => _MediaLightboxViewerState();
}

// ==============================
// 私有翻页窗口内存管理、异步原图拉取与缩放视图构建
// ==============================

class _MediaLightboxViewerState extends State<MediaLightboxViewer> {
  late PageController _pageController;
  late int _currentIndex;

  final Map<int, Uint8List> _loadedHighResByIndex = <int, Uint8List>{};
  final Set<int> _loadingIndices = <int>{};
  final Set<int> _failedIndices = <int>{};

  static bool _sameEntryIdentity(
    LightboxMediaEntry a,
    LightboxMediaEntry b,
  ) {
    return a.localPath.trim() == b.localPath.trim() &&
        a.name == b.name &&
        a.mimeType == b.mimeType &&
        identical(a.inlineBytes, b.inlineBytes);
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.entries.isEmpty
        ? 0
        : widget.initialIndex.clamp(0, widget.entries.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
    _scheduleHighResForCurrentPage();
  }

  @override
  void didUpdateWidget(covariant MediaLightboxViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(widget.entries, oldWidget.entries) &&
        widget.loadHighResBytes == oldWidget.loadHighResBytes) {
      return;
    }

    final nextLen = widget.entries.length;
    final nextIndex = nextLen == 0 ? 0 : _currentIndex.clamp(0, nextLen - 1);
    final indexClamped = nextIndex != _currentIndex;
    _currentIndex = nextIndex;

    bool isStaleIndex(int idx) {
      if (idx < 0 || idx >= nextLen) {
        return true;
      }
      if (idx >= oldWidget.entries.length) {
        return true;
      }
      return !_sameEntryIdentity(widget.entries[idx], oldWidget.entries[idx]);
    }

    _loadedHighResByIndex.removeWhere(
      (idx, _) => isStaleIndex(idx) || (idx - _currentIndex).abs() > 1,
    );
    _loadingIndices.removeWhere(isStaleIndex);
    _failedIndices.removeWhere(isStaleIndex);

    if (indexClamped && _pageController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            _pageController.hasClients &&
            widget.entries.isNotEmpty &&
            _currentIndex < widget.entries.length) {
          _pageController.jumpToPage(_currentIndex);
        }
      });
    }

    _scheduleHighResForCurrentPage();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _loadedHighResByIndex.clear();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
      _evictDistantBuffers(index);
      _scheduleHighResForCurrentPage();
    });
  }

  void _evictDistantBuffers(int centerIndex) {
    _loadedHighResByIndex.removeWhere(
      (pageIdx, _) => (pageIdx - centerIndex).abs() > 1,
    );
  }

  void _scheduleHighResForCurrentPage({bool notify = false}) {
    if (widget.entries.isEmpty) {
      return;
    }
    final idx = _currentIndex;
    if (idx < 0 || idx >= widget.entries.length) {
      return;
    }
    final entry = widget.entries[idx];
    if ((entry.inlineBytes != null && entry.inlineBytes!.isNotEmpty) ||
        _loadedHighResByIndex.containsKey(idx) ||
        _loadingIndices.contains(idx) ||
        entry.localPath.trim().isEmpty ||
        widget.loadHighResBytes == null) {
      return;
    }
    unawaited(_fetchHighRes(idx, entry.localPath.trim(), notify: notify));
  }

  Future<void> _fetchHighRes(
    int pageIndex,
    String localPath, {
    bool notify = false,
  }) async {
    final loader = widget.loadHighResBytes;
    if (loader == null) {
      return;
    }
    _loadingIndices.add(pageIndex);
    _failedIndices.remove(pageIndex);
    if (notify && mounted) {
      setState(() {});
    }
    Uint8List? data;
    try {
      data = await loader(localPath);
    } catch (_) {
      data = null;
    }
    if (!mounted ||
        pageIndex < 0 ||
        pageIndex >= widget.entries.length ||
        widget.entries[pageIndex].localPath.trim() != localPath) {
      return;
    }
    setState(() {
      _loadingIndices.remove(pageIndex);
      if (data != null && data.isNotEmpty) {
        if ((pageIndex - _currentIndex).abs() <= 1) {
          _loadedHighResByIndex[pageIndex] = data;
        }
      } else {
        _failedIndices.add(pageIndex);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // 沉浸暗底画布：始终取当前配色对应的深色语义表面，避免纯白刺眼与硬编码裸色。
    final darkTokens = VerdorThemeTokens.of(
      palette: widget.tokens.palette,
      brightness: Brightness.dark,
    );

    if (widget.entries.isEmpty) {
      return Container(
        color: darkTokens.background,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: widget.onClose,
          child: Text(
            '暂无可预览的附件',
            style: TextStyle(fontSize: 14, color: darkTokens.mutedForeground),
          ),
        ),
      );
    }

    final safeIndex = _currentIndex.clamp(0, widget.entries.length - 1);
    final current = widget.entries[safeIndex];
    final isLoadingCurrent = _loadingIndices.contains(safeIndex);
    final isFailedCurrent = _failedIndices.contains(safeIndex);

    return Container(
      key: const ValueKey<String>('media_lightbox_root'),
      color: darkTokens.background,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.entries.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                if ((index - safeIndex).abs() > 1) {
                  // 超出 `±1` 页窗口时不做任何图像解码，严格控制大图内存占用。
                  return const SizedBox.expand();
                }
                return _buildSinglePage(darkTokens, index);
              },
            ),
          ),
          Positioned(
            top: 12,
            left: 14,
            right: 14,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: darkTokens.glassBg,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                  border: Border.all(color: darkTokens.border),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        current.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: darkTokens.foreground,
                        ),
                      ),
                    ),
                    if (widget.entries.length > 1) ...<Widget>[
                      const SizedBox(width: 8),
                      Text(
                        '${safeIndex + 1} / ${widget.entries.length}',
                        style: TextStyle(
                          fontSize: 12,
                          color: darkTokens.mutedForeground,
                        ),
                      ),
                    ],
                    const SizedBox(width: 10),
                    GestureDetector(
                      key: const ValueKey<String>('media_lightbox_close'),
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onClose,
                      child: Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: darkTokens.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: VerdorIcon(
                          VerdorIconKind.close,
                          size: 14,
                          color: darkTokens.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isLoadingCurrent || isFailedCurrent)
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: SafeArea(
                top: false,
                child: Center(
                  child: GestureDetector(
                    onTap: isFailedCurrent
                        ? () => _scheduleHighResForCurrentPage(notify: true)
                        : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: darkTokens.popoverGlass,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                        border: Border.all(color: darkTokens.border),
                      ),
                      child: Text(
                        isLoadingCurrent ? '正在加载高清原图…' : '原图加载失败，点按重试',
                        style: TextStyle(
                          fontSize: 12,
                          color: isFailedCurrent
                              ? darkTokens.amber
                              : darkTokens.foreground,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSinglePage(VerdorThemeTokens darkTokens, int index) {
    final entry = widget.entries[index];
    final highRes = (entry.inlineBytes != null && entry.inlineBytes!.isNotEmpty)
        ? entry.inlineBytes
        : _loadedHighResByIndex[index];
    final activeBytes =
        highRes ??
        ((entry.thumbnailBytes != null && entry.thumbnailBytes!.isNotEmpty)
            ? entry.thumbnailBytes
            : null);
    final isImageMime =
        entry.mimeType.toLowerCase().startsWith('image/') ||
        activeBytes != null;

    if (!isImageMime || activeBytes == null) {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 28),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: darkTokens.card,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(color: darkTokens.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.fileCode,
                size: 28,
                color: darkTokens.lapis,
              ),
              const SizedBox(height: 10),
              Text(
                entry.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: darkTokens.foreground,
                ),
              ),
              if (entry.sizeBytes > 0) ...<Widget>[
                const SizedBox(height: 4),
                Text(
                  _formatSize(entry.sizeBytes),
                  style: TextStyle(
                    fontSize: 12,
                    color: darkTokens.mutedForeground,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return InteractiveViewer(
      minScale: 1.0,
      maxScale: 4.0,
      child: Center(
        child: Image.memory(
          activeBytes,
          key: ValueKey<String>(
            'lightbox_img_${index}_${highRes != null ? 'hi' : 'thumb'}',
          ),
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.image,
                size: 28,
                color: darkTokens.emphasis,
              ),
              const SizedBox(height: 8),
              Text(
                entry.name,
                style: TextStyle(
                  fontSize: 13,
                  color: darkTokens.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }
    final kb = bytes / 1024.0;
    if (kb < 1024) {
      return '${kb.toStringAsFixed(1)} KB';
    }
    return '${(kb / 1024.0).toStringAsFixed(1)} MB';
  }
}
