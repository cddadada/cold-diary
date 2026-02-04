import 'package:flutter/material.dart';
import '../core/design/colors.dart';
import '../core/design/animations.dart';

/// 录音波纹组件 - 冷日记的标志性视觉元素
///
/// 设计理念：
/// - 不是技术指示器，而是"你的声音正在扩散"的视觉隐喻
/// - 波纹颜色随录音时长微妙变化（从浅灰到深灰蓝）
/// - 缓慢的呼吸节奏，匹配人类呼吸（2秒周期）
/// - 传达"情绪涟漪"的意象
class RecordingRipple extends StatefulWidget {
  /// 是否正在录音
  final bool isRecording;

  /// 录音时长（秒）- 用于颜色渐变
  final int durationSeconds;

  /// 最大时长（秒）- 默认300秒（5分钟）
  final int maxDurationSeconds;

  const RecordingRipple({
    Key? key,
    required this.isRecording,
    this.durationSeconds = 0,
    this.maxDurationSeconds = 300,
  }) : super(key: key);

  @override
  State<RecordingRipple> createState() => _RecordingRippleState();
}

class _RecordingRippleState extends State<RecordingRipple>
    with TickerProviderStateMixin {
  late AnimationController _breathingController;
  late AnimationController _rippleController;

  @override
  void initState() {
    super.initState();

    // 呼吸动画控制器（2秒周期，无限循环）
    _breathingController = AnimationController(
      vsync: this,
      duration: ColdDiaryAnimations.breathing,
    )..repeat(reverse: true);

    // 波纹扩散控制器
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // 如果正在录音，开始波纹动画
    if (widget.isRecording) {
      _rippleController.repeat();
    }
  }

  @override
  void didUpdateWidget(RecordingRipple oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 根据录音状态控制动画
    if (widget.isRecording != oldWidget.isRecording) {
      if (widget.isRecording) {
        _rippleController.repeat();
      } else {
        _rippleController.stop();
        _rippleController.reset();
      }
    }
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  /// 根据录音时长计算当前颜色
  Color _currentColor() {
    if (!widget.isRecording) {
      return ColdDiaryColors.rippleStart;
    }

    // 计算进度（0.0 - 1.0）
    final progress = widget.durationSeconds / widget.maxDurationSeconds;

    // 颜色插值：浅灰 → 中灰蓝 → 深蓝
    if (progress < 0.5) {
      // 前50%：浅灰 → 中灰蓝
      return Color.lerp(
        ColdDiaryColors.rippleStart,
        ColdDiaryColors.rippleMiddle,
        progress * 2,
      )!;
    } else {
      // 后50%：中灰蓝 → 深蓝
      return Color.lerp(
        ColdDiaryColors.rippleMiddle,
        ColdDiaryColors.rippleEnd,
        (progress - 0.5) * 2,
      )!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 外圈波纹（最淡）
          _buildRipple(
            controller: _rippleController,
            delay: 0.0,
            scale: 0.6,
            opacity: 0.1,
          ),

          // 中圈波纹（中等）
          _buildRipple(
            controller: _rippleController,
            delay: 0.5,
            scale: 0.8,
            opacity: 0.2,
          ),

          // 内圈波纹（最明显）
          _buildRipple(
            controller: _rippleController,
            delay: 1.0,
            scale: 1.0,
            opacity: 0.3,
          ),

          // 中心圆（呼吸效果）
          AnimatedBuilder(
            animation: _breathingController,
            builder: (context, child) {
              final scale = ColdDiaryAnimations.breathing(_breathingController).value;
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentColor(),
                    boxShadow: [
                      BoxShadow(
                        color: _currentColor().withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: widget.isRecording
                      ? Icon(
                          Icons.mic,
                          size: 32,
                          color: Colors.white,
                        )
                      : Icon(
                          Icons.mic_none,
                          size: 32,
                          color: ColdDiaryColors.textSecondary,
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// 构建单个波纹
  Widget _buildRipple({
    required AnimationController controller,
    required double delay,
    required double scale,
    required double opacity,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // 应用延迟
        final delayedValue = (controller.value - delay).clamp(0.0, 1.0);

        // 波纹扩散动画
        final rippleScale = scale + (delayedValue * 0.5);

        // 透明度渐变（逐渐消失）
        final rippleOpacity = opacity * (1 - delayedValue);

        return Transform.scale(
          scale: rippleScale,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _currentColor().withOpacity(rippleOpacity),
            ),
          ),
        );
      },
    );
  }
}

/// 简化版波纹（用于小尺寸显示，如列表项）
class RecordingRippleMini extends StatelessWidget {
  final bool isRecording;
  final double size;

  const RecordingRippleMini({
    Key? key,
    required this.isRecording,
    this.size = 40,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isRecording
            ? ColdDiaryColors.accent.withOpacity(0.2)
            : ColdDiaryColors.rippleStart,
        boxShadow: isRecording
            ? [
                BoxShadow(
                  color: ColdDiaryColors.accent.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: Icon(
        isRecording ? Icons.mic : Icons.mic_none,
        size: size * 0.5,
        color: isRecording ? ColdDiaryColors.accent : ColdDiaryColors.textSecondary,
      ),
    );
  }
}
