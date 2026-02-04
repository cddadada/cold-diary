# Task Plan: 冷日记 Flutter App 开发

<!--
  WHAT: 冷日记MVP 8周开发计划
  WHY: AI驱动的自我建模系统，通过苏格拉底式对话帮助自我提升爱好者深度觉察
  WHEN: 2025-02-04 开始
-->

## Goal
开发一个跨平台移动App（Flutter），实现AI驱动的日记系统，用户通过语音/文字输入，AI进行苏格拉底式对话引导深度觉察，生成结构化日记并识别行为模式。

## Current Phase
Phase 1: 项目初始化 & 基础框架搭建

## Phases

### Phase 1: 项目初始化 & 基础框架（Week 1）
**目标**: 搭建Flutter项目基础架构，建立设计系统

- [ ] Flutter项目初始化
  - [ ] 创建Flutter项目（flutter create）
  - [ ] 配置项目结构（lib/分模块组织）
  - [ ] 配置依赖包（pubspec.yaml）
- [ ] UI设计系统建立
  - [ ] 定义色彩系统（白色极简风）
  - [ ] 定义字体（Noto Serif, Inter, Caveat）
  - [ ] 创建通用UI组件（按钮、卡片、对话框）
- [ ] 底层导航和路由
  - [ ] 配置路由管理（go_router）
  - [ ] 创建主界面框架
  - [ ] 实现页面切换动画
- [ ] 本地存储架构
  - [ ] 配置SQFlite（SQLite）
  - [ ] 配置Hive（KV存储）
  - [ ] 创建数据库Schema
- [ ] 用户配置模块
  - [ ] API key管理界面
  - [ ] 加密存储（flutter_secure_storage）
  - [ ] 配置多AI提供商
- [ ] **Status**: pending

### Phase 2: 核心功能开发（Week 2-3）
**目标**: 实现录音、AI对话、日记生成核心功能

- [ ] 录音模块开发
  - [ ] 集成record包
  - [ ] 实现录音UI（波纹动画）
  - [ ] 录音文件管理（临时存储、清理）
  - [ ] 权限处理（麦克风）
- [ ] 语音转文字（STT）
  - [ ] 集成STT API（阿里云/讯飞/OpenAI Whisper）
  - [ ] 实现上传和转写逻辑
  - [ ] 错误处理和重试机制
- [ ] AI对话引擎
  - [ ] 创建AI适配器接口
  - [ ] 实现Claude适配器
  - [ ] 实现ChatGLM适配器
  - [ ] 实现OpenAI适配器
  - [ ] 实现智能路由和容错
- [ ] 对话UI和交互
  - [ ] 对话界面设计（气泡、动画）
  - [ ] 语音/文字无缝切换
  - [ ] 对话历史管理
  - [ ] 中断恢复（草稿保存）
- [ ] 结构化日记生成
  - [ ] 实现冷日记提示词系统
  - [ ] AI响应解析和格式化
  - [ ] 日记预览和编辑
- [ ] **Status**: pending

### Phase 3: 数据管理和同步（Week 4-5）
**目标**: 实现日记CRUD、本地+云端数据同步

- [ ] 日记CRUD操作
  - [ ] 创建日记（save）
  - [ ] 读取日记（read）
  - [ ] 更新日记（update）
  - [ ] 删除日记（delete）
  - [ ] 搜索功能
- [ ] 本地+云端数据同步
  - [ ] Firebase配置
  - [ ] Firestore数据模型
  - [ ] 自动同步逻辑
  - [ ] 冲突检测和解决
  - [ ] WiFi下自动同步
- [ ] 历史日记列表
  - [ ] 时间线UI
  - [ ] 分页加载
  - [ ] 下拉刷新
  - [ ] 情绪标签显示
- [ ] 基础统计
  - [ ] 日记篇数统计
  - [ ] 连续天数计算
  - [ ] 情绪词云可视化
- [ ] **Status**: pending

### Phase 4: UI完善和用户体验（Week 6）
**目标**: 完成新用户引导、错误处理、性能优化

- [ ] 新用户引导流程
  - [ ] 4屏理念启蒙UI
  - [ ] 极简线条插图
  - [ ] 滑动切换动画
  - [ ] 跳过逻辑
- [ ] 错误处理和边界情况
  - [ ] AI API调用失败处理
  - [ ] 录音失败处理
  - [ ] 网络错误处理
  - [ ] 同步冲突处理
  - [ ] 敏感内容识别和转介
- [ ] 性能优化
  - [ ] 启动速度优化
  - [ ] 内存优化
  - [ ] 数据库查询优化
  - [ ] 图片/音频压缩
- [ ] 隐私和安全
  - [ ] API key加密存储
  - [ ] 日记内容加密
  - [ ] 生物识别锁定
  - [ ] 自毁定时器
- [ ] **Status**: pending

### Phase 5: 测试和发布（Week 7-8）
**目标**: 内部测试、Bug修复、App Store/Google Play提交

- [ ] 内部测试
  - [ ] 招募10-20个测试用户
  - [ ] 分发TestFlight/测试版APK
  - [ ] 收集反馈和Bug
