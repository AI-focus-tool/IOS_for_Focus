# FocusApp iOS - 构建和部署指南

## 前置条件

- Xcode 14.0+
- iOS 15.0+ 目标设备
- Apple Developer Account（用于真机测试和 App Store 发布）

## 开发环境设置

### 1. 克隆项目
```bash
git clone https://github.com/AI-focus-tool/FocusApp_iOS.git
cd FocusApp_iOS
```

### 2. 打开项目
```bash
# 使用 Xcode 打开
open Package.swift

# 或直接在 Xcode 中：File > Open > 选择项目文件夹
```

### 3. 选择目标
- 在 Xcode 中选择 `FocusApp` scheme
- 选择 iOS 模拟器或连接的 iOS 设备

### 4. 运行项目
```bash
# 在 Xcode 中
Cmd + R  # 构建并运行

# 或使用命令行
swift build
```

## 构建配置

### Debug 构建
```bash
swift build
```

### Release 构建
```bash
swift build -c release
```

## 测试

### 运行单元测试
```bash
swift test

# 或在 Xcode 中
Cmd + U
```

### 代码覆盖率
```bash
swift test --enable-code-coverage
```

## 打包和发布

### 创建 Archive

1. 在 Xcode 中选择 Generic iOS Device
2. Product > Archive
3. 选择生成的 archive
4. Distribute App

### App Store 提交

1. 确保版本号和构建号已更新
2. 运行所有测试确保通过
3. 创建 Archive
4. 使用 Xcode 或 Transporter 上传到 App Store
5. 在 App Store Connect 中配置元数据
6. 提交审核

### 测试飞行（TestFlight）

1. Archive 应用
2. 选择 TestFlight
3. 添加测试员
4. 分享构建版本进行测试

## 性能优化

### App 启动时间
- 减少启动时的初始化工作
- 使用懒加载
- 异步加载数据

### 内存使用
- 使用 Instruments 检查内存泄漏
- 及时释放大型数据结构
- 使用 AutoreleasingPool

### 电池使用
- 优化网络请求
- 减少后台任务频率
- 使用 Low Power Mode

## 调试

### 使用 Xcode Debugger
```swift
// 设置断点
// 点击代码行号左侧

// 条件断点
// 右键断点 > Edit Breakpoint

// 日志输出
print("Debug message: \(value)")
```

### 使用 Instruments
Product > Profile (Cmd + I)

可用工具：
- Time Profiler - CPU 使用
- Leaks - 内存泄漏
- Allocations - 内存分配
- Network - 网络活动

## 常见问题

### Q: 项目无法编译
A: 确保使用 Xcode 14+ 和 Swift 5.9+

### Q: 模拟器性能慢
A: 
- 尝试清理构建文件夹 (Cmd + Shift + K)
- 重启模拟器
- 选择较新的 iOS 版本

### Q: 数据库错误
A: 
- 删除应用并重新安装
- 检查数据库路径权限
- 查看模拟器日志

## 向生产环境部署

### 前置检查清单
- [ ] 所有测试通过
- [ ] 代码审查完成
- [ ] 版本号已更新
- [ ] 更新日志已准备
- [ ] 隐私政策已更新
- [ ] 应用图标和截图已准备
- [ ] 国际化翻译完成

### 发布流程
1. 创建发布分支 (`release/v1.0.0`)
2. 更新版本号和构建号
3. 创建 Archive
4. 测试 Archive
5. 上传到 App Store
6. 提交审核
7. 等待批准
8. 发布

## 版本管理

### 语义版本控制 (SemVer)
- MAJOR.MINOR.PATCH
- 例: 1.2.3

### 更新版本
在 `AppConfig.swift` 中更新：
```swift
static let appVersion = "1.0.0"
static let buildNumber = "1"
```

## 持续集成 (CI/CD)

建议配置 GitHub Actions 自动化：

```yaml
name: iOS Build

on: [push, pull_request]

jobs:
  build:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v2
      - name: Build
        run: swift build
      - name: Test
        run: swift test
```

## 支持

如有问题或需要帮助，请：
1. 检查项目 GitHub Issues
2. 阅读相关文档
3. 联系项目维护者

