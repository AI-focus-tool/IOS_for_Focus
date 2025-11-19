# FocusApp iOS

AI Focus Tool 的 iOS 版本，由 Android 版本迁移而来。

## 项目结构

```
FocusApp_iOS/
├── Sources/
│   ├── App/                 # 应用入口
│   ├── Data/               # 数据层（数据库、网络、持久化）
│   ├── Domain/             # 领域层（业务模型和用例）
│   ├── UI/                 # 表现层（SwiftUI 视图）
│   └── Utils/              # 工具类和扩展
├── Tests/
├── Package.swift
└── README.md
```

## 功能模块

- **首页 (Home)**: 显示任务概览和通知
- **任务管理 (Tasks)**: CRUD 任务操作
- **专注模式 (Focus)**: 包括番茄工作法和沉浸式专注
- **统计 (Stats)**: 显示用户统计和趋势
- **社交 (Social)**: 社交功能
- **AI 助手 (AI)**: AI 对话助手
- **设置 (Settings)**: 应用设置

## 开发指南

### 运行项目

使用 Xcode 打开项目或通过命令行：

```bash
swift build
swift test
```

### 架构

遵循 MVVM + Clean Architecture 架构模式：

1. **Data Layer**: 数据源、数据库、网络请求
2. **Domain Layer**: 业务逻辑和模型
3. **UI Layer**: SwiftUI 视图和 ViewModels
4. **Utils**: 通用工具和扩展

## 依赖

- iOS 15+
- Swift 5.9+
