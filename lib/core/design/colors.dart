import 'package:flutter/material.dart';

/// 冷日记色彩系统 - 白色极简禅意风
///
/// 设计原则：
/// - 不是冷淡的白，而是纯净的白
/// - 单一强调色（墨蓝），极少使用
/// - 所有颜色服务于"看见自己"的目标
class ColdDiaryColors {
  ColdDiaryColors._();

  // ==================== 主色调 ====================

  /// 背景色：米白，不是刺眼的#FFFFFF
  static const Color background = Color(0xFFFAFAFA);

  /// 表面色：纯白，用于卡片和悬浮元素
  static const Color surface = Color(0xFFFFFFFF);

  // ==================== 文字层次 ====================

  /// 主要文字：深灰，不是纯黑（更柔和）
  static const Color textPrimary = Color(0xFF1A1A1A);

  /// 次要文字：中灰（用于辅助说明）
  static const Color textSecondary = Color(0xFF666666);

  /// 第三级文字：浅灰（用于占位符）
  static const Color textTertiary = Color(0xFF999999);

  // ==================== 强调色 ====================

  /// 主强调色：墨蓝，极少使用
  /// 只有在最关键的时刻才出现（如"开始新日记"按钮）
  static const Color accent = Color(0xFF2B3A42);

  /// 浅墨蓝：用于hover状态、轻微强调
  static const Color accentDim = Color(0xFF4A5A66);

  /// 极浅墨蓝：用于背景装饰、分隔线
  static const Color accentPale = Color(0xFFE8EBED);

  // ==================== 功能色 ====================

  /// 正向色：墨绿（完成、成功）
  static const Color positive = Color(0xFF2E5C4E);

  /// 负向色：黯红（删除、警告）
  static const Color negative = Color(0xFF8B3A3A);

  /// 信息色：石蓝（提示、帮助）
  static const Color info = Color(0xFF4A6A7A);

  // ==================== 波纹色（录音时渐变）====================

  /// 波纹起始色：浅灰
  static const Color rippleStart = Color(0xFFE0E0E0);

  /// 波纹中间色：中灰蓝
  static const Color rippleMiddle = Color(0xFF9CA8B0);

  /// 波纹结束色：藏蓝（录音5分钟后达到）
  static const Color rippleEnd = Color(0xFF3B5998);

  // ==================== 遮罩和阴影 ====================

  /// 浅遮罩：用于模态底部背景
  static const Color overlayLight = Color(0x80000000);

  /// 深遮罩：用于全屏模态背景
  static const Color overlayDark = Color(0xCC000000);

  /// 卡片阴影：极淡，不破坏极简
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];

  /// 浮动阴影：用于悬浮按钮
  static const List<BoxShadow> floatingShadow = [
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
}

/// Material Design 3 颜色方案适配
class ColdDiaryLightTheme {
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: ColdDiaryColors.accent,
    onPrimary: Colors.white,
    secondary: ColdDiaryColors.accentDim,
    onSecondary: Colors.white,
    error: ColdDiaryColors.negative,
    onError: Colors.white,
    background: ColdDiaryColors.background,
    onBackground: ColdDiaryColors.textPrimary,
    surface: ColdDiaryColors.surface,
    onSurface: ColdDiaryColors.textPrimary,
    surfaceVariant: ColdDiaryColors.accentPale,
    onSurfaceVariant: ColdDiaryColors.textSecondary,
    outline: ColdDiaryColors.accentPale,
  );
}
