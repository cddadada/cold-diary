# Spec: Flutter项目初始化

## Requirements
创建完整的Flutter项目骨架，配置所有必需的依赖包，建立可运行的基础架构。

## Context
- 项目路径: `/Users/cdya/Documents/开发/cold-diary-dev`
- 已有UI设计代码在 `lib/` 目录
- 需要创建Flutter项目配置文件
- 需要配置路由、状态管理、依赖包

## Acceptance Criteria
- [ ] 创建 `pubspec.yaml` 文件，包含所有必需依赖
  - flutter_riverpod: ^2.4.0 (状态管理)
  - go_router: ^12.0.0 (路由)
  - sqflite: ^2.3.0 (本地数据库)
  - hive: ^2.2.3 (KV存储)
  - flutter_secure_storage: ^8.0.0 (加密存储)
  - dio: ^5.3.0 (网络)
  - record: ^5.0.0 (录音)
  - just_audio: ^0.9.0 (音频播放)
  - google_fonts: ^6.0.0 (字体)
  - cupertino_icons: ^1.0.6
- [ ] 创建 `main.dart` 文件，配置MaterialApp
  - 应用ColdDiaryTheme主题
  - 配置go_router路由
  - 配置Riverpod ProviderScope
- [ ] 创建 `lib/config/routes.dart` 配置文件
  - 定义路由路径: /, /recording, /conversation, /journal-result
  - 配置页面过渡动画
- [ ] 创建 `lib/config/constants.dart` 常量配置文件
- [ ] 项目可运行 (flutter run无错误)
- [ ] 所有依赖包成功安装 (flutter pub get成功)
- [ ] 通过flutter analyze无警告

## Technical Decisions
- 使用Material 3 (useMaterial3: true)
- 路由采用go_router的 declarative风格
- 状态管理使用Riverpod的ProviderScope
- 字体配置在main.dart中导入Google Fonts

## Notes
- 不要修改现有的lib/core/design/和lib/screens/目录结构
- 只创建配置文件和pubspec.yaml
- 确保所有import路径正确

## Output when complete
<promise>DONE</promise>
