import 'package:flutter/material.dart';
import '../../core/design/theme.dart';
import '../../core/design/spacing.dart';
import '../../core/design/animations.dart';

/// AI对话页面 - 苏格拉底式5层提问系统
///
/// 设计理念：
/// - 对话气泡不像聊天应用那么"机械"
/// - AI用手写字体，传递温度
/// - 慢节奏，不催促用户
/// - 可以随时完成，不追求完美
class ConversationPage extends StatefulWidget {
  const ConversationPage({Key? key}) : super(key: key);

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // TODO: 加载对话历史
    _addAIMessage('你说的"很糟糕"，具体是什么感觉？');
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColdDiaryColors.background,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: ColdDiarySpacing.pagePadding,
                itemCount: _messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length) {
                    return _buildTypingIndicator();
                  }
                  return _buildMessageBubble(_messages[index]);
                },
              ),
            ),

            // ==================== 输入区域 ====================
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  /// 顶部AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: TextButton(
        onPressed: () => _showExitDialog(),
        child: const Text('退出'),
      ),
      actions: [
        TextButton(
          onPressed: _messages.length >= 3 ? _finishConversation : null,
          child: const Text('完成'),
        ),
      ],
      elevation: 0,
      backgroundColor: ColdDiaryColors.surface,
    ),
  }

  /// 消息气泡
  Widget _buildMessageBubble(ChatMessage message) {
    final isAI = message.role == ChatRole.ai;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: ColdDiarySpacing.md,
      ),
      child: Column(
        crossAxisAlignment: isAI ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          // 气泡
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            padding: isAI
                ? ColdDiarySpacing.aiBubblePadding
                : ColdDiarySpacing.userBubblePadding,
            decoration: BoxDecoration(
              color: isAI
                  ? ColdDiaryColors.accentPale.withOpacity(0.3)
                  : ColdDiaryColors.accent,
              borderRadius: BorderRadius.circular(ColdDiarySpacing.bubbleRadius),
            ),
            child: Text(
              message.content,
              style: isAI
                  ? ColdDiaryTypography.aiMessage
                  : ColdDiaryTypography.userMessage,
            ),
          ),

          // 时间戳（可选，极淡）
          Padding(
            padding: const EdgeInsets.only(
              top: ColdDiarySpacing.xs,
              left: ColdDiarySpacing.sm,
              right: ColdDiarySpacing.sm,
            ),
            child: Text(
              _formatTime(message.timestamp),
              style: const TextStyle(
                fontFamily: ColdDiaryTypography.fontFamilyBody,
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: ColdDiaryColors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 输入AI正在输入的指示器
  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: ColdDiarySpacing.md,
        left: ColdDiarySpacing.sm,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 8,
            height: 8,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ColdDiaryColors.textSecondary,
              ),
            ),
          ),
          ColdDiarySpacing.gapXs,
          const Text(
            'AI正在思考...',
            style: TextStyle(
              fontFamily: ColdDiaryTypography.fontFamilyBody,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: ColdDiaryColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  /// 输入区域
  Widget _buildInputArea() {
    return Container(
      padding: ColdDiarySpacing.pagePadding,
      decoration: BoxDecoration(
        color: ColdDiaryColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // ==================== 麦克风按钮 ====================
            IconButton(
              icon: const Icon(Icons.mic),
              onPressed: () {
                // TODO: 切换到语音输入
              },
              color: ColdDiaryColors.textSecondary,
            ),

            ColdDiarySpacing.gapSm,

            // ==================== 文字输入 ====================
            Expanded(
              child: TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  hintText: '写下你的想法...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    fontFamily: ColdDiaryTypography.fontFamilyBody,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColdDiaryColors.textTertiary,
                  ),
                ),
                style: const TextStyle(
                  fontFamily: ColdDiaryTypography.fontFamilyBody,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: ColdDiaryColors.textPrimary,
                ),
                maxLines: null,
                textInputAction: TextInputAction.newline,
                onSubmitted: _sendMessage,
              ),
            ),

            ColdDiarySpacing.gapSm,

            // ==================== 发送按钮 ====================
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: _textController.text.trim().isNotEmpty
                  ? () => _sendMessage(_textController.text)
                  : null,
              color: _textController.text.trim().isNotEmpty
                  ? ColdDiaryColors.accent
                  : ColdDiaryColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  /// 发送消息
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      // 添加用户消息
      _messages.add(ChatMessage(
        role: ChatRole.user,
        content: text,
        timestamp: DateTime.now(),
      ));

      // 清空输入框
      _textController.clear();

      // AI开始思考
      _isTyping = true;

      // 滚动到底部
      _scrollToBottom();
    });

    // TODO: 调用AI API获取回复
    // 模拟AI回复
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isTyping = false;
          _messages.add(ChatMessage(
            role: ChatRole.ai,
            content: _getNextAIQuestion(),
            timestamp: DateTime.now(),
          ));
          _scrollToBottom();
        });
      }
    });
  }

  /// 获取下一个AI问题（模拟）
  String _getNextAIQuestion() {
    // TODO: 实际应该调用AI API
    final questions = [
      '这个情绪在你的身体哪个部位？',
      '当你这样想时，有什么证据支持？',
      '这个想法是事实，还是你的 interpretations？',
    ];
    return questions[(_messages.length - 1) % questions.length];
  }

  /// 完成对话
  void _finishConversation() {
    // TODO: 生成结构化日记并保存
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('生成日记'),
        content: const Text('要生成今天的日记吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/journal-result');
            },
            child: const Text('生成'),
          ),
        ],
      ),
    );
  }

  /// 显示退出确认对话框
  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('退出对话？'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '对话已保存，可以稍后继续。',
              style: ColdDiaryTypography.bodySmall,
            ),
            ColdDiarySpacing.gapVerticalSm,
            if (_messages.length < 3)
              Text(
                '建议至少对话3轮，以获得更深度的觉察。',
                style: ColdDiaryTypography.bodySmall.copyWith(
                  color: ColdDiaryColors.accent,
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('继续对话'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // 关闭对话框
              Navigator.pop(context); // 退出对话页面
            },
            child: const Text('退出'),
          ),
        ],
      ),
    );
  }

  /// 滚动到底部
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: ColdDiaryAnimations.normal,
          curve: ColdDiaryAnimations.easeOutQuart,
        );
      }
    });
  }

  /// 格式化时间
  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return '刚刚';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}分钟前';
    } else {
      return '${difference.inHours}:${difference.inMinutes % 60}';
    }
  }

  /// 添加AI消息
  void _addAIMessage(String content) {
    setState(() {
      _messages.add(ChatMessage(
        role: ChatRole.ai,
        content: content,
        timestamp: DateTime.now(),
      ));
    });
  }
}

/// 消息角色
enum ChatRole { ai, user }

/// 聊天消息数据模型
class ChatMessage {
  final ChatRole role;
  final String content;
  final DateTime timestamp;

  ChatMessage({
    required this.role,
    required this.content,
    required this.timestamp,
  });
}
