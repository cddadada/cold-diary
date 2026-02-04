import 'package:flutter/material.dart';
import '../../core/design/theme.dart';
import '../../core/design/spacing.dart';
import '../../widgets/recording_ripple.dart';

/// 录音页面 - 3-5分钟随意表达
///
/// 设计理念：
/// - 温柔的提示，不设压力
/// - 波纹动画让用户"看见"自己的声音
/// - 可以随时停止，鼓励短时也接受
class RecordingPage extends StatefulWidget {
  const RecordingPage({Key? key}) : super(key: key);

  @override
  State<RecordingPage> createState() -> _RecordingPageState();
}

class _RecordingPageState extends State<RecordingPage> {
  bool _isRecording = false;
  int _durationSeconds = 0;
  bool _isTextMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColdDiaryColors.background,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: ColdDiarySpacing.pagePadding,
          child: Column(
            children: [
              ColdDiarySpacing.xl,

              // ==================== 提示文字 ====================
              _buildPrompt(),

              ColdDiarySpacing.xl,

              // ==================== 波纹动画 ====================
              Expanded(
                child: Center(
                  child: RecordingRipple(
                    isRecording: _isRecording,
                    durationSeconds: _durationSeconds,
                  ),
                ),
              ),

              ColdDiarySpacing.xl,

              // ==================== 模式切换 ====================
              if (!_isRecording) _buildModeToggle(),

              ColdDiarySpacing.lg,

              // ==================== 底部操作 ====================
              _buildBottomActions(),
            ],
          ),
        ),
      ),
    );
  }

  /// 顶部AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('取消'),
      ),
      actions: [
        TextButton(
          onPressed: _isRecording || _durationSeconds > 0
              ? _finishRecording
              : null,
          child: const Text('完成'),
        ),
      ],
      elevation: 0,
      backgroundColor: ColdDiaryColors.surface,
    );
  }

  /// 提示文字（温柔，不设限）
  Widget _buildPrompt() {
    return Column(
      children: [
        Text(
          _isRecording ? '正在录音...' : '跟我说说今天',
          style: const TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyDisplay,
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: ColdDiaryColors.textPrimary,
            letterSpacing: -0.25,
          ),
        ),
        ColdDiarySpacing.gapVerticalSm,
        Text(
          _isRecording ? '想到什么说什么' : '任何模糊的念头都值得被写下来',
          style: const TextStyle(
            fontFamily: ColdDiaryTypography.fontFamilyBody,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: ColdDiaryColors.textSecondary,
            letterSpacing: 0.2,
          ),
        ),
        if (_isRecording && _durationSeconds > 0)
          Text(
            _formatDuration(_durationSeconds),
            style: const TextStyle(
              fontFamily: ColdDiaryTypography.fontFamilyMono,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: ColdDiaryColors.accent,
              letterSpacing: -0.5,
            ),
          ),
      ],
    );
  }

  /// 模式切换（语音/文字）
  Widget _buildModeToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ColdDiaryColors.accentPale,
        borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildModeButton(
            icon: Icons.mic,
            label: '语音',
            isSelected: !_isTextMode,
            onTap: () {
              setState(() {
                _isTextMode = false;
              });
            },
          ),
          ColdDiarySpacing.gapSm,
          _buildModeButton(
            icon: Icons.keyboard,
            label: '文字',
            isSelected: _isTextMode,
            onTap: () {
              setState(() {
                _isTextMode = true;
              });
            },
          ),
        ],
      ),
    );
  }

  /// 模式按钮
  Widget _buildModeButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: ColdDiaryAnimations.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: ColdDiarySpacing.md,
          vertical: ColdDiarySpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? ColdDiaryColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(ColdDiarySpacing.buttonRadius - 2),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected
                  ? ColdDiaryColors.accent
                  : ColdDiaryColors.textSecondary,
            ),
            ColdDiarySpacing.gapXs,
            Text(
              label,
              style: TextStyle(
                fontFamily: ColdDiaryTypography.fontFamilyBody,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? ColdDiaryColors.accent
                    : ColdDiaryColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 底部操作区
  Widget _buildBottomActions() {
    return Column(
      children: [
        // 录音按钮（大，主要操作）
        GestureDetector(
          onTap: _toggleRecording,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isRecording
                  ? ColdDiaryColors.accent
                  : ColdDiaryColors.surface,
              boxShadow: _isRecording
                  ? [
                      BoxShadow(
                        color: ColdDiaryColors.accent.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ]
                  : ColdDiaryColors.cardShadow,
            ),
            child: Icon(
              _isRecording ? Icons.pause : Icons.mic,
              size: 32,
              color: _isRecording ? Colors.white : ColdDiaryColors.accent,
            ),
          ),
        ),

        if (!_isRecording && _durationSeconds == 0)
          Column(
            children: [
              ColdDiarySpacing.gapVerticalMd,
              Text(
                '按住说话，或切换到文字模式',
                style: const TextStyle(
                  fontFamily: ColdDiaryTypography.fontFamilyBody,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: ColdDiaryColors.textTertiary,
                ),
              ),
              ColdDiarySpacing.gapVerticalXs,
              Text(
                '3-5分钟，但随意也接受',
                style: const TextStyle(
                  fontFamily: ColdDiaryTypography.fontFamilyBody,
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: ColdDiaryColors.textTertiary,
                ),
              ),
            ],
          ),
      ],
    );
  }

  /// 切换录音状态
  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
      if (_isRecording) {
        // TODO: 开始录音
        _startRecording();
      } else {
        // TODO: 暂停录音
        _pauseRecording();
      }
    });
  }

  /// 完成录音
  void _finishRecording() {
    // TODO: 保存录音并导航到AI对话页面
    Navigator.pushReplacementNamed(context, '/conversation');
  }

  /// 开始录音
  void _startRecording() {
    // TODO: 实现录音逻辑
    // 这里应该调用实际的录音API
    print('开始录音');
  }

  /// 暂停录音
  void _pauseRecording() {
    // TODO: 实现暂停逻辑
    print('暂停录音');
  }

  /// 格式化时长
  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}
