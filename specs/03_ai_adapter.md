# Spec: AI适配器接口

## Requirements
创建AI适配器架构，支持多AI模型（Claude/OpenAI/ChatGLM/MiniMax），实现统一的对话接口。

## Context
- 需要支持多个AI服务提供商
- 用户可以配置多个API key
- 需要智能路由和容错机制
- 需要实现苏格拉底式5层提问系统

## Acceptance Criteria
- [ ] 创建 `lib/core/ai/ai_adapter.dart` 抽象接口
  - chat(messages, systemPrompt): 发送对话
  - streamChat(messages, systemPrompt): 流式对话（可选）
  - 返回类型: Future<String>
- [ ] 创建 `lib/core/ai/claude_adapter.dart` Claude适配器
  - 使用Anthropic API
  - 模型: claude-3.5-sonnet
  - API端点: https://api.anthropic.com/v1/messages
  - 请求头: x-api-key, anthropic-version, content-type
  - 请求体: model, max_tokens, system, messages
- [ ] 创建 `lib/core/ai/openai_adapter.dart` OpenAI适配器
  - 使用OpenAI API
  - 模型: gpt-4o
  - API端点: https://api.openai.com/v1/chat/completions
  - 请求头: Authorization, Content-Type
  - 请求体: model, messages, max_tokens
- [ ] 创建 `lib/core/ai/chatglm_adapter.dart` ChatGLM适配器
  - 使用智谱AI API
  - 模型: chatglm-turbo
  - API端点: https://open.bigmodel.cn/api/paas/v4/chat/completions
  - 请求头: Authorization, Content-Type
  - 请求体: model, messages
- [ ] 创建 `lib/core/ai/minimax_adapter.dart` MiniMax适配器
  - 使用MiniMax API
  - API端点: 根据MiniMax文档配置
- [ ] 创建 `lib/core/ai/ai_manager.dart` AI管理器
  - getAdapter(provider): 根据提供商返回对应适配器
  - chat(messages, provider): 统一的对话接口
  - retryWithBackup(messages, providers): 容错切换
- [ ] 创建 `lib/models/ai_message.dart` AI消息模型
  - role: user/assistant/system
  - content: String
- [ ] 创建 `lib/models/ai_provider.dart` AI提供商枚举
  - claude, openai, chatglm, minimax
- [ ] 所有适配器使用dio包发送HTTP请求
- [ ] 错误处理：捕获异常，返回友好错误信息

## Technical Decisions
- 使用dio包的post方法
- API key从Hive加密存储读取
- 默认使用Claude（对话能力最强）
- 超时时间: 60秒
- max_tokens: 1000 (AI回复长度限制)

## Notes
- 预留stream接口（未来实现流式对话）
- 考虑请求速率限制
- 考虑token使用统计
- 苏格拉底式提示词系统后续实现

## Output when complete
<promise>DONE</promise>
