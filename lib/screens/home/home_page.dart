import 'package:flutter/material.dart';
import '../../core/design/theme.dart';
import '../../core/design/spacing.dart';
import '../../widgets/recording_ripple.dart';

/// 冷日记主页 - 白色极简禅意风
///
/// 设计理念：
/// - 只有一个大按钮："开始新日记"
/// - 统计信息低调展示，不制造焦虑
/// - 大量留白，让用户聚焦在"反思"而非"打卡"
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColdDiaryColors.background,
      body: SafeArea(
        child: Padding(
          padding: ColdDiarySpacing.pagePadding,
          child: Column(
            children: [
              ColdDiarySpacing.xl,

              // ==================== 标题 ====================
              _buildHeader(),

              ColdDiarySpacing.xxl,

              // ==================== 主按钮 ====================
              Expanded(
                child: Center(
                  child: _buildStartButton(context),
                ),
              ),

              ColdDiarySpacing.xl,

              // ==================== 统计信息 ====================
              _buildStatistics(),

              ColdDiarySpacing.lg,

              // ==================== 底部导航 ====================
              _buildBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }

  /// 顶部标题区域
  Widget _buildHeader() {
    return Column(
      children: [
        // 标题：极简，无logo
        const Text(
          '冷日记',
          style: TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyDisplay,
            fontSize: 32,
            fontWeight: FontWeight.w400,
            color: ColdDiaryColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),

        ColdDiarySpacing.gapVerticalSm,

        // 副标题：理念金句（每次刷新可随机）
        const Text(
          '热的情绪，冷的逻辑',
          style: TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyBody,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: ColdDiaryColors.textSecondary,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  /// 开始新日记按钮（核心交互）
  Widget _buildStartButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // TODO: 导航到录音页面
        Navigator.pushNamed(context, '/recording');
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        height: 160,
        decoration: BoxDecoration(
          color: ColdDiaryColors.surface,
          borderRadius: BorderRadius.circular(ColdDiarySpacing.cardRadius),
          boxShadow: ColdDiaryColors.cardShadow,
          border: Border.all(
            color: ColdDiaryColors.accentPale,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        const Icon(
          Icons.edit_note,
          size: 48,
          color: ColdDiaryColors.accent,
        ),

        ColdDiarySpacing.gapVerticalMd,

        const Text(
          '开始新日记',
          style: TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyBody,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ColdDiaryColors.textPrimary,
            letterSpacing: 0.1,
          ),
        ),

        ColdDiarySpacing.gapVerticalXs,

        const Text(
          '3-5分钟随意表达',
          style: TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyBody,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: ColdDiaryColors.textTertiary,
            letterSpacing: 0.3,
          ),
        ),
          ],
        ),
      ),
    );
  }

  /// 统计信息（低调展示）
  Widget _buildStatistics() {
    return Container(
      padding: const EdgeInsets.all(ColdDiarySpacing.md),
      decoration: BoxDecoration(
        color: ColdDiaryColors.surface,
        borderRadius: BorderRadius.circular(ColdDiarySpacing.cardRadius),
        boxShadow: ColdDiaryColors.cardShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatisticItem(
            number: '15',
            label: '篇日记',
          ),
          Container(
            width: 1,
            height: 40,
            color: ColdDiaryColors.accentPale,
          ),
          _buildStatisticItem(
            number: '5',
            label: '连续天数',
          ),
        ],
      ),
    );
  }

  /// 单个统计项
  Widget _buildStatisticItem({required String number, required String label}) {
    return Column(
      children: [
        Text(
          number,
          style: ColdDiaryTypography.statisticNumber,
        ),
        ColdDiarySpacing.gapVerticalXs,
        Text(
          label,
          style: ColdDiaryTypography.statisticLabel,
        ),
      ],
    );
  }

  /// 底部导航
  Widget _buildBottomNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildNavItem(
          icon: Icons.history,
          label: '历史日记',
          onTap: () {
            // TODO: 导航到历史列表
          },
        ),
        ColdDiarySpacing.gapXl,
        _buildNavItem(
          icon: Icons.settings_outlined,
          label: '设置',
          onTap: () {
            // TODO: 导航到设置页
          },
        ),
      ],
    );
  }

  /// 底部导航项
  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.lg,
          vertical: ColdDiarySpacing.sm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: ColdDiaryColors.textSecondary,
            ),
            ColdDiarySpacing.gapVerticalXs,
            Text(
              label,
              style: const TextStyle(
                fontFamily: ColdDiaryTypography.fontFamilyBody,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: ColdDiaryColors.textSecondary,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
