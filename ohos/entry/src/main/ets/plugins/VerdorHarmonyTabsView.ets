import {
  Any,
  BinaryMessenger,
  MethodCall,
  MethodChannel,
  MethodResult,
  PlatformViewFactory,
  StandardMessageCodec,
} from '@ohos/flutter_ohos';
import PlatformView, { Params } from '@ohos/flutter_ohos/src/main/ets/plugin/platform/PlatformView';
import { common } from '@kit.AbilityKit';
import { SymbolGlyphModifier } from '@kit.ArkUI';
import {
  HdsTabs,
  HdsTabsController,
  hdsMaterial,
} from '@kit.UIDesignKit';

export interface HarmonyTabsStateSnapshot {
  selectedIndex: number;
  pendingCount: number;
  isDark: boolean;
  collapsed: boolean;
  visible: boolean;
  bottomInset: number;
}

class HarmonyTabsStateController {
  snapshot: HarmonyTabsStateSnapshot;
  private onUpdate: ((next: HarmonyTabsStateSnapshot) => void) | null = null;
  private readonly channel: MethodChannel;

  constructor(messenger: BinaryMessenger, initial: HarmonyTabsStateSnapshot) {
    this.snapshot = initial;
    this.channel = new MethodChannel(messenger, 'dev.verdor.mobile/harmony_tabs');
    this.channel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'updateState') {
          const next: HarmonyTabsStateSnapshot = {
            selectedIndex: this.readInt(call.argument('selectedIndex'), this.snapshot.selectedIndex),
            pendingCount: this.readInt(call.argument('pendingCount'), this.snapshot.pendingCount),
            isDark: this.readBool(call.argument('isDark'), this.snapshot.isDark),
            collapsed: this.readBool(call.argument('collapsed'), this.snapshot.collapsed),
            visible: this.readBool(call.argument('visible'), this.snapshot.visible),
            bottomInset: this.readNumber(call.argument('bottomInset'), this.snapshot.bottomInset),
          };
          this.snapshot = next;
          if (this.onUpdate !== null) {
            this.onUpdate(next);
          }
          result.success(null);
        } else {
          result.notImplemented();
        }
      },
    });
  }

  attachComponent(cb: (next: HarmonyTabsStateSnapshot) => void): void {
    this.onUpdate = cb;
    cb(this.snapshot);
  }

  detachComponent(): void {
    this.onUpdate = null;
  }

  notifyTabSelected(index: number): void {
    this.snapshot = {
      selectedIndex: index,
      pendingCount: this.snapshot.pendingCount,
      isDark: this.snapshot.isDark,
      collapsed: this.snapshot.collapsed,
      visible: this.snapshot.visible,
      bottomInset: this.snapshot.bottomInset,
    };
    this.channel.invokeMethod('onTabSelected', index);
  }

  private readInt(raw: Any, fallback: number): number {
    return typeof raw === 'number' ? Math.trunc(raw) : fallback;
  }

  private readNumber(raw: Any, fallback: number): number {
    return typeof raw === 'number' ? raw : fallback;
  }

  private readBool(raw: Any, fallback: boolean): boolean {
    return typeof raw === 'boolean' ? raw : fallback;
  }
}

export class HarmonyTabsPlatformViewFactory extends PlatformViewFactory {
  private readonly messenger: BinaryMessenger;

  constructor(messenger: BinaryMessenger) {
    super(StandardMessageCodec.INSTANCE);
    this.messenger = messenger;
  }

  public create(_context: common.Context, _viewId: number, args: Any): PlatformView {
    const initial = this.parseInitialArgs(args as Object);
    const controller = new HarmonyTabsStateController(this.messenger, initial);
    return new HarmonyTabsPlatformView(controller);
  }

  private parseInitialArgs(args: Object | null | undefined): HarmonyTabsStateSnapshot {
    const fallback: HarmonyTabsStateSnapshot = {
      selectedIndex: 0,
      pendingCount: 0,
      isDark: false,
      collapsed: false,
      visible: true,
      bottomInset: 0,
    };
    if (args instanceof Map) {
      const map: Map<string, Object> = args as Map<string, Object>;
      const sel: Object | undefined = map.get('selectedIndex');
      const badge: Object | undefined = map.get('pendingCount');
      const dark: Object | undefined = map.get('isDark');
      const collapsed: Object | undefined = map.get('collapsed');
      const visible: Object | undefined = map.get('visible');
      const inset: Object | undefined = map.get('bottomInset');
      return {
        selectedIndex: typeof sel === 'number' ? Math.trunc(sel) : 0,
        pendingCount: typeof badge === 'number' ? Math.trunc(badge) : 0,
        isDark: typeof dark === 'boolean' ? dark : false,
        collapsed: typeof collapsed === 'boolean' ? collapsed : false,
        visible: typeof visible === 'boolean' ? visible : true,
        bottomInset: typeof inset === 'number' ? inset : 0,
      };
    }
    return fallback;
  }
}

export class HarmonyTabsPlatformView extends PlatformView {
  readonly stateController: HarmonyTabsStateController;

  constructor(stateController: HarmonyTabsStateController) {
    super();
    this.stateController = stateController;
  }

  getType(): string {
    return 'dev.verdor.mobile/harmony_tabs_view';
  }

  getView(): WrappedBuilder<[Params]> {
    return new WrappedBuilder(buildHarmonyTabsView);
  }

  dispose(): void {
    this.stateController.detachComponent();
  }
}

