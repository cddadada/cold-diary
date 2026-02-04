import 'package:flutter/material.dart';

/// 冷日记动画系统 - 慢节奏，抗焦虑
///
/// 设计原则：
/// - 400ms而不是300ms：多100ms让眼睛跟上
/// - easeOutQuart：四次函数，更优雅
/// - 2秒呼吸周期：匹配人类呼吸节奏
/// - 不追求"快"，而是"对"
class ColdDiaryAnimations {
  ColdDiaryAnimations._();

  // ==================== 速度定义 ====================

  /// 极快：150ms - 微交互（按钮按下、hover）
  static const Duration instant = Duration(milliseconds: 150);

  /// 快速：250ms - 小元素出现（tooltip、badge）
  static const Duration fast = Duration(milliseconds: 250);

  /// 标准：400ms - 页面切换、淡入淡出（比标准的300ms慢100ms）
  static const Duration normal = Duration(milliseconds: 400);

  /// 缓慢：600ms - 大元素移动（modal展开）
  static const Duration slow = Duration(milliseconds: 600);

  /// 极慢：1000ms - 页面加载序列
  static const Duration slower = Duration(milliseconds: 1000);

  /// 呼吸周期：2000ms - 波纹动画、呼吸效果
  static const Duration breathing = Duration(milliseconds: 2000);

  // ==================== 曲线定义 ====================

  /// 标准缓出：easeOut - 快速开始，缓慢结束
  static const Curve easeOut = Curves.easeOut;

  /// 四次缓出：easeOutQuart - 更优雅的缓出
  ///
  /// 为什么要用quart？
  /// - easeOut太常见
  /// - easeOutQuart四次函数，结束更柔和
  /// - 视觉上更"从容"
  static const Curve easeOutQuart = Curves.easeOutQuart;

  /// 缓入缓出：easeInOut - 两端柔和
  static const Curve easeInOut = Curves.easeInOut;

  /// 弹簧曲线：模拟物理弹跳（极少使用）
  static const Curve spring = Curves.elasticOut;

  // ==================== 预定义动画 ====================

  /// 淡入动画（标准速度）
  static Animation<double> fadeIn(AnimationController controller) {
    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOutQuart,
      ),
    );
  }

  /// 淡出动画（标准速度）
  static Animation<double> fadeOut(AnimationController controller) {
    return Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOut,
      ),
    );
  }

  /// 从下淡入（页面切换）
  static Animation<Offset> slideInUp(AnimationController controller) {
    return Tween<Offset>(
      begin: const Offset(0, 0.1), // 从下10%开始
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOutQuart,
      ),
    );
  }

  /// 从上淡入（modal展开）
  static Animation<Offset> slideInDown(AnimationController controller) {
    return Tween<Offset>(
      begin: const Offset(0, -0.1), // 从上10%开始
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOutQuart,
      ),
    );
  }

  /// 缩放淡入（中心元素出现）
  static Animation<double> scaleIn(AnimationController controller) {
    return Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOutQuart,
      ),
    );
  }

  /// 呼吸动画（波纹、加载动画）
  static Animation<double> breathing(AnimationController controller) {
    return TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.8, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: easeInOut,
          ),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.8).animate(
          CurvedAnimation(
            parent: controller,
            curve: easeInOut,
          ),
        ),
        weight: 50,
      ),
    ]).animate(controller);
  }

  /// 波纹扩散（录音动画）
  static Animation<double> rippleExpand(AnimationController controller) {
    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeOut,
      ),
    );
  }

  /// 颜色渐变（录音时间增长：浅灰→深蓝）
  static Animation<Color?> colorTransition(
    AnimationController controller,
    Color begin,
    Color end,
  ) {
    return ColorTween(begin: begin, end: end).animate(
      CurvedAnimation(
        parent: controller,
        curve: easeInOut,
      ),
    );
  }
}

/// 页面过渡路由
class ColdDiaryPageTransitions {
  ColdDiaryPageTransitions._();

  /// 淡入淡出页面切换
  static PageRouteBuilder<T> fadeThrough<T>({
    required Widget child,
    Duration duration = ColdDiaryAnimations.normal,
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: ColdDiaryAnimations.fadeIn(animation as AnimationController>),
          child: child,
        );
      },
    );
  }

  /// 从上滑入（modal、sheet）
  static PageRouteBuilder<T> slideInFromTop<T>({
    required Widget child,
    Duration duration = ColdDiaryAnimations.slow,
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = ColdDiaryAnimations.slideInDown(animation as AnimationController);
        final fadeAnimation = ColdDiaryAnimations.fadeIn(animation as AnimationController);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
    );
  }

  /// 从下滑入（标准页面切换）
  static PageRouteBuilder<T> slideInFromBottom<T>({
    required Widget child,
    Duration duration = ColdDiaryAnimations.normal,
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = ColdDiaryAnimations.slideInUp(animation as AnimationController);
        final fadeAnimation = ColdDiaryAnimations.fadeIn(animation as AnimationController);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
    );
  }

  /// 缩放淡入（modal、dialog）
  static PageRouteBuilder<T> scaleIn<T>({
    required Widget child,
    Duration duration = ColdDiaryAnimations.normal,
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final scaleAnimation = ColdDiaryAnimations.scaleIn(animation as AnimationController);
        final fadeAnimation = ColdDiaryAnimations.fadeIn(animation as AnimationController);

        return ScaleTransition(
          scale: scaleAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
    );
  }
}
