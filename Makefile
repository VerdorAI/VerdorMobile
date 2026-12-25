FLUTTER ?= $(HOME)/fvm/versions/3.50.0-ohos-pre/bin/flutter
DART ?= $(HOME)/fvm/versions/3.50.0-ohos-pre/bin/dart
OHOS_TOOLS ?= $(HOME)/command-line-tools
export HOS_SDK_HOME ?= $(OHOS_TOOLS)/sdk
export DEVECO_SDK_HOME ?= $(OHOS_TOOLS)/sdk
export PATH := $(dir $(FLUTTER)):$(HOME)/.pub-cache/bin:$(OHOS_TOOLS)/bin:$(PATH)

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
check-boundaries:
	@echo "==> 校验 lib/domain/ 零 package:flutter 导入..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:flutter" lib/domain/
	@echo "==> 校验 lib/ui/renderers/ 零 material_ui / cupertino_ui 耦合..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:(material_ui|cupertino_ui|flutter/material|flutter/cupertino)" lib/ui/renderers/
	@echo "==> 校验 cupertino_ui 仅限 lib/app/ 与 lib/ui/shell/..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:cupertino_ui" lib/features/ lib/ui/theme/ lib/ui/icons/ lib/ui/overlays/ 2>/dev/null
	@echo "==> 校验全仓零 package:xterm/(xterm|ui).dart 导入（仅允许 xterm/core.dart）..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:xterm/(xterm|ui)\.dart'" lib/
	@echo "==> 校验 package:fl_chart 严格单点收口于 lib/ui/renderers/verdor_chart_renderer.dart..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:fl_chart/" lib/ | grep -v "^lib/ui/renderers/verdor_chart_renderer.dart:"
	@echo "==> 校验全仓零已弃用内置 material / cupertino 与 MD3(material_ui) 导入..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:(material_ui|flutter/(material|cupertino)\.dart)'" lib/
	@echo "==> 校验 lib/ui/ 零反向依赖 features/data/transport/platform..."
	@! grep -rnE "^(import|export)[[:space:]]+'package:verdor_mobile/(features|data|transport|platform)/" lib/ui/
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
