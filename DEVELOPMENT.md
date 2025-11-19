# FocusApp iOS - 完整iOS项目

这是从Android应用迁移而来的iOS版本，包含所有核心功能。

## 快速开始

### 环境要求
- Xcode 14.0 或更高版本
- iOS 15.0 或更高版本
- Swift 5.9+
- macOS 12.0 或更高版本

### 项目结构

```
FocusApp_iOS/
├── Package.swift                 # Swift Package 定义
├── Sources/
│   ├── App/
│   │   ├── FocusApp.swift       # 应用入口点
│   │   └── ServiceContainer.swift # 依赖注入容器
│   │
│   ├── Domain/
│   │   ├── Models/              # 业务数据模型
│   │   │   ├── TaskModels.swift
│   │   │   ├── PomodoroModels.swift
│   │   │   ├── StatsModels.swift
│   │   │   ├── AIModels.swift
│   │   │   ├── SocialModels.swift
│   │   │   └── NotificationModels.swift
│   │   └── Repositories/        # 数据仓库协议
│   │       └── RepositoryProtocols.swift
│   │
│   ├── Data/
│   │   ├── Local/
│   │   │   └── DatabaseManager.swift # SQLite 数据库
│   │   └── Repository/
│   │       └── RepositoryImplementations.swift
│   │
│   ├── UI/
│   │   ├── ViewModels/         # SwiftUI ViewModels
│   │   │   └── AppViewModels.swift
│   │   └── Views/              # SwiftUI 视图
│   │       ├── HomeView.swift
│   │       ├── TasksView.swift
│   │       ├── FocusView.swift
│   │       ├── StatsView.swift
│   │       ├── AIView.swift
│   │       ├── SocialView.swift
│   │       └── SettingsView.swift
│   │
│   └── Utils/
│       ├── Extensions.swift     # 扩展方法
│       ├── AppConfig.swift      # 应用配置
│       └── NetworkManager.swift # 网络请求
│
└── Tests/                       # 单元测试
```

## 核心功能

### 1. 首页 (Home)
- 今日专注统计
- 番茄钟完成进度
- 快速操作按钮
- 重要通知提示

### 2. 任务管理 (Tasks)
- 创建/编辑/删除任务
- 优先级分类
- 重复任务设置
- 番茄钟时长配置

### 3. 专注模式 (Focus)
- 番茄工作法计时器
- 实时进度显示
- 专注时间统计
- 快速开始不同时长的专注

### 4. 统计分析 (Stats)
- 今日效率分数
- 本周专注总时长
- 习惯完成率
- 每小时专注分布

### 5. 社交功能 (Social)
- 学习室浏览和加入
- 学习伙伴查看和关注
- 社区内容分享
- 学习记录展示

### 6. AI 助手 (AI)
- 实时聊天对话
- 聊天历史记录
- AI 报告和计划
- 智能建议

### 7. 设置 (Settings)
- 通知设置
- 外观配置
- 番茄工作法参数
- 关于应用信息

## 架构设计

### MVVM + Clean Architecture

```
┌─────────────────────────────────────┐
│            UI Layer                 │
│  (SwiftUI Views + ViewModels)       │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Domain Layer                │
│  (Models + Repository Protocols)    │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Data Layer                  │
│  (Implementations + Database)       │
└─────────────────────────────────────┘
```

### 数据流向

```
SwiftUI Views
    ↓
ViewModels (ObservableObject)
    ↓
Repository (Protocol)
    ↓
Data Sources (Local/Remote)
    ↓
Models
```

## 数据持久化

### SQLite 数据库表
- `regular_tasks` - 常规任务
- `schedule_events` - 日程事件
- `long_term_habits` - 长期习惯
- `pomodoro_sessions` - 番茄工作法会话
- `notifications` - 通知

## 关键类和协议

### ViewModels
- `TasksViewModel` - 任务管理
- `PomodoroViewModel` - 番茄工作法
- `StatsViewModel` - 统计分析
- `AIViewModel` - AI 助手
- `SocialViewModel` - 社交功能

### Repositories
- `TaskRepository` - 任务数据
- `PomodoroRepository` - 番茄数据
- `StatsRepository` - 统计数据
- `AIRepository` - AI 数据
- `SocialRepository` - 社交数据
- `NotificationRepository` - 通知数据

## 编译和运行

### 使用 Swift Package Manager
```bash
# 构建项目
swift build

# 运行测试
swift test

# 生成可执行文件
swift build -c release
```

### 使用 Xcode
1. 在 Xcode 中打开此文件夹
2. 选择目标设备或模拟器
3. 按 Cmd+R 运行
4. 按 Cmd+U 运行测试

## 开发指南

### 添加新的 ViewModel

```swift
@MainActor
class MyViewModel: ObservableObject {
    @Published var data: [MyModel] = []
    @Published var isLoading = false
    
    private let repository: MyRepository
    
    init(repository: MyRepository) {
        self.repository = repository
    }
    
    func loadData() {
        isLoading = true
        Task {
            do {
                let items = try await repository.getItems()
                self.data = items
            } catch {
                // 处理错误
            }
            isLoading = false
        }
    }
}
```

### 添加新的 View

```swift
struct MyView: View {
    @EnvironmentObject var viewModel: MyViewModel
    
    var body: some View {
        NavigationStack {
            if viewModel.isLoading {
                ProgressView()
            } else {
                List(viewModel.data) { item in
                    // 显示内容
                }
            }
        }
        .onAppear {
            viewModel.loadData()
        }
    }
}
```

## 测试

项目包含单元测试框架。在 `Tests` 目录中添加测试用例。

```bash
swift test
```

## 贡献指南

1. Fork 项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 许可证

MIT License

## 联系方式

- GitHub: https://github.com/AI-focus-tool
- 项目主页: https://focusapp.com

## 迁移说明

本项目从 Android 版本迁移而来，保留了所有核心功能和业务逻辑，并使用 SwiftUI 进行了现代化的 UI 重构。