@Builder
export function buildHarmonyTabsView(params: Params): void {
  HarmonyNativeTabsHost({
    platformView: params.platformView as HarmonyTabsPlatformView,
  })
}

@Component
struct HarmonyNativeTabsHost {
  platformView: HarmonyTabsPlatformView = undefined as ESObject as HarmonyTabsPlatformView;
  private readonly tabsController: HdsTabsController = new HdsTabsController();

  @State selectedIndex: number = 0;
  @State pendingCount: number = 0;
  @State isDark: boolean = false;
  @State isCollapsed: boolean = false;
  @State isVisible: boolean = true;
  @State bottomInset: number = 0;

  aboutToAppear(): void {
    this.platformView.stateController.attachComponent((next: HarmonyTabsStateSnapshot): void => {
      const prevIndex = this.selectedIndex;
      const prevCollapsed = this.isCollapsed;
      this.selectedIndex = next.selectedIndex;
      this.pendingCount = next.pendingCount;
      this.isDark = next.isDark;
      this.isVisible = next.visible;
      this.bottomInset = next.bottomInset;
      if (prevIndex !== next.selectedIndex) {
        this.tabsController.changeIndex(next.selectedIndex);
      }
      if (prevCollapsed !== next.collapsed) {
        this.getUIContext()?.animateTo(
          {
            duration: 220,
            curve: Curve.EaseOut,
          },
          (): void => {
            this.isCollapsed = next.collapsed;
          },
        );
      } else {
        this.isCollapsed = next.collapsed;
      }
    });
  }

  aboutToDisappear(): void {
    this.platformView.stateController.detachComponent();
  }

  private accentHex(): string {
    return this.isDark ? '#4A9976' : '#1E5641';
  }

  private mutedHex(): string {
    return this.isDark ? '#979BA6' : '#66666E';
  }

  private createTabStyle(
    label: string,
    normalRes: Resource,
    selectedRes: Resource,
  ): BottomTabBarStyle {
    const accent = this.accentHex();
    const muted = this.mutedHex();
    const iconSize = this.isCollapsed ? 20 : 22;
    const normalSymbol = new SymbolGlyphModifier(normalRes)
      .fontSize(iconSize)
      .fontColor([muted]);
    const selectedSymbol = new SymbolGlyphModifier(selectedRes)
      .fontSize(iconSize)
      .fontColor([accent]);
    return BottomTabBarStyle.of(
      {
        normal: normalSymbol,
        selected: selectedSymbol,
      },
      label,
    )
      .iconStyle({
        unselectedColor: muted,
        selectedColor: accent,
      })
      .labelStyle({
        unselectedColor: muted,
        selectedColor: accent,
        font: {
          size: this.isCollapsed ? 9.5 : 10,
          weight: FontWeight.Medium,
        },
      });
  }

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      // 官方 HdsTabs 悬浮胶囊标准规范：
      // - 3 页签采用官方推荐断点宽度 248 / 272 / 328（滚动收紧为 204 / 224 / 256）水平居中
      // - 不挂横向 miniBar 避免挤压主胶囊左偏；由 barBottomMargin 精准叠加底部安全区避让手势条
      HdsTabs({
        barPosition: BarPosition.End,
        index: this.selectedIndex,
        controller: this.tabsController,
      }) {
        TabContent() {
          Column()
            .width('100%')
            .height('100%')
            .backgroundColor(Color.Transparent)
        }
        .tabBar(
          this.createTabStyle(
            '会话',
            $r('sys.symbol.ellipsis_message'),
            $r('sys.symbol.ellipsis_message_fill'),
          ),
        )

        TabContent() {
          Column()
            .width('100%')
            .height('100%')
            .backgroundColor(Color.Transparent)
        }
        .tabBar(
          this.createTabStyle(
            this.pendingCount > 0 ? `待办(${this.pendingCount})` : '待办',
            $r('sys.symbol.checkmark_square_on_square'),
            $r('sys.symbol.checkmark_square_on_square_fill'),
          ),
        )

        TabContent() {
          Column()
            .width('100%')
            .height('100%')
            .backgroundColor(Color.Transparent)
        }
        .tabBar(
          this.createTabStyle(
            '设备',
            $r('sys.symbol.matebook'),
            $r('sys.symbol.matebook_fill'),
          ),
        )
      }
      .vertical(false)
      .scrollable(false)
      .barOverlap(true)
      .barBackgroundColor(Color.Transparent)
      .barFloatingStyle({
        barWidth: this.isCollapsed
          ? {
              smallWidth: 204,
              mediumWidth: 224,
              largeWidth: 256,
            }
          : {
              smallWidth: 248,
              mediumWidth: 272,
              largeWidth: 328,
            },
        barSideMargin: 24,
        barBottomMargin: this.bottomInset > 0
          ? this.bottomInset + (this.isCollapsed ? 0 : 4)
          : (this.isCollapsed ? 10 : 16),
        barOpacity: this.isCollapsed ? 0.90 : 1.0,
        systemMaterialEffect: {
          materialType: hdsMaterial.MaterialType.IMMERSIVE,
          materialLevel: hdsMaterial.MaterialLevel.ADAPTIVE,
        },
      })
      .onSelected((index: number): void => {
        if (this.selectedIndex !== index) {
          this.selectedIndex = index;
          this.platformView.stateController.notifyTabSelected(index);
        }
      })
      .width('100%')
      .height('100%')
      .backgroundColor(Color.Transparent)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Transparent)
    .visibility(this.isVisible ? Visibility.Visible : Visibility.None)
  }
}
