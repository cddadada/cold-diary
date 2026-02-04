import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/home/home_page.dart';
import '../screens/journal/recording_page.dart';
import '../screens/journal/conversation_page.dart';
import '../core/design/animations.dart';

/// 全局路由key，用于导航控制
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// 路由配置
final router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      pageBuilder: (context, state) => ColdDiaryPageTransitions.fadeThrough(
        child: const HomePage(),
      ),
    ),

    GoRoute(
      path: '/recording',
      name: 'recording',
      pageBuilder: (context, state) => ColdDiaryPageTransitions.slideInFromBottom(
        child: const RecordingPage(),
      ),
    ),

    GoRoute(
      path: '/conversation',
      name: 'conversation',
      pageBuilder: (context, state) => ColdDiaryPageTransitions.slideInFromBottom(
        child: const ConversationPage(),
      ),
    ),

    GoRoute(
      path: '/journal-result',
      name: 'journal-result',
      pageBuilder: (context, state) {
        // TODO: 创建日记结果页面
        return ColdDiaryPageTransitions.slideInFromBottom(
          child: const Scaffold(
            body: Center(
              child: Text('日记结果页面（待实现）'),
            ),
          ),
        );
      },
    ),
  ],
);
