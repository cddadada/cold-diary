# Spec: 本地存储架构

## Requirements
配置SQLite和Hive本地存储，创建数据库Schema，实现数据持久化基础架构。

## Context
- 需要存储3种类型数据：
  1. 日记会话数据（结构化，用SQLite）
  2. 用户配置数据（KV，用Hive）
  3. 临时缓存（KV，用Hive）

## Acceptance Criteria
- [ ] 创建 `lib/core/storage/database.dart` 数据库配置类
  - 数据库名称: cold_diary.db
  - 版本号: 1
  - 表: journals, conversations, user_config, patterns
- [ ] 创建 `lib/core/storage/schemas.dart` 定义表结构
  - journals表: id, date, input_type, input_raw, created_at, modified_at
  - conversations表: id, journal_id, role, content, timestamp, level
  - user_config表: key, value (Hive存储)
- [ ] 创建 `lib/core/storage/local_storage.dart` 本地存储服务类
  - initDB(): 初始化数据库
  - saveJournal(): 保存日记
  - getJournal(): 获取日记
  - getAllJournals(): 获取所有日记
  - deleteJournal(): 删除日记
- [ ] 创建 `lib/core/storage/hive_config.dart` Hive配置
  - 初始化Hive
  - 配置加密HiveBox (用于API key)
- [ ] 创建 `models/journal.dart` 日记数据模型
  - 字段匹配数据库表
  - fromJson/toJson方法
  - copyWith方法
- [ ] 创建 `models/conversation.dart` 对话数据模型
- [ ] 创建 `models/user_config.dart` 用户配置模型
- [ ] 所有数据库操作通过服务类封装
- [ ] 数据库初始化在main.dart的main()函数中调用

## Technical Decisions
- 使用sqflite包的openDatabase方法
- Hive使用Hive.openBox()和Hive.openLazyBox()
- 数据库路径使用getDatabasesPath()
- API key使用flutter_secure_storage加密存储

## Notes
- 数据库Schema要支持未来的模式升级（onUpgrade）
- 考虑数据加密（敏感内容）
- 预留sync相关字段（synced_at, is_deleted等）

## Output when complete
<promise>DONE</promise>
