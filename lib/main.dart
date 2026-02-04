import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/design/theme.dart';
import 'config/routes.dart';
import 'screens/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: 初始化Hive
  // TODO: 初始化数据库
  // TODO: 加载用户配置

  runApp(
    const ProviderScope(
      child: ColdDiaryApp(),
    ),
  );
}

/// 冷日记App - 主入口
class ColdDiaryApp extends StatelessWidget {
  const ColdDiaryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '冷日记',
      debugShowCheckedModeBanner: false,

      // 主题
      theme: ColdDiaryTheme.light,
      darkTheme: ColdDiaryTheme.dark,
      themeMode: ThemeMode.system,

      // 路由
      routerConfig: router,

      // 构建器
      builder: (context, child) {
        // 全局字体配置
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: 1.0, // 固定文字缩放，保持设计一致
          ),
          child: child!,
        );
      },
    );
  }
}