- [ ] Bug修复和体验优化
  - [ ] 优先级排序（P0/P1/P2）
  - [ ] 逐个修复和验证
  - [ ] 回归测试
- [ ] 应用商店提交准备
  - [ ] App Store资料（截图、描述、隐私政策）
  - [ ] Google Play资料
  - [ ] 应用图标设计
  - [ ] 启动屏幕设计
- [ ] 提交和审核
  - [ ] 提交到App Store
  - [ ] 提交到Google Play
  - [ ] 应对审核反馈
- [ ] 文档和帮助中心
  - [ ] 用户使用指南
  - [ ] FAQ
  - [ ] API配置教程
- [ ] **Status**: pending

## Key Questions

1. **Flutter版本选择**: 用stable还是beta？(Answer: stable 3.19+，稳定性优先)
2. **状态管理**: Riverpod还是Provider？(Answer: Riverpod，更现代、编译时安全)
3. **后端方案**: Firebase还是自建？(Answer: Firebase先快速开发，后期可迁移)
4. **STT方案**: 用哪个供应商？(Answer: 优先国产，阿里云/讯飞，准确度高)
5. **AI模型选择**: 默认用哪个？(Answer: Claude Sonnet，对话能力最强)
6. **数据同步频率**: 实时还是WiFi下？(Answer: WiFi下自动，节省流量)
7. **加密方案**: 哪种加密算法？(Answer: AES-256，平衡安全性和性能)
8. **模式识别**: MVP做不做？(Answer: 弱化，30天后的功能)

## Decisions Made

| Decision | Rationale |
|----------|-----------|
| 使用Flutter跨平台 | 一套代码覆盖iOS+Android，开发效率高，性能接近原生 |
| 用户自配API key | 零AI成本，法律风险低，用户有控制权 |
| 支持多AI模型 | 避免单点依赖，容错性强，满足不同用户需求 |
| 本地+云端混合存储 | 近期日记本地快速访问，历史云端节省空间 |
| 白色极简禅意风UI | 符合"反思"气质，差异化明显，目标用户喜欢 |
| SQLite本地数据库 | 轻量、可靠、Flutter生态成熟 |
| Firebase后端 | 快速开发，自动扩容，免费额度够用 |
| Riverpod状态管理 | 编译时安全，代码生成，性能优于Provider |
| go_router路由 | 声明式路由，深度链接支持，Flutter推荐 |
| AES-256加密 | 标准加密算法，安全性和性能平衡 |
| WiFi下自动同步 | 节省用户流量，降低投诉 |

## Errors Encountered

| Error | Attempt | Resolution |
|-------|---------|------------|
| git clone失败（网络超时） | 1 | 改为本地初始化+远程连接 |
| planning-with-files脚本路径错误 | 1 | 直接使用绝对路径读取模板 |
| (持续更新...) | | |

## Notes

### 重要原则
- **YAGNI**: MVP只做核心功能，不过度设计
- **用户体验优先**: 技术服务于体验，不炫技
- **隐私和安全**: 日记极度私密，加密存储，透明政策
- **迭代开发**: 每个Phase可独立交付，渐进增强

### 技术栈确认
```
前端：Flutter 3.19+ (Dart 3.0+)
状态管理：Riverpod
路由：go_router
本地存储：SQFlite + Hive + flutter_secure_storage
网络：Dio
音频：record + just_audio
后端：Firebase (Auth + Firestore + Storage)
AI：Claude/OpenAI/ChatGLM/MiniMax (多适配器)
STT：阿里云/讯飞/OpenAI Whisper
```

### 项目结构（规划）
```
lib/
├── main.dart                 # 入口
├── app.dart                  # App根组件
├── config/                   # 配置
│   ├── routes.dart          # 路由配置
│   ├── theme.dart           # 主题
│   └── constants.dart       # 常量
├── core/                     # 核心功能
│   ├── ai/                  # AI适配器
│   │   ├── ai_adapter.dart
│   │   ├── claude_adapter.dart
│   │   ├── chatglm_adapter.dart
│   │   └── openai_adapter.dart
│   ├── storage/             # 存储
│   │   ├── local_storage.dart
│   │   ├── cloud_storage.dart
│   │   └── sync_service.dart
│   └── audio/               # 音频
│       ├── recorder.dart
│       └── transcriber.dart
├── models/                   # 数据模型
│   ├── journal.dart
│   ├── conversation.dart
│   └── user_config.dart
├── screens/                  # 页面
│   ├── home/
│   ├── journal/
│   ├── settings/
│   └── onboarding/
├── widgets/                  # 通用组件
├── services/                 # 业务逻辑
└── utils/                    # 工具类
```

### 更新提醒
- ✅ Phase开始前：Read task_plan.md
- ✅ Phase完成后：更新status为complete
- ✅ 遇到Error：立即记录到Errors Encountered
- ✅ 做Decision：记录到Decisions Made
- ✅ 发现Findings：记录到findings.md
- ✅ 每天结束：更新progress.md
