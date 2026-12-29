/// 输入舱待发送多模态附件缩略图条与时间线只读附件展示条（纯 `widgets.dart`）。
///
/// 依据 `design/0083`、`design/0086`、`design/0096` 与 `spec/0007`：
/// - [ComposerAttachmentStrip] 消费持有原件与缩略图的 [ComposerAttachmentDraft]，
///   图片优先采用 `Image.memory(thumbnailBytes ?? bytes, cacheWidth: 160)` 轻量解码呈现圆角卡片，
///   支持右上角单手移除与点击打开大图查看器；文档呈现文件名与可读体积标签；
/// - [TimelineAttachmentStrip] 消费不含原件 `data` 的历史消息只读描述符
///   [TimelineAttachmentDescriptor]，支持缩略图预览与点击触发原图按需加载。
library;

import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 输入舱待发送附件横向预览与移除条组件。
class ComposerAttachmentStrip extends StatelessWidget {
  /// 构造输入舱待发附件条。
  const ComposerAttachmentStrip({
    super.key,
    required this.tokens,
    required this.attachments,
    this.onTapAttachment,
    this.onRemoveAttachment,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 待发送附件草稿列表（为空时自动收缩为零尺寸）。
  final List<ComposerAttachmentDraft> attachments;

  /// 点击指定下标附件时的回调（用于打开全屏预览）。
  final ValueChanged<int>? onTapAttachment;

  /// 点击移除指定 `attachment.id` 时的回调。
  final ValueChanged<String>? onRemoveAttachment;

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) {
      return const SizedBox.shrink();
    }
    final t = tokens;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List<Widget>.generate(attachments.length, (index) {
          final att = attachments[index];
          return Padding(
            padding: EdgeInsets.only(
              right: index == attachments.length - 1 ? 0 : 8,
            ),
            child: att.isImage
                ? _buildComposerImageTile(t, att, index)
                : _buildComposerDocumentTile(t, att, index),
          );
        }),
      ),
    );
  }

  Widget _buildComposerImageTile(
    PaperInkTokens t,
    ComposerAttachmentDraft att,
    int index,
  ) {
    final previewBytes =
        (att.thumbnailBytes != null && att.thumbnailBytes!.isNotEmpty)
        ? att.thumbnailBytes!
        : att.bytes;
    final tiltAngle = attachments.length > 1
        ? (index.isEven ? -0.025 : 0.025)
        : 0.0;

    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            top: 4,
            right: 4,
            child: Transform.rotate(
              angle: tiltAngle,
              child: GestureDetector(
                key: ValueKey<String>('composer_att_tap_${att.id}'),
                onTap: onTapAttachment == null
                    ? null
                    : () => onTapAttachment!(index),
                child: Container(
                  decoration: BoxDecoration(
                    color: t.sidebar,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(color: t.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _buildMemoryImageOrFallback(
                    t,
                    bytes: previewBytes,
                    fileName: att.name,
                  ),
                ),
              ),
            ),
          ),
          if (onRemoveAttachment != null)
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                key: ValueKey<String>('composer_att_remove_${att.id}'),
                behavior: HitTestBehavior.opaque,
                onTap: () => onRemoveAttachment!(att.id),
                child: Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.popover,
                    shape: BoxShape.circle,
                    border: Border.all(color: t.border),
                  ),
                  child: VerdorIcon(
                    VerdorIconKind.close,
                    size: 11.5,
                    color: t.foreground,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildComposerDocumentTile(
    PaperInkTokens t,
    ComposerAttachmentDraft att,
    int index,
  ) {
    return GestureDetector(
      key: ValueKey<String>('composer_att_tap_${att.id}'),
      onTap: onTapAttachment == null ? null : () => onTapAttachment!(index),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 210),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: t.sidebar,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          border: Border.all(color: t.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.lapisSoft,
                borderRadius: BorderRadius.circular(MobileRadii.micro),
              ),
              child: VerdorIcon(
                VerdorIconKind.fileCode,
                size: 15,
                color: t.lapis,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    att.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatReadableBytes(att.sizeBytes),
                    style: TextStyle(fontSize: 11, color: t.mutedForeground),
                  ),
                ],
              ),
            ),
            if (onRemoveAttachment != null) ...<Widget>[
              const SizedBox(width: 8),
              GestureDetector(
                key: ValueKey<String>('composer_att_remove_${att.id}'),
                behavior: HitTestBehavior.opaque,
                onTap: () => onRemoveAttachment!(att.id),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: VerdorIcon(
                    VerdorIconKind.close,
                    size: 13,
                    color: t.mutedForeground,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 时间线用户消息上方的只读附件横向展示条组件。
class TimelineAttachmentStrip extends StatelessWidget {
  /// 构造时间线历史消息附件条。
  const TimelineAttachmentStrip({
    super.key,
    required this.tokens,
    required this.attachments,
    this.onTapAttachment,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 只读附件描述符列表（为空时返回零尺寸节点）。
  final List<TimelineAttachmentDescriptor> attachments;

  /// 点击指定下标附件时的回调（用于打开 `MediaLightboxViewer` 按需加载原图）。
  final ValueChanged<int>? onTapAttachment;

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) {
      return const SizedBox.shrink();
    }
    final t = tokens;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List<Widget>.generate(attachments.length, (index) {
          final att = attachments[index];
          return Padding(
            padding: EdgeInsets.only(
              right: index == attachments.length - 1 ? 0 : 8,
            ),
            child: GestureDetector(
              key: ValueKey<String>('timeline_att_tap_$index'),
              onTap: onTapAttachment == null
                  ? null
                  : () => onTapAttachment!(index),
              child: att.isImage
                  ? _buildTimelineImageTile(t, att)
                  : _buildTimelineDocumentTile(t, att),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTimelineImageTile(
    PaperInkTokens t,
    TimelineAttachmentDescriptor att,
  ) {
    final thumb = att.thumbnailBytes;
    return Container(
      width: 76,
      height: 76,
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: (thumb != null && thumb.isNotEmpty)
          ? _buildMemoryImageOrFallback(t, bytes: thumb, fileName: att.name)
          : Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  VerdorIcon(VerdorIconKind.image, size: 18, color: t.emphasis),
                  const SizedBox(height: 4),
                  Text(
                    att.name,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 10, color: t.mutedForeground),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildTimelineDocumentTile(
    PaperInkTokens t,
    TimelineAttachmentDescriptor att,
  ) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          VerdorIcon(VerdorIconKind.paperclip, size: 14, color: t.lapis),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  att.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
                if (att.sizeBytes > 0) ...<Widget>[
                  const SizedBox(height: 1.5),
                  Text(
                    _formatReadableBytes(att.sizeBytes),
                    style: TextStyle(fontSize: 10.5, color: t.mutedForeground),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================
// 私有缩略图解码容错与可读字节格式化辅助
// ==============================

Widget _buildMemoryImageOrFallback(
  PaperInkTokens t, {
  required Uint8List bytes,
  required String fileName,
}) {
  return Image.memory(
    bytes,
    cacheWidth: 160,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => Center(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            VerdorIcon(VerdorIconKind.image, size: 17, color: t.emphasis),
            const SizedBox(height: 3),
            Text(
              fileName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 9.5, color: t.mutedForeground),
            ),
          ],
        ),
      ),
    ),
  );
}

String _formatReadableBytes(int bytes) {
  if (bytes <= 0) {
    return '0 B';
  }
  if (bytes < 1024) {
    return '$bytes B';
  }
  final kb = bytes / 1024.0;
  if (kb < 1024) {
    return kb >= 100 ? '${kb.round()} KB' : '${kb.toStringAsFixed(1)} KB';
  }
  final mb = kb / 1024.0;
  return '${mb.toStringAsFixed(1)} MB';
}
