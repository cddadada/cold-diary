import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/// 冷日记字体系统 - 独特、优雅、有温度
///
/// 设计原则：
/// - 拒绝常见字体（Inter、Roboto、Arial）
/// - 选择有人文温度的独特字体
/// - 中英文搭配，兼顾美感和可读性
class ColdDiaryTypography {
  ColdDiaryTypography._();

  // ==================== 字体家族 ====================

  /// 显示字体：衬线体，用于标题和重要文字
  ///
  /// 为什么要用衬线体？
  /// - 传递"书写"的质感
  /// - 庄重、优雅，符合"反思"的气质
  /// - 与sans-serif形成对比，视觉层次更清晰
  static const String fontFamilyDisplay = 'Noto Serif SC';

  /// 正文字体：几何人文体，用于正文和UI文字
  ///
  /// 为什么要选IBM Plex Sans？
  /// - IBM的开放字体，有信誉感
  /// - 人文主义几何体，清晰但不机械
  /// - 比Inter更有性格
  /// - 比Roboto更现代
  static const String fontFamilyBody = 'IBM Plex Sans';

  /// 手写字体：用于AI对话气泡
  ///
  /// 为什么要用手写字体？
  /// - 像朋友在纸上留下的笔记
  /// - 与"完美气泡"的机械感形成对比
  /// - 传递温度和人性
  static const String fontFamilyHandwriting = 'Caveat';

  /// 等宽字体：用于统计数据、代码
  static const String fontFamilyMono = 'Space Mono';

  // ==================== TextTheme ====================

  static const TextTheme lightTextTheme = TextTheme(
    // ==================== 显示字体（衬线体）====================

    /// 大标题：用于页面主标题（如"冷日记"）
    displayLarge: TextStyle(
      fontFamily: fontFamilyDisplay,
      fontSize: 57,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.25,
      height: 1.1,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 中标题：用于章节标题
    displayMedium: TextStyle(
      fontFamily: fontFamilyDisplay,
      fontSize: 45,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.15,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 小标题：用于卡片标题
    displaySmall: TextStyle(
      fontFamily: fontFamilyDisplay,
      fontSize: 36,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.2,
      color: ColdDiaryColors.textPrimary,
    ),

    // ==================== 标题字体（几何体）====================

    /// H1：页面级标题
    headlineLarge: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 32,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.5,
      height: 1.2,
      color: ColdDiaryColors.textPrimary,
    ),

    /// H2：章节标题
    headlineMedium: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 28,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      height: 1.25,
      color: ColdDiaryColors.textPrimary,
    ),

    /// H3：卡片标题
    headlineSmall: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 24,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      height: 1.3,
      color: ColdDiaryColors.textPrimary,
    ),

    // ==================== 正文字体 ====================

    /// 正文大：用于重要段落
    bodyLarge: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.15,
      height: 1.5,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 正文中：用于普通段落
    bodyMedium: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      height: 1.5,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 正文小：用于辅助说明
    bodySmall: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      height: 1.5,
      color: ColdDiaryColors.textSecondary,
    ),

    // ==================== 标签字体 ====================

    /// 标签大：用于按钮文字
    labelLarge: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      height: 1.4,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 标签中：用于小按钮
    labelMedium: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
      height: 1.4,
      color: ColdDiaryColors.textPrimary,
    ),

    /// 标签小：用于Tag、Badge
    labelSmall: TextStyle(
      fontFamily: fontFamilyBody,
      fontSize: 10,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.3,
      height: 1.3,
      color: ColdDiaryColors.textSecondary,
    ),
  );

  // ==================== 特殊样式 ====================

  /// AI对话气泡样式：手写字体
  static const TextStyle aiMessage = TextStyle(
    fontFamily: fontFamilyHandwriting,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
    height: 1.6,
    color: ColdDiaryColors.textPrimary,
  );

  /// 用户消息样式：几何体，略粗
  static const TextStyle userMessage = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.5,
    color: Colors.white,
  );

  /// 统计数字样式：等宽字体
  static const TextStyle statisticNumber = TextStyle(
    fontFamily: fontFamilyMono,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
    height: 1.2,
    color: ColdDiaryColors.accent,
  );

  /// 统计标签样式：小字
  static const TextStyle statisticLabel = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.3,
    height: 1.4,
    color: ColdDiaryColors.textSecondary,
  );
}

// ==================== 字体导入（pubspec.yaml）====================
///
/// fonts:
///   - family: Noto Serif SC
///     fonts:
///       - asset: fonts/NotoSerifSC-Regular.ttf
///       - asset: fonts/NotoSerifSC-Bold.ttf
///   - family: IBM Plex Sans
///     fonts:
///       - asset: fonts/IBMPlexSans-Regular.ttf
///       - asset: fonts/IBMPlexSans-Medium.ttf
///       - asset: fonts/IBMPlexSans-SemiBold.ttf
///   - family: Caveat
///     fonts:
///       - asset: fonts/Caveat-Regular.ttf
///   - family: Space Mono
///     fonts:
///       - asset: fonts/SpaceMono-Regular.ttf
///
// 注意：实际使用时需要下载这些字体文件并放到fonts/目录
