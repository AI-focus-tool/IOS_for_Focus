# 🚀 iOS 项目快速入门指南

欢迎使用 **FocusApp iOS**！这是一个完整的从 Android 迁移而来的 iOS 应用。

## 📱 项目位置

```
/Users/zhankuli/Downloads/year2/FocusApp_iOS/
```

## ✨ 5分钟快速开始

### 1️⃣ 打开项目

**方法 A - 使用 Xcode（推荐）**
```bash
cd /Users/zhankuli/Downloads/year2/FocusApp_iOS
open -a Xcode .
```

**方法 B - 直接在 Xcode 中打开**
- 打开 Xcode
- File → Open
- 选择 `/Users/zhankuli/Downloads/year2/FocusApp_iOS` 文件夹

**方法 C - 编辑 Package.swift**
```bash
open Package.swift
```

### 2️⃣ 选择运行目标

- 在 Xcode 顶部选择 iOS 模拟器（推荐：iOS 17.0+）
- 或连接 iPhone/iPad 真机

### 3️⃣ 运行应用

```
按 Cmd + R
或点击 Play 按钮
```

### 4️⃣ 开始探索

应用将启动并显示以下标签页：
- 🏠 **首页** - 今日概览
- ✅ **任务** - 任务管理
- ⚡ **专注** - 番茄工作法
- 📊 **统计** - 数据分析
- 👥 **社交** - 社区功能
- 🤖 **AI** - AI 助手
- ⚙️ **设置** - 应用设置

---

## 📂 项目结构概览

```
FocusApp_iOS/
│
├── Sources/
│   ├── App/              ← 应用入口
│   ├── Domain/           ← 业务模型
│   ├── Data/             ← 数据访问
│   ├── UI/               ← 用户界面
│   └── Utils/            ← 工具函数
│
├── Tests/                ← 单元测试
│
├── Package.swift         ← SPM 定义
├── Info.plist           ← 应用配置
│
└── 文档/
    ├── README.md
    ├── DEVELOPMENT.md
    ├── MIGRATION_GUIDE.md
    ├── BUILD_AND_DEPLOY.md
    ├── CHANGELOG.md
    └── PROJECT_SUMMARY.md
```

---

## 🎯 主要功能演示

### 创建任务
1. 点击 **任务** 标签
2. 点击右上角 **+** 按钮
3. 填写任务信息
4. 点击 **保存**

### 开始专注
1. 点击 **专注** 标签
2. 选择时长（25、45 或 60 分钟）
3. 点击 **开始专注**
4. 观看倒计时并完成

### 查看统计
1. 点击 **统计** 标签
2. 查看今日/本周效率
3. 查看习惯完成率

---

## 🔧 常用命令

### 在终端中编译和测试

```bash
# 进入项目
cd /Users/zhankuli/Downloads/year2/FocusApp_iOS

# 编译项目
swift build

# 运行测试
swift test

# 生成发布版本
swift build -c release

# 清理构建
swift build --clean
```

---

## 📚 学习资源

### 按优先级阅读文档

1. **PROJECT_SUMMARY.md** ⭐⭐⭐
   - 项目完整总结
   - 功能列表
   - 架构设计

2. **DEVELOPMENT.md** ⭐⭐⭐
   - 详细开发指南
   - 如何添加新功能
   - 最佳实践

3. **MIGRATION_GUIDE.md** ⭐⭐
   - Android 到 iOS 映射
   - 技术栈变更
   - 架构转换

4. **BUILD_AND_DEPLOY.md** ⭐
   - 打包和部署
   - App Store 发布
   - CI/CD 设置

---

## 🎓 开发建议

### 快速学习路径

1. **了解架构** (15 分钟)
   - 阅读 PROJECT_SUMMARY.md 的架构部分
   - 查看 ServiceContainer.swift

2. **探索数据模型** (15 分钟)
   - 查看 `Sources/Domain/Models/` 下的所有模型
   - 理解数据结构

3. **研究 ViewModel** (20 分钟)
   - 打开 `AppViewModels.swift`
   - 理解如何处理异步操作

4. **学习 UI 实现** (20 分钟)
   - 查看任一 View 文件（如 HomeView.swift）
   - 理解 SwiftUI 最佳实践

5. **运行和调试** (15 分钟)
   - 在模拟器中运行应用
   - 尝试与 UI 交互
   - 设置断点调试

---

## 🐛 常见问题解答

### Q: 打开项目后看不到文件？
**A:** 在 Xcode 的左侧面板选择 "Project Navigator" (Cmd+1)

### Q: 如何在真机上运行？
**A:** 
1. 连接 iPhone
2. 选择设备作为运行目标
3. 按 Cmd+R 运行

### Q: 代码提示不工作？
**A:** 
1. Product > Build (Cmd+B)
2. File > Packages > Reset Package Caches
3. 重启 Xcode

### Q: 如何调试数据库？
**A:** SQLite 文件位于应用沙盒的 `Documents` 文件夹

---

## 🚀 下一步工作

建议按此顺序进行开发：

### 第一阶段：数据库实现 (1-2天)
- [ ] 完成 DatabaseManager 的 CRUD 操作
- [ ] 为每个 Repository 实现数据库逻辑
- [ ] 编写数据库查询

### 第二阶段：网络集成 (2-3天)
- [ ] 实现完整的 API 客户端
- [ ] 替换 Mock Repository
- [ ] 添加错误处理

### 第三阶段：测试 (1-2天)
- [ ] 编写单元测试
- [ ] 编写集成测试
- [ ] 达成代码覆盖率目标

### 第四阶段：发布准备 (1天)
- [ ] 配置 App Store 信息
- [ ] 测试 TestFlight
- [ ] 准备发布

---

## 📞 技术支持

### 遇到问题？

1. **检查文档** - 大多数问题的答案都在文档中
2. **搜索 GitHub Issues** - 查看是否有类似问题
3. **运行测试** - `swift test` 验证代码完整性
4. **检查日志** - Xcode 控制台查看错误信息

---

## 🎉 项目信息

| 项 | 值 |
|---|---|
| 项目名称 | FocusApp iOS |
| 版本 | v1.0.0 |
| 最低 iOS | 15.0 |
| Swift | 5.9+ |
| 架构 | MVVM + Clean |
| UI 框架 | SwiftUI |
| 数据库 | SQLite |
| 文件数 | 32 |
| 代码行数 | ~5850 |

---

## 📋 开发环境检查清单

- [x] Xcode 14.0+
- [x] Swift 5.9+
- [x] iOS 15.0+ SDK
- [x] Git
- [x] 项目已克隆

---

## 💡 快速提示

**快捷键**
- `Cmd+R` - 运行应用
- `Cmd+U` - 运行测试
- `Cmd+B` - 编译
- `Cmd+Shift+K` - 清理
- `Cmd+,` - 打开设置
- `Cmd+Option+O` - 快速打开

**Xcode 面板**
- `Cmd+1` - Project Navigator
- `Cmd+2` - Symbol Navigator
- `Cmd+9` - Code Review

---

## 🌟 进度追踪

**已完成** ✅
- [x] iOS 项目架构
- [x] 所有 UI 视图
- [x] 数据模型层
- [x] Repository 模式
- [x] ViewModel 层
- [x] 完整文档

**进行中** 🔄
- [ ] 网络集成
- [ ] 数据库实现
- [ ] 推送通知

**未来计划** 📅
- [ ] watchOS 支持
- [ ] macOS 支持
- [ ] App Store 发布

---

**祝开发愉快！🎊**

有任何问题，请参考项目文档或查看源代码中的注释。

