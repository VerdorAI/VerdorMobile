/// VerdorMobile 应用启动入口。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/app/app.dart';

/// 启动幽篁移动三端应用并装配全局 [ProviderScope]。
void main() {
  runApp(const ProviderScope(child: VerdorMobileApp()));
}
