import { FlutterEngine, MethodCall, MethodChannel, MethodResult } from '@ohos/flutter_ohos';
import { common, Want } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import { util } from '@kit.ArkTS';
import { asset } from '@kit.AssetStoreKit';
import { camera, cameraPicker } from '@kit.CameraKit';
import { fileIo as fs, fileUri, picker } from '@kit.CoreFileKit';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';
import { image } from '@kit.ImageKit';
import { liveViewManager } from '@kit.LiveViewKit';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { scanBarcode, scanCore } from '@kit.ScanKit';
import { userAuth } from '@kit.UserAuthenticationKit';

/**
 * 媒体与文档采集结构化业务异常（对齐 `method_channel_ports.dart` 错误码与 `spec/0007` 中文提示）。
 */
class MediaPickerError extends Error {
  readonly code: string;

  constructor(code: string, message: string) {
    super(message);
    this.code = code;
  }
}

/**
 * 幽篁移动端 HarmonyOS NEXT 原生能力桥接：
 * - 安全存储：`@kit.AssetStoreKit` 托管 32 字节 AES-256-GCM 主密钥（严守 1,024B 上限），
 *   业务密文存 `@kit.ArkData` `preferences`，读取到旧版明文时执行一次性透明加密迁移；
 * - 生物识别：`@kit.UserAuthenticationKit` 人脸/指纹认证；
 * - 实况窗：`@kit.LiveViewKit` 脱敏进度实况（无权限或未开通权益时返回 `false` 降级应用内胶囊）；
 * - 扫码配对：`@kit.ScanKit` 系统默认扫码界面；
 * - 媒体与文档采集：`@kit.MediaLibraryKit` `PhotoViewPicker`、`@kit.CameraKit` `cameraPicker` 与
 *   `@kit.CoreFileKit` `DocumentViewPicker` 零权限系统安全选择器（跨沙箱 URI 严格走 `openSync -> statSync(fd)`）；
 * - 深度链接与外部浏览器：`verdor://` 全路由承接。
 *
 * 依据 `design/0018`、`design/0047`、`design/0096`、`plan/0101` 与 `spec/0019`：旧 `VerdorHarmonyTabsView` 已彻底退役。
 */
export class VerdorNativePlugin {
  private static readonly STORE_NAME = 'verdor_mobile_secure_store';
  private static readonly MASTER_KEY_ALIAS = 'verdor_mobile_aes256_master_v1';
  private static readonly ENC_PREFIX = 'enc:v1:';
  private static readonly LIVE_VIEW_ID = 8001;

  private static readonly DEFAULT_IMAGE_MAX_BYTES = 10 * 1024 * 1024;
  private static readonly DEFAULT_DOCUMENT_MAX_BYTES = 4 * 1024 * 1024;
  private static readonly THUMBNAIL_MAX_DIMENSION = 320;
  private static readonly THUMBNAIL_MAX_BYTES = 196608;
  private static readonly ARCHIVE_DISALLOWED_MESSAGE = '暂不支持直接发送压缩包或磁盘镜像附件';
  private static readonly FILE_TOO_LARGE_MESSAGE = '所选文件超出单次发送上限，请挑选更小的文件。';
  private static readonly DISALLOWED_ARCHIVE_SUFFIXES: Array<string> = [
    '.zip', '.tar', '.gz', '.tgz', '.bz2', '.xz', '.7z',
    '.rar', '.zst', '.dmg', '.iso', '.pkg',
  ];

  private static systemChannel: MethodChannel | null = null;
  private static pendingInitialDeepLink: string | null = null;
  private static cachedMasterKey: Uint8Array | null = null;
  private static liveViewActive = false;
  private static liveViewSequence = 0;
  private static mediaPickerBusy = false;

