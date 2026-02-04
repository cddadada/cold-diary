import 'package:flutter/material.dart';

/// 应用常量配置
class AppConstants {
  AppConstants._();

  // ==================== 应用信息 ====================
  static const String appName = '冷日记';
  static const String appVersion = '0.1.0';

  // ==================== 存储相关 ====================
  static const String databaseName = 'cold_diary.db';
  static const int databaseVersion = 1;

  static const String hiveBoxName = 'cold_diary_hive';
  static const String hiveSecureBoxName = 'cold_diary_secure';

  // ==================== 录音相关 ====================
  static const int maxRecordingDuration = 300; // 5分钟（秒）
  static const int minRecordingDuration = 10;   // 最小10秒

  // ==================== AI相关 ====================
  static const int maxTokens = 1000;              // AI回复最大token数
  static const int aiTimeout = 60;               // AI请求超时（秒）
  static const int maxConversationRounds = 15;   // 最大对话轮数

  // ==================== 同步相关 ====================
  static const int localRetentionDays = 30;      // 本地保留天数
  static const bool syncOnlyOnWifi = true;       // 仅WiFi下同步
  static const int syncRetryAttempts = 3;         // 同步重试次数

  // ==================== 隐私相关 ====================
  static const bool autoDeleteEnabled = false;    // 是否启用自动删除
  static const int? autoDeleteDays = null;        // 自动删除天数（null=不删除）
  static const bool biometricLockEnabled = true;  // 生物识别锁

  // ==================== 动画时长（毫秒）====================
  static const int pageTransitionDuration = 400;  // 页面切换
  static const int rippleAnimationDuration = 2000; // 波纹动画
  static const int breathingCycleDuration = 2000;  // 呼吸周期

  // ==================== 字体配置 ====================
  static const String fontFamilyDisplay = 'Noto Serif SC';
  static const String fontFamilyBody = 'IBM Plex Sans';
  static const String fontFamilyHandwriting = 'Caveat';
  static const String fontFamilyMono = 'Space Mono';

  // ==================== API端点 ====================
  static const String claudeApiUrl = 'https://api.anthropic.com/v1/messages';
  static const String openaiApiUrl = 'https://api.openai.com/v1/chat/completions';
  static const String chatglmApiUrl = 'https://open.bigmodel.cn/api/paas/v4/chat/completions';
  // MiniMax API端点待确认

  // ==================== 用户默认配置 ====================
  static const String defaultAIProvider = 'claude'; // 默认使用Claude
  static const String defaultModel = 'claude-3.5-sonnet';

  // ==================== 文件大小限制 ====================
  static const int maxRecordingFileSize = 10 * 1024 * 1024; // 10MB
  static const int maxDatabaseSize = 50 * 1024 * 1024;       // 50MB
}

/// AI提供商枚举
enum AIProvider {
  claude,
  openai,
  chatglm,
  minimax,
}

/// 扩展方法
extension AIProviderExtension on AIProvider {
  String get value {
    switch (this) {
      case AIProvider.claude:
        return 'claude';
      case AIProvider.openai:
        return 'openai';
      case AIProvider.chatglm:
        return 'chatglm';
      case AIProvider.minimax:
        return 'minimax';
    }
  }

  String get displayName {
    switch (this) {
      case AIProvider.claude:
        return 'Claude';
      case AIProvider.openai:
        return 'ChatGPT';
      case AIProvider.chatglm:
        return 'ChatGLM';
      case AIProvider.minimax:
        return 'MiniMax';
    }
  }

  String get modelName {
    switch (this) {
      case AIProvider.claude:
        return 'claude-3.5-sonnet';
      case AIProvider.openai:
        return 'gpt-4o';
      case AIProvider.chatglm:
        return 'chatglm-turbo';
      case AIProvider.minimax:
        return 'abab5.5s-chat'; // 待确认
    }
  }
}
