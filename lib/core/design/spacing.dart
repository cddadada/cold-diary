import 'package:flutter/material.dart';

/// 冷日记间距系统 - 极端留白，禅意布局
///
/// 设计原则：
/// - 不是标准的8px网格（太死板）
/// - 使用4倍数系统，但更灵活
/// - 大量留白让思想呼吸
class ColdDiarySpacing {
  ColdDiarySpacing._();

  // ==================== 基础间距 ====================

  /// 极小间距：4px - 元素内部紧凑排列
  static const double xs = 4.0;

  /// 小间距：8px - 相关元素之间
  static const double sm = 8.0;

  /// 中间距：16px - 标准间距（卡片内部、列表项）
  static const double md = 16.0;

  /// 大间距：32px - 区块之间（2倍标准）
  static const double lg = 32.0;

  /// 超大间距：64px - 页面级区块（4倍标准）
  static const double xl = 64.0;

  /// 极大间距：128px - 页面间距（8倍标准，极少数情况）
  static const double xxl = 128.0;

  // ==================== 特殊间距 ====================

  /// 屏幕水平边距：24px - 左右留白
  static const double screenHorizontal = 24.0;

  /// 屏幕垂直边距：32px - 上下留白
  static const double screenVertical = 32.0;

  /// 卡片圆角：12px - 温和的圆角
  static const double cardRadius = 12.0;

  /// 按钮圆角：8px - 轻微圆角
  static const double buttonRadius = 8.0;

  /// 对话气泡圆角：16px - 更圆润
  static const double bubbleRadius = 16.0;

  /// 图标大小：24px - 标准图标
  static const double iconSize = 24.0;

  /// 图标小：16px - 小图标
  static const double iconSizeSmall = 16.0;

  /// 图标大：32px - 大图标
  static const double iconSizeLarge = 32.0;

  // ==================== EdgeInsets快捷方法 ====================

  /// 全部边距相同
  static EdgeInsets all(double value) => EdgeInsets.all(value);

  /// 水平边距
  static EdgeInsets horizontal(double value) =>
      EdgeInsets.symmetric(horizontal: value);

  /// 垂直边距
  static EdgeInsets vertical(double value) =>
      EdgeInsets.symmetric(vertical: value);

  /// 只有底部
  static EdgeInsets bottom(double value) => EdgeInsets.only(bottom: value);

  /// 只有顶部
  static EdgeInsets top(double value) => EdgeInsets.only(top: value);

  // ==================== 预定义EdgeInsets ====================

  /// 卡片内边距
  static const EdgeInsets cardPadding = EdgeInsets.all(md);

  /// 列表项内边距
  static const EdgeInsets listItemPadding =
      EdgeInsets.symmetric(horizontal: screenHorizontal, vertical: sm);

  /// 页面边距
  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: screenHorizontal, vertical: screenVertical);

  /// 对话气泡内边距（AI）
  static const EdgeInsets aiBubblePadding =
      EdgeInsets.all(md);

  /// 对话气泡内边距（用户）
  static const EdgeInsets userBubblePadding =
      EdgeInsets.symmetric(horizontal: lg, vertical: sm);
}

/// SizedBox快捷方式
class ColdDiaryGaps {
  ColdDiaryGaps._();

  static const SizedBox xs = SizedBox(width: ColdDiarySpacing.xs, height: ColdDiarySpacing.xs);
  static const SizedBox sm = SizedBox(width: ColdDiarySpacing.sm, height: ColdDiarySpacing.sm);
  static const SizedBox md = SizedBox(width: ColdDiarySpacing.md, height: ColdDiarySpacing.md);
  static const SizedBox lg = SizedBox(width: ColdDiarySpacing.lg, height: ColdDiarySpacing.lg);
  static const SizedBox xl = SizedBox(width: ColdDiarySpacing.xl, height: ColdDiarySpacing.xl);

  /// 水平间距
  static const SizedBox gapXs = SizedBox(width: ColdDiarySpacing.xs);
  static const SizedBox gapSm = SizedBox(width: ColdDiarySpacing.sm);
  static const SizedBox gapMd = SizedBox(width: ColdDiarySpacing.md);
  static const SizedBox gapLg = SizedBox(width: ColdDiarySpacing.lg);

  /// 垂直间距
  static const SizedBox gapVerticalXs = SizedBox(height: ColdDiarySpacing.xs);
  static const SizedBox gapVerticalSm = SizedBox(height: ColdDiarySpacing.sm);
  static const SizedBox gapVerticalMd = SizedBox(height: ColdDiarySpacing.md);
  static const SizedBox gapVerticalLg = SizedBox(height: ColdDiarySpacing.lg);
}
