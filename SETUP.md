# 冷日记项目 - 初始化指南

## 前置条件

- Flutter SDK 3.19.0或更高版本
- Dart 3.0.0或更高版本
- iOS开发环境（Xcode 14+）或 Android开发环境（Android Studio）

## 初始化步骤

### 1. 安装依赖

```bash
cd /Users/cdya/Documents/开发/cold-diary-dev
flutter pub get
```

### 2. 验证安装

```bash
flutter doctor -v
flutter analyze
```

### 3. 运行项目

```bash
# iOS模拟器
flutter run -d ios

# Android模拟器
flutter run -d android

# 或者直接运行（自动选择设备）
flutter run
```

## 项目结构

```
cold-diary-dev/
├── lib/
│   ├── main.dart                 # App入口
│   ├── config/                   # 配置文件
│   │   ├── routes.dart          # 路由配置
│   │   └── constants.dart       # 常量配置
│   ├── core/                     # 核心模块
│   │   ├── design/              # ✅ 设计系统（已完成）
│   │   ├── ai/                  # ⏳ AI适配器（待实现）
│   │   ├── audio/               # ⏳ 音频处理（待实现）
│   │   └── storage/             # ⏳ 存储服务（待实现）
│   ├── models/                   # 数据模型（待实现）
│   ├── screens/                  # 页面
│   │   ├── home/                # ✅ 主页
│   │   └── journal/             # ✅ 日记相关页面
│   ├── widgets/                  # 组件
│   │   └── recording_ripple.dart # ✅ 波纹组件
│   ├── services/                 # 业务逻辑（待实现）
│   └── utils/                    # 工具类（待实现）
├── specs/                        # 规格说明
│   ├── 01_flutter_init.md        # ✅ 已完成
│   ├── 02_local_storage.md       # ⏳ 待实现
│   └── 03_ai_adapter.md          # ⏳ 待实现
├── pubspec.yaml                  # ✅ 依赖配置
├── analysis_options.yaml         # ✅ 代码检查配置
└── main.dart                     # ✅ App入口
```

## 已完成的功能

- ✅ UI设计系统（颜色、字体、间距、动画、主题）
- ✅ 核心页面UI（主页、录音页、对话页）
- ✅ 标志性组件（录音波纹）
- ✅ 项目基础配置（pubspec.yaml, main.dart, routes.dart, constants.dart）

## 待完成的功能

- ⏳ 本地存储架构（SQLite + Hive）
- ⏳ AI适配器接口（Claude/OpenAI/ChatGLM/MiniMax）
- ⏳ 录音模块（record包集成）
- ⏳ 语音转文字（STT）
- ⏳ Firebase集成
- ⏳ 新用户引导（4屏）

## 常见问题

### Flutter命令未找到

确保Flutter已安装并在PATH中：

```bash
# macOS
export PATH="$PATH:/Users/你的用户名/flutter/bin"

# 或添加到 ~/.zshrc 或 ~/.bash_profile
echo 'export PATH="$PATH:/Users/你的用户名/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

### 依赖包安装失败

尝试清理并重新安装：

```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### iOS模拟器启动失败

```bash
cd ios
pod install
cd ..
flutter run
```

## 下一步

运行 `flutter run` 启动项目，你将看到冷日记的主页（一个"开始新日记"按钮）。

点击按钮会导航到录音页面（暂时是UI演示，功能待实现）。

---

**Happy Coding! 🎨**
