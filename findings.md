# Findings & Decisions: 冷日记 Flutter App

<!--
  WHAT: 冷日记项目的知识库，记录所有发现和决策
  WHY: 上下文窗口有限，这是"外部记忆"——持久且无限
  WHEN: 任何发现后立即更新（特别是2-Action Rule）
-->

## Requirements

### 产品需求（来自brainstorming session）

**核心功能**：
- 语音/文字输入（3-5分钟随意表达）
- AI苏格拉底式对话（5层提问系统：澄清情绪→挑战假设→冰山深层→模式识别→未来推演）
- 生成结构化日记（8层冰山模型、核心洞察、模式识别、未来推演、小步骤）
- 历史日记搜索（关键词、情绪标签、日期）
- 基础数据统计（篇数、连续天数、情绪词云）

**技术需求**：
- 跨平台移动App（Flutter）
- 支持多AI模型（Claude/OpenAI/ChatGLM/MiniMax）
- 用户自配API key（加密存储）
- 本地+云端混合存储（最近30天本地，历史云端）
- 极简禅意风UI（白色主调）

**用户需求**：
- 目标用户：自我提升爱好者
- 使用场景：移动端为主，随时随地复盘
- 核心理念：
  1. 任何"模糊的念头"都值得被写下来
  2. 情绪是乱的，逻辑是碎的——在这里你第一次"看见"自己
  3. 未来不是未知，而是早就写在你性格里
  4. 冷日记，热情绪，冷逻辑——把"混沌的你"转译成"可理解的你"

**非需求**（明确不做）：
- 社交分享功能（MVP阶段）
- 多人协作
- Web端（MVP阶段只做移动端）
- 付费墙（完全免费，专注PMF）

---

## Research Findings

### Flutter生态研究

**状态管理方案**：
- Riverpod（推荐）：编译时安全，代码生成，性能优于Provider
- Provider：老牌方案，但不够现代
- Bloc：过于复杂，学习曲线陡峭
- **决策**: 使用Riverpod

**路由方案**：
- go_router：官方推荐，声明式，深度链接支持
- auto_route：功能强大但复杂
- Navigator 1.0：原生但过时
- **决策**: 使用go_router

**本地存储方案**：
- SQFlite：SQLite封装，成熟可靠
- Hive：轻量KV存储，速度快
- ObjectBox：性能好但包体积大
- **决策**: SQFlite（结构化数据）+ Hive（KV存储）

**音频处理方案**：
- record：录音功能，跨平台
- just_audio：音频播放，功能强大
- audioplayers：简单但功能有限
- **决策**: record（录音）+ just_audio（播放）

### AI API研究

**Claude Anthropic API**：
- 优点：对话能力最强，指令遵循最好，适合苏格拉底对话
- 缺点：国内访问需要代理，成本较高
- 适用场景：深度对话，默认首选

**OpenAI API**：
- 优点：生态成熟，文档完善，GPT-4o-mini便宜
- 缺点：国内访问不稳定
- 适用场景：快速记录、成本敏感场景

**ChatGLM（智谱AI）**：
- 优点：中文理解好，国内访问稳定，成本较低
- 缺点：指令遵循能力不如Claude
- 适用场景：中文对话、预算有限用户

**MiniMax API**：
- 优点：国内访问快，成本有竞争力
- 缺点：文档相对较少
- 适用场景：备选方案

**决策**: 支持多AI模型，智能路由，用户可配置默认模型

### STT（语音转文字）方案

**阿里云语音识别**：
- 优点：中文准确度高，价格合理
- 缺点：需要国内账号
- 适用：中文用户首选

**讯飞语音识别**：
- 优点：中文识别准确，方言支持好
- 缺点：文档较复杂
- 适用：备选方案

**OpenAI Whisper**：
- 优点：多语言支持，准确度高
- 缺点：国内访问不稳定
- 适用：国际化场景

**决策**: 优先阿里云/讯飞（国产），Whisper作为备选

### 后端服务方案

**Firebase**：
- 优点：快速开发，自动扩容，免费额度够（1GB Firestore，10GB存储）
- 缺点：Google服务，国内访问可能慢
- 适用：MVP快速开发

**Supabase**：
- 优点：开源，PostgreSQL，功能强大
- 缺点：学习曲线稍陡
- 适用：后期迁移

**自建后端**：
- 优点：完全控制，成本可控制
- 缺点：开发时间长，维护成本高
- 适用：后期优化

