# 迁移指南: Android 到 iOS

## 概述
这份文档描述了如何将 Android Focus App 迁移到 iOS 平台。

## 关键映射

### 架构
| Android | iOS |
|---------|-----|
| Fragment | SwiftUI View |
| ViewModel | ObservableObject |
| Repository Pattern | Protocol + Implementation |
| Room Database | SQLite / Core Data |
| Service Locator | Service Container |
| LiveData/StateFlow | @Published |

### 核心框架
| Android | iOS |
|---------|-----|
| Android Architecture Components | SwiftUI + Combine |
| Navigation Component | NavigationStack |
| Data Binding | ObservableObject + @StateObject |
| Coroutines | async/await |
| Jetpack Compose (UI) | SwiftUI |

### 依赖注入
- Android: ServiceLocator(context)
- iOS: ServiceContainer.shared (Singleton)

### 数据模型
所有的 Kotlin data classes 都转换为 Swift structs，并实现 Codable 协议。

```kotlin
// Android
data class Task(
    val id: String,
    val title: String,
    val priority: TaskPriority
)

// iOS
struct RegularTask: Identifiable, Codable {
    let id: String
    let title: String
    let priority: TaskPriority
}
```

### 异步处理
- Android: `viewModelScope.launch { ... }`
- iOS: `Task { ... }`

```kotlin
// Android
viewModelScope.launch {
    val data = taskRepository.getAllTasks()
}

// iOS
Task {
    let data = try await taskRepository.getAllTasks()
}
```

### UI Components 映射

| Android UI | iOS UI |
|-----------|--------|
| Fragment | NavigationStack + View |
| RecyclerView | List / ForEach |
| Button | Button |
| EditText | TextField |
| ImageView | Image |
| ProgressBar | ProgressView |
| Toast | Alert / Sheet |

### 状态管理

```kotlin
// Android
class TasksViewModel : ViewModel() {
    private val _tasks = MutableLiveData<List<Task>>()
    val tasks: LiveData<List<Task>> = _tasks
}

// iOS
@MainActor
class TasksViewModel: ObservableObject {
    @Published var tasks: [TaskListItem] = []
}
```

### 数据库

#### Android (Room)
```kotlin
@Dao
interface TaskDao {
    @Query("SELECT * FROM tasks")
    suspend fun getAllTasks(): List<TaskEntity>
    
    @Insert
    suspend fun insertTask(task: TaskEntity)
}
```

#### iOS (SQLite)
```swift
class DatabaseManager {
    func executeQuery(_ query: String) throws -> [[String: Any]]
    func executeUpdate(_ query: String) throws
}
```

### 网络请求

#### Android
```kotlin
interface ApiService {
    @GET("/tasks")
    suspend fun getTasks(): List<TaskDto>
}
```

#### iOS
```swift
class NetworkManager {
    func request<T: Decodable>(url: URL) async throws -> T
}
```

## 导航流程

### Android
```
MainActivity (NavController)
├── HomeFragment
├── TasksFragment
├── FocusFragment
├── StatsFragment
├── SocialFragment
├── AIFragment
└── SettingsFragment
```

### iOS
```
ContentView (TabView)
├── HomeView
├── TasksView
├── FocusView
├── StatsView
├── SocialView
├── AIView
└── SettingsView
```

## 逐步迁移检清单

- [x] 创建基础项目结构
- [x] 转换所有数据模型
- [x] 创建 Repository 协议
- [x] 实现 Repository（Mock/SQLite）
- [x] 创建 ViewModels
- [x] 创建所有 SwiftUI Views
- [x] 集成数据库
- [ ] 集成网络层
- [ ] 添加单元测试
- [ ] 添加集成测试
- [ ] 实现 Push 通知
- [ ] 本地化多语言
- [ ] App Store 提交前审查

## 下一步

### 网络集成
需要实现完整的 API 客户端来替换 Mock 实现：

```swift
class TaskRepositoryImpl: TaskRepository {
    let networkManager = NetworkManager.shared
    
    func getAllTasks() async throws -> TasksOverview {
        let url = URL(string: "\(AppConfig.API.baseURL)/tasks")!
        return try await networkManager.request(url: url)
    }
}
```

### 数据库完全实现
当前使用 SQLite 框架，可以升级为：
- Core Data (Apple 官方)
- GRDB (更强大的 SQLite 包装)
- SwiftData (iOS 17+)

### 测试
添加完整的单元测试和集成测试套件。

### 性能优化
- 实现缓存机制
- 数据库查询优化
- 网络请求去重和缓存

## 已知差异

1. **通知系统**
   - Android: Firebase Cloud Messaging
   - iOS: APNs (Apple Push Notification service)

2. **后台任务**
   - Android: WorkManager
   - iOS: BackgroundTasks

3. **文件存储**
   - Android: SharedPreferences / FileProvider
   - iOS: UserDefaults / FileManager

4. **权限系统**
   - Android: Runtime permissions (AndroidManifest)
   - iOS: Info.plist + 权限请求

## 参考资源

- [Apple SwiftUI 文档](https://developer.apple.com/documentation/swiftui)
- [Swift 并发编程](https://developer.apple.com/documentation/swift/concurrency)
- [iOS 人机界面指南](https://developer.apple.com/design/human-interface-guidelines/)

