import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';
import 'spacing.dart';
import 'animations.dart';

/// 冷日记主题配置 - 白色极简禅意风
///
/// 使用方式：
/// ```dart
/// MaterialApp(
///   theme: ColdDiaryTheme.light,
///   darkTheme: ColdDiaryTheme.dark,
///   themeMode: ThemeMode.system,
///   ...
/// )
/// ```
class ColdDiaryTheme {
  ColdDiaryTheme._();

  /// 亮色主题（默认）
  static ThemeData get light {
    return ThemeData(
      // ==================== 基础配置 ====================
      useMaterial3: true,
      brightness: Brightness.light,

      // ==================== 颜色方案 ====================
      colorScheme: ColdDiaryLightTheme.lightColorScheme,

      // ==================== 字体主题 ====================
      typography: ColdDiaryTypography.lightTextTheme,

      // ==================== AppBar主题 ====================
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: ColdDiaryColors.surface,
        foregroundColor: ColdDiaryColors.textPrimary,
        titleTextStyle: TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyDisplay,
          fontSize: 20,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          color: ColdDiaryColors.textPrimary,
        ),
        iconTheme: IconThemeData(
          color: ColdDiaryColors.textPrimary,
          size: ColdDiarySpacing.iconSize,
        ),
      ),

      // ==================== 卡片主题 ====================
      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ColdDiarySpacing.cardRadius),
        ),
        color: ColdDiaryColors.surface,
        shadowColor: Colors.transparent,
        margin: const EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.screenHorizontal,
          vertical: ColdDiarySpacing.sm,
        ),
      ),

      // ==================== 按钮主题 ====================
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(ColdDiaryColors.accent),
          foregroundColor: MaterialStateProperty.all(Colors.white),
          elevation: MaterialStateProperty.all(0),
          padding: MaterialStateProperty.all(
            const EdgeInsets.symmetric(
              horizontal: ColdDiarySpacing.lg,
              vertical: ColdDiarySpacing.md,
            ),
          ),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius),
            ),
          ),
          textStyle: MaterialStateProperty.all(
            const TextStyle(
              fontFamily: ColdDiaryTypography.fontFamilyBody,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: MaterialStateProperty.all(ColdDiaryColors.textPrimary),
          elevation: MaterialStateProperty.all(0),
          padding: MaterialStateProperty.all(
            const EdgeInsets.symmetric(
              horizontal: ColdDiarySpacing.md,
              vertical: ColdDiarySpacing.sm,
            ),
          ),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius),
            ),
          ),
          textStyle: MaterialStateProperty.all(
            const TextStyle(
              fontFamily: ColdDiaryTypography.fontFamilyBody,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),

      // ==================== 输入框主题 ====================
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: ColdDiaryColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(ColdDiarySpacing.buttonRadius)),
          borderSide: BorderSide(color: ColdDiaryColors.accentPale, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(ColdDiarySpacing.buttonRadius)),
          borderSide: BorderSide(color: ColdDiaryColors.accentPale, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(ColdDiarySpacing.buttonRadius)),
          borderSide: BorderSide(color: ColdDiaryColors.accent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(ColdDiarySpacing.buttonRadius)),
          borderSide: BorderSide(color: ColdDiaryColors.negative, width: 1),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.md,
          vertical: ColdDiarySpacing.md,
        ),
        hintStyle: TextStyle(
          color: ColdDiaryColors.textTertiary,
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 14,
        ),
      ),

      // ==================== 对话框主题 ====================
      dialogTheme: DialogTheme(
        elevation: 0,
        backgroundColor: ColdDiaryColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ColdDiarySpacing.cardRadius),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyDisplay,
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: ColdDiaryColors.textPrimary,
        ),
        contentTextStyle: const TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 14,
          color: ColdDiaryColors.textSecondary,
        ),
      ),

      // ==================== 底部Sheet主题 ====================
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ColdDiaryColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ColdDiarySpacing.cardRadius),
          ),
        ),
      ),

      // ==================== Scaffold主题 ====================
      scaffoldBackgroundColor: ColdDiaryColors.background,

      // ==================== 分隔线主题 ====================
      dividerTheme: const DividerThemeData(
        color: ColdDiaryColors.accentPale,
        thickness: 1,
        space: 1,
      ),

      // ==================== Icon主题 ====================
      iconTheme: const IconThemeData(
        color: ColdDiaryColors.textSecondary,
        size: ColdDiarySpacing.iconSize,
      ),

      // ==================== 列表瓦片主题 ====================
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.screenHorizontal,
          vertical: ColdDiarySpacing.sm,
        ),
        titleTextStyle: TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: ColdDiaryColors.textPrimary,
        ),
        subtitleTextStyle: TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 14,
          color: ColdDiaryColors.textSecondary,
        ),
      ),

      // ==================== Chip主题 ====================
      chipTheme: ChipThemeData(
        backgroundColor: ColdDiaryColors.accentPale,
        deleteIconColor: ColdDiaryColors.textSecondary,
        disabledColor: ColdDiaryColors.accentPale.withOpacity(0.5),
        selectedColor: ColdDiaryColors.accent,
        secondarySelectedColor: ColdDiaryColors.accentDim,
        padding: const EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.sm,
          vertical: ColdDiarySpacing.xs,
        ),
        labelStyle: const TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: ColdDiaryColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius),
        ),
      ),

      // ==================== SnackBar主题 ====================
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ColdDiaryColors.textPrimary,
        contentTextStyle: const TextStyle(
          fontFamily: ColdDiaryTypography.fontFamilyBody,
          fontSize: 14,
          color: ColdDiaryColors.surface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius),
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
      ),
    );
  }

  /// 暗色主题（可选，未来支持）
  static ThemeData get dark {
    return ThemeData(
      // TODO: 未来实现暗色主题
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColdDiaryLightTheme.lightColorScheme,
      typography: ColdDiaryTypography.lightTextTheme,
    );
  }
}