**决策**: Firebase先快速开发，后期可迁移

---

## Technical Decisions

| Decision | Rationale |
|----------|-----------|
| **Flutter跨平台** | 一套代码覆盖iOS+Android，开发效率高，性能接近原生，适合小团队 |
| **Dart 3.0+** | 现代特性（records, patterns, class modifiers），性能提升 |
| **Riverpod状态管理** | 编译时安全，代码生成，无需BuildContext，测试友好 |
| **go_router路由** | 官方推荐，声明式，深度链接支持，类型安全 |
| **SQFlite + Hive** | SQFlite存结构化数据（日记、对话），Hive存KV（配置、缓存） |
| **flutter_secure_storage** | API key加密存储，使用Keychain/Keystore，安全可靠 |
| **Dio网络库** | 拦截器、重试、取消、文件上传，功能全面，生态成熟 |
| **record + just_audio** | record录音跨平台，just_audio播放稳定，配合良好 |
| **Firebase后端** | Auth认证，Firestore数据库，Storage存储，集成度高，免费额度够MVP |
| **多AI适配器模式** | 避免单点依赖，容错性强，用户有选择权，备用切换 |
| **Claude Sonnet默认** | 对话能力最强，指令遵循最好，最适合苏格拉底式对话 |
| **本地+云端混合存储** | 近期本地快速访问（性能），历史云端节省空间（成本） |
| **WiFi下自动同步** | 节省用户流量，降低投诉，符合用户习惯 |
| **AES-256加密** | 标准加密算法，安全性和性能平衡，Flutter有现成库（encrypt） |
| **白色极简禅意风UI** | 符合"反思"气质，差异化明显，目标用户喜欢 |
| **Noto Serif + Inter** | 衬线+无衬线组合，正文清晰，标题有质感 |
| **Caveat手写字体** | 对话气泡有温度，不像聊天应用那么冷 |
| **新用户4屏引导** | 理念启蒙，不是功能介绍，降低流失率 |
| **8周MVP周期** | 合理范围，不过度承诺，分阶段交付 |
| **完全免费策略** | 先PMF，后变现，降低用户门槛，快速积累用户 |

---

## Issues Encountered

| Issue | Resolution |
|-------|------------|
| git clone超时失败 | 改为本地init + remote连接 |
| planning-with-files脚本路径错误 | 直接使用绝对路径读取模板 |
| (持续更新...) | |

---

## Resources

### 官方文档
- Flutter文档: https://flutter.dev/docs
- Riverpod文档: https://riverpod.dev
- go_router文档: https://gorouter.dev
- Firebase Flutter: https://firebase.google.com/docs/flutter/setup

### AI API文档
- Claude API: https://docs.anthropic.com
- OpenAI API: https://platform.openai.com/docs
- ChatGLM API: https://open.bigmodel.cn/dev/api
- MiniMax API: https://www.minimaxi.com/document

### 音频处理
- record包: https://pub.dev/packages/record
- just_audio包: https://pub.dev/packages/just_audio

### STT服务
- 阿里云语音识别: https://www.aliyun.com/product/nls
- 讯飞语音识别: https://www.xfyun.cn/services/voicedictation

### 设计参考
- 冷日记技能定义: `/Users/cdya/.agents/skills/冷日记/SKILL.md`
- 产品设计文档: `/Users/cdya/.agents/skills/docs/plans/2025-02-04-冷日记-产品设计.md`

### 项目结构参考
- Flutter项目结构最佳实践: https://docs.flutter.dev/ui/navigation
- Riverpod项目组织: https://riverpod.dev/docs/concepts/providers

---

## Visual/Browser Findings

（待更新 - 当查看设计稿、竞品App、技术文档时记录）

---

## Questions for Future Research

1. **Flutter性能优化**：如何优化列表滚动、动画帧率？
2. **数据同步策略**：如何处理离线修改后的冲突？
3. **AI token限制**：Claude/OpenAI的上下文窗口如何管理？
4. **隐私合规**：App Store审核时对日记类App的隐私要求？
5. **模式识别算法**：如何从历史日记中准确提取模式？
6. **用户反馈机制**：如何收集和处理用户反馈？
7. **国际化**：未来是否支持多语言？（中文优先）
8. **Apple Watch支持**：是否考虑手表端快速录音？

---

*此文件会持续更新，记录所有发现和决策*
