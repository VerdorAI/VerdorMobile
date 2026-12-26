DEFAULT_FVM_FLUTTER := $(HOME)/fvm/versions/3.50.0-ohos-pre/bin/flutter
DEFAULT_FVM_DART := $(HOME)/fvm/versions/3.50.0-ohos-pre/bin/dart
FLUTTER ?= $(if $(wildcard $(DEFAULT_FVM_FLUTTER)),$(DEFAULT_FVM_FLUTTER),$(shell command -v flutter 2>/dev/null || echo flutter))
DART ?= $(if $(wildcard $(DEFAULT_FVM_DART)),$(DEFAULT_FVM_DART),$(shell command -v dart 2>/dev/null || echo dart))

OHOS_TOOLS ?= $(HOME)/command-line-tools
MACOS_DEVECO_SDK := /Applications/DevEco-Studio.app/Contents/sdk
DEFAULT_OHOS_SDK := $(if $(wildcard $(OHOS_TOOLS)/sdk),$(OHOS_TOOLS)/sdk,$(if $(wildcard $(MACOS_DEVECO_SDK)),$(MACOS_DEVECO_SDK),$(OHOS_TOOLS)/sdk))
export HOS_SDK_HOME ?= $(DEFAULT_OHOS_SDK)
export DEVECO_SDK_HOME ?= $(DEFAULT_OHOS_SDK)
FLUTTER_BIN_PATH := $(if $(findstring /,$(FLUTTER)),$(dir $(FLUTTER)):,)
export PATH := $(FLUTTER_BIN_PATH)$(HOME)/.pub-cache/bin:$(OHOS_TOOLS)/bin:$(PATH)

.PHONY: pub-get analyze test test-unit test-integration test-widget check-boundaries gen-proto build-ios build-apk build-hap

pub-get:
	$(FLUTTER) pub get

analyze:
	$(FLUTTER) analyze

test-unit:
	$(DART) test test/unit/

test-integration:
	$(DART) test test/integration/

test-widget:
	$(FLUTTER) test test/widget/

test: check-boundaries analyze test-unit test-integration test-widget

# 架构硬红线静态巡检（design/0018 & spec/0013）
# 注意：统一要求 grep 退出码严格为 1（无违规匹配且目录全部真实可读），杜绝 `! grep` 将目录缺失退出码 2 取反为 0 的漏检陷阱。
check-boundaries:
	@echo "==> 校验 lib/domain/ 零 package:flutter 导入..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:flutter" lib/domain/ || rc=$$?; test $$rc -eq 1)
	@echo "==> 校验 lib/ui/renderers/ 零 material_ui / cupertino_ui 耦合..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:(material_ui|cupertino_ui|flutter/material|flutter/cupertino)" lib/ui/renderers/ || rc=$$?; test $$rc -eq 1)
	@echo "==> 校验 cupertino_ui 仅限 lib/app/ 与 lib/ui/shell/..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:cupertino_ui" lib/core/ lib/platform/ lib/transport/ lib/data/ lib/domain/ lib/features/ lib/ui/theme/ lib/ui/icons/ lib/ui/overlays/ lib/ui/renderers/ || rc=$$?; test $$rc -eq 1)
	@echo "==> 校验全仓零 package:xterm/(xterm|ui).dart 导入（仅允许 xterm/core.dart）..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:xterm/(xterm|ui)\.dart'" lib/ || rc=$$?; test $$rc -eq 1)
	@echo "==> 校验 package:fl_chart 严格单点收口于 lib/ui/renderers/verdor_chart_renderer.dart..."
	@test -f lib/ui/renderers/verdor_chart_renderer.dart
	@(raw=$$(grep -rnE "^(import|export)[[:space:]]+'package:fl_chart/" lib/); rc=$$?; test $$rc -le 1 && ! printf '%s\n' "$$raw" | grep -vE "^$$|^lib/ui/renderers/verdor_chart_renderer\.dart:")
	@echo "==> 校验全仓零已弃用内置 material / cupertino 与 MD3(material_ui) 导入..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:(material_ui|flutter/(material|cupertino)\.dart)'" lib/ || rc=$$?; test $$rc -eq 1)
	@echo "==> 校验 lib/ui/ 零反向依赖 features/data/transport/platform..."
	@(rc=0; grep -rnE "^(import|export)[[:space:]]+'package:verdor_mobile/(features|data|transport|platform)/" lib/ui/ || rc=$$?; test $$rc -eq 1)
	@echo "✓ 所有架构红线校验通过"

gen-proto:
	mkdir -p lib/core/gen
	protoc --dart_out=grpc:lib/core/gen -I proto proto/verdor/core/v1/*.proto proto/verdor/hub/v1/*.proto

build-ios:
	$(FLUTTER) build ios --no-codesign

build-apk:
	$(FLUTTER) build apk --release

build-hap:
	$(FLUTTER) build hap --release
