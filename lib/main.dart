/// VerdorMobile 应用启动入口。
///
/// 依据 `design/0018` 与 `spec/0013`：作为移动三端（iOS / Android / HarmonyOS NEXT）
/// 唯一进程入口，挂载根级 [ProviderScope] 与纯 `WidgetsApp.router` 装配器 [VerdorMobileApp]。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/app/app.dart';

/// 启动幽篁移动三端应用并装配全局 [ProviderScope]。
void main() {
  runApp(const ProviderScope(child: VerdorMobileApp()));
}