  static register(context: common.UIAbilityContext, flutterEngine: FlutterEngine): void {
    const messenger = flutterEngine.dartExecutor.getBinaryMessenger();

    const storageChannel = new MethodChannel(messenger, 'dev.verdor.mobile/secure_storage');
    storageChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        const key = call.argument('key') as string;
        if (!key) {
          result.error('INVALID_ARG', 'Missing key', null);
          return;
        }
        try {
          const pref = await preferences.getPreferences(context, VerdorNativePlugin.STORE_NAME);
          if (call.method === 'read') {
            const raw = (await pref.get(key, '')) as string;
            if (raw.length === 0) {
              result.success(null);
              return;
            }
            if (raw.startsWith(VerdorNativePlugin.ENC_PREFIX)) {
              const plain = await VerdorNativePlugin.decryptPayload(raw);
              result.success(plain);
              return;
            }
            // 一次性透明迁移旧版明文记录为 AES-256-GCM 密文，避免老用户掉登录或丢失 TOFU 指纹。
            try {
              const migrated = await VerdorNativePlugin.encryptPayload(raw);
              await pref.put(key, migrated);
              await pref.flush();
            } catch (_) {
              // 若当前运行环境加密服务不可用，仍向调用方返回已读明文以保障可用性。
            }
            result.success(raw);
          } else if (call.method === 'write') {
            const value = (call.argument('value') as string) ?? '';
            const encoded = await VerdorNativePlugin.encryptPayload(value);
            await pref.put(key, encoded);
            await pref.flush();
            result.success(null);
          } else if (call.method === 'delete') {
            await pref.delete(key);
            await pref.flush();
            result.success(null);
          } else {
            result.notImplemented();
          }
        } catch (err) {
          result.error('OHOS_STORAGE_ERROR', String(err), null);
        }
      },
    });

    const biometricChannel = new MethodChannel(messenger, 'dev.verdor.mobile/biometric');
    biometricChannel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'canAuthenticate') {
          let available = false;
          try {
            userAuth.getAvailableStatus(
              userAuth.UserAuthType.FACE,
              userAuth.AuthTrustLevel.ATL2,
            );
            available = true;
          } catch (_) {
            try {
              userAuth.getAvailableStatus(
                userAuth.UserAuthType.FINGERPRINT,
                userAuth.AuthTrustLevel.ATL2,
              );
              available = true;
            } catch (_) {
              available = false;
            }
          }
          result.success(available);
        } else if (call.method === 'authenticate') {
          const reason = (call.argument('reason') as string) ?? '确认高风险操作';
          try {
            const challenge = cryptoFramework.createRandom().generateRandomSync(16).data;
            const authInstance = userAuth.getUserAuthInstance(
              {
                challenge: challenge,
                authType: [userAuth.UserAuthType.FACE, userAuth.UserAuthType.FINGERPRINT],
                authTrustLevel: userAuth.AuthTrustLevel.ATL2,
              },
              { title: reason },
            );
            authInstance.on('result', {
              onResult(authResult: userAuth.UserAuthResult): void {
                result.success(authResult.result === userAuth.UserAuthResultCode.SUCCESS);
              },
            });
            authInstance.start();
          } catch (_) {
            result.success(false);
          }
        } else {
          result.notImplemented();
        }
      },
    });

    const liveActivityChannel = new MethodChannel(messenger, 'dev.verdor.mobile/live_activity');
    liveActivityChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method === 'startOrUpdate') {
          const title = (call.argument('title') as string) ?? '幽篁';
          const detail = (call.argument('detail') as string) ?? '任务进行中';
          const badge = (call.argument('badgeLabel') as string) ?? '运行中';
          const isWarning = (call.argument('isWarning') as boolean) ?? false;
          const ok = await VerdorNativePlugin.startOrUpdateLiveView(
            title,
            detail,
            badge,
            isWarning,
          );
          result.success(ok);
        } else if (call.method === 'end') {
          await VerdorNativePlugin.stopLiveViewIfActive();
          result.success(null);
        } else {
          result.notImplemented();
        }
      },
    });

    const qrScannerChannel = new MethodChannel(messenger, 'dev.verdor.mobile/qr_scanner');
    qrScannerChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method !== 'scanPairingQr') {
          result.notImplemented();
          return;
        }
        try {
          const options: scanBarcode.ScanOptions = {
            scanTypes: [scanCore.ScanType.QR_CODE],
            enableMultiMode: false,
            enableAlbum: true,
          };
          const scanResult = await scanBarcode.startScanForResult(context, options);
          const text = scanResult?.originalValue ?? '';
          result.success(text.length > 0 ? text : null);
        } catch (_) {
          result.success(null);
        }
      },
    });

    const pushChannel = new MethodChannel(messenger, 'dev.verdor.mobile/push');
    pushChannel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'getToken') {
          result.success(null);
        } else {
          result.notImplemented();
        }
      },
    });

    const sysChannel = new MethodChannel(messenger, 'dev.verdor.mobile/system');
    VerdorNativePlugin.systemChannel = sysChannel;
    sysChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method === 'openUrl') {
          const url = (call.argument('url') as string) ?? '';
          if (!url.startsWith('https://') && !url.startsWith('http://')) {
            result.success(false);
            return;
          }
          try {
            await context.startAbility({
              action: 'ohos.want.action.viewData',
              entities: ['entity.system.browsable'],
              uri: url,
            });
            result.success(true);
          } catch (_) {
            result.success(false);
          }
        } else if (call.method === 'getInitialDeepLink') {
          const value = VerdorNativePlugin.pendingInitialDeepLink;
          VerdorNativePlugin.pendingInitialDeepLink = null;
          result.success(value);
        } else {
          result.notImplemented();
        }
      },
    });

    const mediaPickerChannel = new MethodChannel(messenger, 'dev.verdor.mobile/media_picker');
    mediaPickerChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method !== 'pickMedia') {
          result.notImplemented();
          return;
        }
        await VerdorNativePlugin.handlePickMedia(context, call, result);
      },
    });
  }

  static handleIncomingWant(want: Want | undefined): void {
    const uri = want?.uri;
    if (!uri || !uri.startsWith('verdor://')) {
      return;
    }
    if (VerdorNativePlugin.systemChannel !== null) {
      VerdorNativePlugin.systemChannel.invokeMethod('onDeepLink', uri);
    } else {
      VerdorNativePlugin.pendingInitialDeepLink = uri;
    }
  }

  // ==========================================================================
  // 私有实现：系统零权限媒体与文档采集（PhotoViewPicker / cameraPicker / DocumentViewPicker）
  // ==========================================================================

  private static async handlePickMedia(
    context: common.UIAbilityContext,
    call: MethodCall,
    result: MethodResult,
  ): Promise<void> {
    if (VerdorNativePlugin.mediaPickerBusy) {
      result.error('picker_busy', '正在选择附件，请先完成当前操作。', null);
      return;
    }

    const source = (call.argument('source') as string) ?? '';
    const rawMaxItems = (call.argument('maxItems') as number) ?? 6;
    const maxItems = Math.max(1, Math.min(16, Math.floor(rawMaxItems)));
    const defaultMaxBytes = source === 'document'
      ? VerdorNativePlugin.DEFAULT_DOCUMENT_MAX_BYTES
      : VerdorNativePlugin.DEFAULT_IMAGE_MAX_BYTES;
    const rawMaxBytes = (call.argument('maxBytesPerItem') as number) ?? defaultMaxBytes;
    const maxBytesPerItem = rawMaxBytes > 0 ? Math.floor(rawMaxBytes) : defaultMaxBytes;

    VerdorNativePlugin.mediaPickerBusy = true;
    try {
      if (source === 'photo_library' || source === 'photoLibrary') {
        const items = await VerdorNativePlugin.pickFromPhotoLibrary(maxItems, maxBytesPerItem);
        result.success(items);
      } else if (source === 'camera') {
        const items = await VerdorNativePlugin.pickFromCamera(context, maxBytesPerItem);
        result.success(items);
      } else if (source === 'document') {
        const items = await VerdorNativePlugin.pickFromDocument(context, maxItems, maxBytesPerItem);
        result.success(items);
      } else {
        result.error('invalid_source', '不支持的附件采集来源', null);
      }
    } catch (err) {
      if (err instanceof MediaPickerError) {
        result.error(err.code, err.message, null);
      } else {
        result.error('read_failed', '读取所选媒体或文档失败，请重试。', null);
      }
    } finally {
      VerdorNativePlugin.mediaPickerBusy = false;
    }
  }

  private static async pickFromPhotoLibrary(
    maxItems: number,
    maxBytesPerItem: number,
  ): Promise<Array<Map<string, Object>>> {
    const photoPicker = new photoAccessHelper.PhotoViewPicker();
    const options = new photoAccessHelper.PhotoSelectOptions();
    options.MIMEType = photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE;
    options.maxSelectNumber = Math.max(1, maxItems);

    const selectResult = await photoPicker.select(options);
    const uris = selectResult?.photoUris ?? [];
    if (uris.length === 0) {
      return [];
    }

    const selected = uris.slice(0, maxItems);
    const payloads: Array<Map<string, Object>> = [];
    for (let i = 0; i < selected.length; i++) {
      const uri = selected[i];
      const fallbackName = `photo_${i + 1}.jpg`;
      const item = await VerdorNativePlugin.readAndEncodeImageUri(
        uri,
        fallbackName,
        maxBytesPerItem,
      );
      payloads.push(item);
    }
    return payloads;
  }

  private static async pickFromCamera(
    context: common.UIAbilityContext,
    maxBytesPerItem: number,
  ): Promise<Array<Map<string, Object>>> {
    const timestamp = Date.now();
    const tempPath = `${context.cacheDir}/verdor_camera_${timestamp}.jpg`;

    // 必须在应用沙箱 cacheDir 先创建可写空文件并关闭，再转换 saveUri 供系统相机写入。
    let createdFd: fs.File | null = null;
    try {
      createdFd = fs.openSync(
        tempPath,
        fs.OpenMode.CREATE | fs.OpenMode.READ_WRITE | fs.OpenMode.TRUNC,
      );
    } catch (_) {
      throw new MediaPickerError('camera_unavailable', '当前设备没有可用相机，请改从相册或文件中选择。');
    } finally {
      if (createdFd !== null) {
        try {
          fs.closeSync(createdFd);
        } catch (_) {
          // 忽略关闭异常
        }
      }
    }

    try {
      const saveUri = fileUri.getUriFromPath(tempPath);
      const pickerProfile: cameraPicker.PickerProfile = {
        cameraPosition: camera.CameraPosition.CAMERA_POSITION_BACK,
        saveUri: saveUri,
      };
      let pickerResult: cameraPicker.PickerResult;
      try {
        pickerResult = await cameraPicker.pick(
          context,
          [cameraPicker.PickerMediaType.PHOTO],
          pickerProfile,
        );
      } catch (_) {
        throw new MediaPickerError('camera_unavailable', '当前设备没有可用相机，请改从相册或文件中选择。');
      }

      if (!pickerResult || pickerResult.resultCode !== 0) {
        return [];
      }

      const targetUri = (pickerResult.resultUri && pickerResult.resultUri.length > 0)
        ? pickerResult.resultUri
        : saveUri;

      // 校验相机是否真实写入字节（用户取消或未拍照退出时预置空文件长度为 0）。
      const checkFile = fs.openSync(targetUri, fs.OpenMode.READ_ONLY);
      let capturedSize = 0;
      try {
        capturedSize = fs.statSync(checkFile.fd).size;
      } finally {
        fs.closeSync(checkFile);
      }
      if (capturedSize <= 0) {
        return [];
      }

      const item = await VerdorNativePlugin.readAndEncodeImageUri(
        targetUri,
        `camera_${timestamp}.jpg`,
        maxBytesPerItem,
      );
      return [item];
    } finally {
      try {
        fs.unlinkSync(tempPath);
      } catch (_) {
        // 清理临时文件失败可安全忽略
      }
    }
  }

  private static async pickFromDocument(
    context: common.UIAbilityContext,
    maxItems: number,
    maxBytesPerItem: number,
  ): Promise<Array<Map<string, Object>>> {
    const docPicker = new picker.DocumentViewPicker(context);
    const options = new picker.DocumentSelectOptions();
    options.maxSelectNumber = Math.max(1, maxItems);

    const uris = await docPicker.select(options);
    if (!uris || uris.length === 0) {
      return [];
    }

    const selected = uris.slice(0, maxItems);
    const payloads: Array<Map<string, Object>> = [];
    for (let i = 0; i < selected.length; i++) {
      const uri = selected[i];
      const uriRawSegment = VerdorNativePlugin.extractRawNameFromUri(uri);
      const uriHasExplicitExt = VerdorNativePlugin.extractExtension(uriRawSegment).length > 0;
      let fileName = VerdorNativePlugin.extractFileNameFromUri(uri, `document_${i + 1}.bin`);
      if (VerdorNativePlugin.isDisallowedArchive(fileName)) {
        throw new MediaPickerError(
          'archive_disallowed',
          VerdorNativePlugin.ARCHIVE_DISALLOWED_MESSAGE,
        );
      }

      // 跨沙箱 URI 铁律：严禁直接 fs.statSync(uri)，必须先 openSync 再对 file.fd 执行 statSync。
      const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
      let rawBytes: Uint8Array;
      try {
        const stat = fs.statSync(file.fd);
        if (stat.size > maxBytesPerItem) {
          throw new MediaPickerError(
            'file_too_large',
            VerdorNativePlugin.FILE_TOO_LARGE_MESSAGE,
          );
        }
        if (stat.size <= 0) {
          throw new MediaPickerError('empty_file', '所选文件内容为空，请选择有效文件。');
        }
        const buf = new ArrayBuffer(stat.size);
        const bytesRead = fs.readSync(file.fd, buf, { offset: 0, length: stat.size });
        const sliced = bytesRead < stat.size ? buf.slice(0, bytesRead) : buf;
        rawBytes = new Uint8Array(sliced);
      } finally {
        fs.closeSync(file);
      }

      if (!uriHasExplicitExt) {
        const sniffedMime = VerdorNativePlugin.sniffImageMimeFromBytes(rawBytes);
        if (sniffedMime.length > 0) {
          fileName = VerdorNativePlugin.replaceExtensionForMime(fileName, sniffedMime);
        }
      }

      const mimeType = VerdorNativePlugin.guessMimeType(fileName);
      const item = new Map<string, Object>();
      item.set('fileName', fileName);
      item.set('mimeType', mimeType);
      item.set('bytes', rawBytes);

      if (mimeType.startsWith('image/')) {
        await VerdorNativePlugin.tryAttachThumbnailFromBuffer(rawBytes.buffer.slice(
          rawBytes.byteOffset,
          rawBytes.byteOffset + rawBytes.byteLength,
        ), item);
      }
      payloads.push(item);
    }
    return payloads;
  }

  private static async readAndEncodeImageUri(
    uri: string,
    fallbackName: string,
    maxBytesPerItem: number,
  ): Promise<Map<string, Object>> {
    const uriRawSegment = VerdorNativePlugin.extractRawNameFromUri(uri);
    const uriHasExplicitExt = VerdorNativePlugin.extractExtension(uriRawSegment).length > 0;
    const rawFileName = VerdorNativePlugin.extractFileNameFromUri(uri, fallbackName);
    if (VerdorNativePlugin.isDisallowedArchive(rawFileName)) {
      throw new MediaPickerError(
        'archive_disallowed',
        VerdorNativePlugin.ARCHIVE_DISALLOWED_MESSAGE,
      );
    }

    // 跨沙箱 URI 铁律：统一通过 openSync -> statSync(file.fd) 读取。
    const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
    try {
      const stat = fs.statSync(file.fd);
      if (stat.size <= 0) {
        throw new MediaPickerError('empty_file', '所选图片内容为空，请重新选择。');
      }

      let directBuffer: ArrayBuffer | null = null;
      let imgSource: image.ImageSource;
      if (stat.size <= maxBytesPerItem) {
        const buf = new ArrayBuffer(stat.size);
        const bytesRead = fs.readSync(file.fd, buf, { offset: 0, length: stat.size });
        directBuffer = bytesRead < stat.size ? buf.slice(0, bytesRead) : buf;
        imgSource = image.createImageSource(directBuffer);
      } else {
        imgSource = image.createImageSource(file.fd);
      }

      if (!imgSource) {
        throw new MediaPickerError('read_failed', '未能解析所选图片格式。');
      }

      try {
        const info = await imgSource.getImageInfo();
        const origWidth = info?.size?.width ?? 0;
        const origHeight = info?.size?.height ?? 0;
        if (origWidth <= 0 || origHeight <= 0) {
          throw new MediaPickerError('read_failed', '未能读取所选图片尺寸信息。');
        }

        const detectedMime = VerdorNativePlugin.normalizeDetectedImageMime(
          info?.mimeType,
          directBuffer,
        );
        const resolvedFileName = (!uriHasExplicitExt && detectedMime.length > 0)
          ? VerdorNativePlugin.replaceExtensionForMime(rawFileName, detectedMime)
          : rawFileName;
        const resolvedMime = detectedMime.length > 0
          ? detectedMime
          : VerdorNativePlugin.guessMimeType(resolvedFileName);
        const isDirectWebImage = resolvedMime === 'image/jpeg' ||
          resolvedMime === 'image/png' ||
          resolvedMime === 'image/webp' ||
          resolvedMime === 'image/gif';

        const rotateDegrees = await VerdorNativePlugin.resolveExifRotationDegrees(imgSource);
        const isSwapped = rotateDegrees === 90 || rotateDegrees === 270;

        const thumbBytes = await VerdorNativePlugin.packThumbnail(
          imgSource,
          origWidth,
          origHeight,
          rotateDegrees,
        );

        if (isDirectWebImage && directBuffer !== null && directBuffer.byteLength <= maxBytesPerItem) {
          const payload = new Map<string, Object>();
          payload.set('fileName', resolvedFileName);
          payload.set('mimeType', resolvedMime);
          payload.set('bytes', new Uint8Array(directBuffer));
          payload.set('thumbnailBytes', thumbBytes);
          payload.set('width', isSwapped ? origHeight : origWidth);
          payload.set('height', isSwapped ? origWidth : origHeight);
          return payload;
        }

        // 原图超过上限或为 HEIC/BMP 等格式时，按 EXIF 旋转角度降采样并重编码为 JPEG。
        const maxSides: Array<number> = [4096, 2560, 1920, 1440, 1024];
        const qualities: Array<number> = [85, 70, 55, 40];
        const packer = image.createImagePacker();
        try {
          for (let s = 0; s < maxSides.length; s++) {
            const cap = maxSides[s];
            const longest = Math.max(origWidth, origHeight);
            const scale = longest > cap ? cap / longest : 1.0;
            const scaledW = Math.max(1, Math.round(origWidth * scale));
            const scaledH = Math.max(1, Math.round(origHeight * scale));
            const desiredW = isSwapped ? scaledH : scaledW;
            const desiredH = isSwapped ? scaledW : scaledH;
            const decodeOpts: image.DecodingOptions = {
              desiredSize: { width: desiredW, height: desiredH },
              rotate: rotateDegrees,
            };
            const pixelMap = await imgSource.createPixelMap(decodeOpts);
            try {
              const pmInfo = await pixelMap.getImageInfo();
              const outW = (pmInfo?.size?.width ?? 0) > 0 ? pmInfo.size.width : desiredW;
              const outH = (pmInfo?.size?.height ?? 0) > 0 ? pmInfo.size.height : desiredH;
              for (let q = 0; q < qualities.length; q++) {
                const packOpts: image.PackingOption = {
                  format: 'image/jpeg',
                  quality: qualities[q],
                };
                const packed = await packer.packToData(pixelMap, packOpts);
                if (packed.byteLength > 0 && packed.byteLength <= maxBytesPerItem) {
                  const payload = new Map<string, Object>();
                  payload.set('fileName', VerdorNativePlugin.ensureJpegFileName(resolvedFileName));
                  payload.set('mimeType', 'image/jpeg');
                  payload.set('bytes', new Uint8Array(packed));
                  payload.set('thumbnailBytes', thumbBytes);
                  payload.set('width', outW);
                  payload.set('height', outH);
                  return payload;
                }
              }
            } finally {
              await pixelMap.release();
            }
          }
        } finally {
          await packer.release();
        }

        throw new MediaPickerError(
          'file_too_large',
          VerdorNativePlugin.FILE_TOO_LARGE_MESSAGE,
        );
      } finally {
        await imgSource.release();
      }
    } finally {
      fs.closeSync(file);
    }
  }

  private static async packThumbnail(
    imgSource: image.ImageSource,
    origWidth: number,
    origHeight: number,
    rotateDegrees: number,
  ): Promise<Uint8Array> {
    const isSwapped = rotateDegrees === 90 || rotateDegrees === 270;
    const candidateDimensions: Array<number> = [
      VerdorNativePlugin.THUMBNAIL_MAX_DIMENSION,
      224,
    ];
    const qualities: Array<number> = [78, 62, 48, 34, 20];
    const packer = image.createImagePacker();
    try {
      for (let d = 0; d < candidateDimensions.length; d++) {
        const maxSide = candidateDimensions[d];
        const longest = Math.max(origWidth, origHeight);
        const scale = longest > maxSide ? maxSide / longest : 1.0;
        const scaledW = Math.max(1, Math.round(origWidth * scale));
        const scaledH = Math.max(1, Math.round(origHeight * scale));
        const thumbW = isSwapped ? scaledH : scaledW;
        const thumbH = isSwapped ? scaledW : scaledH;
        const decodeOpts: image.DecodingOptions = {
          desiredSize: { width: thumbW, height: thumbH },
          rotate: rotateDegrees,
        };
        const thumbPixelMap = await imgSource.createPixelMap(decodeOpts);
        try {
          for (let q = 0; q < qualities.length; q++) {
            const packOpts: image.PackingOption = {
              format: 'image/jpeg',
              quality: qualities[q],
            };
            const packed = await packer.packToData(thumbPixelMap, packOpts);
            if (packed.byteLength > 0 && packed.byteLength <= VerdorNativePlugin.THUMBNAIL_MAX_BYTES) {
              return new Uint8Array(packed);
            }
          }
        } finally {
          await thumbPixelMap.release();
        }
      }
    } finally {
      await packer.release();
    }
    throw new MediaPickerError('read_failed', '生成图片缩略图失败，请重试。');
  }

  private static async tryAttachThumbnailFromBuffer(
    buffer: ArrayBuffer,
    target: Map<string, Object>,
  ): Promise<void> {
    let imgSource: image.ImageSource | null = null;
    try {
      imgSource = image.createImageSource(buffer);
      if (!imgSource) {
        return;
      }
      const info = await imgSource.getImageInfo();
      const w = info?.size?.width ?? 0;
      const h = info?.size?.height ?? 0;
      if (w <= 0 || h <= 0) {
        return;
      }
      const rotateDegrees = await VerdorNativePlugin.resolveExifRotationDegrees(imgSource);
      const swapped = rotateDegrees === 90 || rotateDegrees === 270;
      const thumb = await VerdorNativePlugin.packThumbnail(imgSource, w, h, rotateDegrees);
      target.set('thumbnailBytes', thumb);
      target.set('width', swapped ? h : w);
      target.set('height', swapped ? w : h);
    } catch (_) {
      // SVG 等非位图文档若无法由 ImageKit 解码，保持无缩略图文档形态即可。
    } finally {
      if (imgSource !== null) {
        try {
          await imgSource.release();
        } catch (_) {
          // 忽略释放异常
        }
      }
    }
  }

  private static async resolveExifRotationDegrees(
    imgSource: image.ImageSource,
  ): Promise<number> {
    try {
      const raw = (await imgSource.getImageProperty(image.PropertyKey.ORIENTATION))
        .trim()
        .toLowerCase();
      switch (raw) {
        case 'right-top':
        case 'right-bottom':
        case '6':
        case '7':
          return 90;
        case 'bottom-right':
        case '3':
          return 180;
        case 'left-bottom':
        case 'left-top':
        case '8':
        case '5':
          return 270;
        default:
          return 0;
      }
    } catch (_) {
      return 0;
    }
  }

  private static extractRawNameFromUri(uri: string): string {
    try {
      const parsed = new fileUri.FileUri(uri);
      const rawName = parsed.name;
      if (rawName && rawName.trim().length > 0) {
        try {
          return decodeURIComponent(rawName.trim());
        } catch (_) {
          return rawName.trim();
        }
      }
    } catch (_) {
      // 回退至路径尾段提取
    }
    const clean = uri.split('?')[0];
    const slashIdx = clean.lastIndexOf('/');
    const tail = slashIdx >= 0 ? clean.substring(slashIdx + 1) : clean;
    if (tail.trim().length > 0) {
      try {
        return decodeURIComponent(tail.trim());
      } catch (_) {
        return tail.trim();
      }
    }
    return '';
  }

  private static extractExtension(fileName: string): string {
    const trimmed = fileName.trim();
    const dotIdx = trimmed.lastIndexOf('.');
    if (dotIdx <= 0 || dotIdx >= trimmed.length - 1) {
      return '';
    }
    const ext = trimmed.substring(dotIdx + 1).toLowerCase();
    if (ext.length === 0 || ext.length > 16) {
      return '';
    }
    for (let i = 0; i < ext.length; i++) {
      const code = ext.charCodeAt(i);
      const isLower = code >= 97 && code <= 122;
      const isDigit = code >= 48 && code <= 57;
      if (!isLower && !isDigit) {
        return '';
      }
    }
    return ext;
  }

  private static extractFileNameFromUri(uri: string, fallbackName: string): string {
    const rawName = VerdorNativePlugin.extractRawNameFromUri(uri);
    if (rawName.length === 0) {
      return fallbackName;
    }
    if (VerdorNativePlugin.extractExtension(rawName).length > 0) {
      return rawName;
    }
    const fallbackExt = VerdorNativePlugin.extractExtension(fallbackName);
    if (fallbackExt.length > 0) {
      const stem = rawName.endsWith('.')
        ? rawName.substring(0, rawName.length - 1)
        : rawName;
      return stem.length > 0 ? `${stem}.${fallbackExt}` : fallbackName;
    }
    return rawName;
  }

  private static normalizeDetectedImageMime(
    rawInfoMime: string | undefined,
    buffer: ArrayBuffer | null,
  ): string {
    const cleaned = (rawInfoMime ?? '').trim().toLowerCase();
    if (cleaned === 'image/jpg' || cleaned === 'image/jpeg') {
      return 'image/jpeg';
    }
    if (
      cleaned === 'image/png' ||
      cleaned === 'image/gif' ||
      cleaned === 'image/webp' ||
      cleaned === 'image/heic' ||
      cleaned === 'image/heif' ||
      cleaned === 'image/bmp'
    ) {
      return cleaned;
    }
    if (buffer !== null) {
      const sniffed = VerdorNativePlugin.sniffImageMimeFromBytes(new Uint8Array(buffer));
      if (sniffed.length > 0) {
        return sniffed;
      }
    }
    return cleaned.startsWith('image/') ? cleaned : '';
  }

  private static sniffImageMimeFromBytes(bytes: Uint8Array): string {
    const len = bytes.byteLength;
    if (
      len >= 8 &&
      bytes[0] === 0x89 &&
      bytes[1] === 0x50 &&
      bytes[2] === 0x4E &&
      bytes[3] === 0x47
    ) {
      return 'image/png';
    }
    if (
      len >= 6 &&
      bytes[0] === 0x47 &&
      bytes[1] === 0x49 &&
      bytes[2] === 0x46 &&
      bytes[3] === 0x38
    ) {
      return 'image/gif';
    }
    if (
      len >= 12 &&
      bytes[0] === 0x52 &&
      bytes[1] === 0x49 &&
      bytes[2] === 0x46 &&
      bytes[3] === 0x46 &&
      bytes[8] === 0x57 &&
      bytes[9] === 0x45 &&
      bytes[10] === 0x42 &&
      bytes[11] === 0x50
    ) {
      return 'image/webp';
    }
    if (len >= 3 && bytes[0] === 0xFF && bytes[1] === 0xD8 && bytes[2] === 0xFF) {
      return 'image/jpeg';
    }
    if (len >= 2 && bytes[0] === 0x42 && bytes[1] === 0x4D) {
      return 'image/bmp';
    }
    return '';
  }

  private static replaceExtensionForMime(fileName: string, mimeType: string): string {
    let ext = '';
    switch (mimeType) {
      case 'image/jpeg':
        ext = 'jpg';
        break;
      case 'image/png':
        ext = 'png';
        break;
      case 'image/gif':
        ext = 'gif';
        break;
      case 'image/webp':
        ext = 'webp';
        break;
      case 'image/heic':
        ext = 'heic';
        break;
      case 'image/heif':
        ext = 'heif';
        break;
      case 'image/bmp':
        ext = 'bmp';
        break;
      default:
        return fileName;
    }
    const trimmed = fileName.trim();
    if (trimmed.length === 0) {
      return `image.${ext}`;
    }
    const dotIdx = trimmed.lastIndexOf('.');
    const stem = dotIdx > 0 ? trimmed.substring(0, dotIdx) : trimmed;
    return `${stem}.${ext}`;
  }

  private static isDisallowedArchive(fileName: string): boolean {
    const lower = fileName.toLowerCase();
    for (let i = 0; i < VerdorNativePlugin.DISALLOWED_ARCHIVE_SUFFIXES.length; i++) {
      if (lower.endsWith(VerdorNativePlugin.DISALLOWED_ARCHIVE_SUFFIXES[i])) {
        return true;
      }
    }
    return false;
  }

  private static ensureJpegFileName(rawName: string): string {
    const trimmed = rawName.trim();
    if (trimmed.length === 0) {
      return 'image.jpg';
    }
    const lower = trimmed.toLowerCase();
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
      return trimmed;
    }
    const dotIdx = trimmed.lastIndexOf('.');
    const stem = dotIdx > 0 ? trimmed.substring(0, dotIdx) : trimmed;
    return `${stem}.jpg`;
  }

  private static guessMimeType(fileName: string): string {
    const dotIdx = fileName.lastIndexOf('.');
    const ext = dotIdx >= 0 ? fileName.substring(dotIdx + 1).toLowerCase() : '';
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      case 'heic':
      case 'heif':
        return 'image/heic';
      case 'bmp':
        return 'image/bmp';
      case 'svg':
        return 'image/svg+xml';
      case 'pdf':
        return 'application/pdf';
      case 'json':
        return 'application/json';
      case 'md':
      case 'markdown':
        return 'text/markdown';
      case 'txt':
      case 'log':
      case 'csv':
      case 'yaml':
      case 'yml':
      case 'toml':
      case 'xml':
      case 'patch':
      case 'diff':
        return 'text/plain';
      default:
        return 'application/octet-stream';
    }
  }

  // ==========================================================================
  // 私有实现：AssetStore 主密钥 + AES-256-GCM 密文封包与 LiveViewKit 实况窗
  // ==========================================================================

  private static async getOrCreateMasterKey(): Promise<Uint8Array> {
    if (VerdorNativePlugin.cachedMasterKey !== null) {
      return VerdorNativePlugin.cachedMasterKey;
    }

    const encoder = util.TextEncoder.create('utf-8');
    const aliasBytes = encoder.encodeInto(VerdorNativePlugin.MASTER_KEY_ALIAS);

    try {
      const query: asset.AssetMap = new Map();
      query.set(asset.Tag.ALIAS, aliasBytes);
      query.set(asset.Tag.RETURN_TYPE, asset.ReturnType.ALL);
      const list = await asset.query(query);
      if (list.length > 0) {
        const secret = list[0].get(asset.Tag.SECRET) as Uint8Array | undefined;
        if (secret && secret.byteLength === 32) {
          VerdorNativePlugin.cachedMasterKey = secret;
          return secret;
        }
      }
    } catch (_) {
      // 尚未存在主密钥条目，继续创建。
    }

    const randomBlob = await cryptoFramework.createRandom().generateRandom(32);
    const keyBytes = randomBlob.data;
    try {
      const attrs: asset.AssetMap = new Map();
      attrs.set(asset.Tag.ALIAS, aliasBytes);
      attrs.set(asset.Tag.SECRET, keyBytes);
      attrs.set(asset.Tag.ACCESSIBILITY, asset.Accessibility.DEVICE_FIRST_UNLOCKED);
      attrs.set(asset.Tag.SYNC_TYPE, asset.SyncType.NEVER);
      attrs.set(asset.Tag.CONFLICT_RESOLUTION, asset.ConflictResolution.OVERWRITE);
      await asset.add(attrs);
    } catch (_) {
      // 模拟器或无 ASSET 服务的环境下仅内存缓存并降级。
    }
    VerdorNativePlugin.cachedMasterKey = keyBytes;
    return keyBytes;
  }

  private static async encryptPayload(plainText: string): Promise<string> {
    const keyBytes = await VerdorNativePlugin.getOrCreateMasterKey();
    const symKeyGen = cryptoFramework.createSymKeyGenerator('AES256');
    const symKey = await symKeyGen.convertKey({ data: keyBytes });
    const ivBlob = await cryptoFramework.createRandom().generateRandom(12);
    const gcmSpec: cryptoFramework.GcmParamsSpec = {
      iv: ivBlob,
      aad: { data: new Uint8Array(0) },
      authTag: { data: new Uint8Array(16) },
      algName: 'GcmParamsSpec',
    };
    const cipher = cryptoFramework.createCipher('AES256|GCM|PKCS7');
    await cipher.init(cryptoFramework.CryptoMode.ENCRYPT_MODE, symKey, gcmSpec);
    const encoder = util.TextEncoder.create('utf-8');
    const plainBytes = encoder.encodeInto(plainText);
    const outBlob = await cipher.doFinal({ data: plainBytes });
    const combined = new Uint8Array(ivBlob.data.byteLength + outBlob.data.byteLength);
    combined.set(ivBlob.data, 0);
    combined.set(outBlob.data, ivBlob.data.byteLength);
    const base64 = new util.Base64Helper().encodeToStringSync(combined);
    return `${VerdorNativePlugin.ENC_PREFIX}${base64}`;
  }

  private static async decryptPayload(encoded: string): Promise<string> {
    const b64 = encoded.substring(VerdorNativePlugin.ENC_PREFIX.length);
    const combined = new util.Base64Helper().decodeSync(b64);
    if (combined.byteLength <= 28) {
      return '';
    }
    const iv = combined.slice(0, 12);
    const authTag = combined.slice(combined.byteLength - 16);
    const cipherText = combined.slice(12, combined.byteLength - 16);

    const keyBytes = await VerdorNativePlugin.getOrCreateMasterKey();
    const symKeyGen = cryptoFramework.createSymKeyGenerator('AES256');
    const symKey = await symKeyGen.convertKey({ data: keyBytes });
    const gcmSpec: cryptoFramework.GcmParamsSpec = {
      iv: { data: iv },
      aad: { data: new Uint8Array(0) },
      authTag: { data: authTag },
      algName: 'GcmParamsSpec',
    };
    const cipher = cryptoFramework.createCipher('AES256|GCM|PKCS7');
    await cipher.init(cryptoFramework.CryptoMode.DECRYPT_MODE, symKey, gcmSpec);
    const plainBlob = await cipher.doFinal({ data: cipherText });
    const decoder = util.TextDecoder.create('utf-8');
    return decoder.decodeToString(plainBlob.data);
  }

  private static async startOrUpdateLiveView(
    title: string,
    detail: string,
    badge: string,
    isWarning: boolean,
  ): Promise<boolean> {
    try {
      const enabled = await liveViewManager.isLiveViewEnabled();
      if (!enabled) {
        return false;
      }
      VerdorNativePlugin.liveViewSequence += 1;
      const capsule: liveViewManager.TextCapsule = {
        type: liveViewManager.CapsuleType.CAPSULE_TYPE_TEXT,
        status: 1,
        title: badge,
        backgroundColor: isWarning ? '#FF855712' : '#FF23211E',
      };
      const liveView: liveViewManager.LiveView = {
        id: VerdorNativePlugin.LIVE_VIEW_ID,
        event: 'PROGRESS',
        sequence: VerdorNativePlugin.liveViewSequence,
        isMute: !isWarning,
        liveViewData: {
          primary: {
            title: title,
            content: [{ text: detail }],
            keepTime: 0,
          },
          capsule: capsule,
        },
      };
      if (VerdorNativePlugin.liveViewActive) {
        await liveViewManager.updateLiveView(liveView);
      } else {
        await liveViewManager.startLiveView(liveView);
        VerdorNativePlugin.liveViewActive = true;
      }
      return true;
    } catch (_) {
      VerdorNativePlugin.liveViewActive = false;
      return false;
    }
  }

  private static async stopLiveViewIfActive(): Promise<void> {
    if (!VerdorNativePlugin.liveViewActive) {
      return;
    }
    try {
      VerdorNativePlugin.liveViewSequence += 1;
      const liveView: liveViewManager.LiveView = {
        id: VerdorNativePlugin.LIVE_VIEW_ID,
        event: 'PROGRESS',
        sequence: VerdorNativePlugin.liveViewSequence,
        liveViewData: {
          primary: {
            title: '幽篁',
            content: [{ text: '任务已结束' }],
            keepTime: 0,
          },
        },
      };
      await liveViewManager.stopLiveView(liveView);
    } catch (_) {
      // 忽略停止异常
    } finally {
      VerdorNativePlugin.liveViewActive = false;
    }
  }
}
