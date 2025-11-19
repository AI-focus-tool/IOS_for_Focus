# Changelog

所有对此项目的重要更改都记录在此文件中。

## [1.0.0] - 2024-11-19

### Added
- 初始版本发布
- 完整的iOS应用架构（MVVM + Clean Architecture）
- 任务管理功能
  - 创建、编辑、删除任务
  - 优先级分类
  - 重复任务配置
  - 任务分组
- 番茄工作法计时器
  - 专注时间计时
  - 实时进度显示
  - 会话统计
- 统计分析
  - 每日统计
  - 周统计
  - 效率评分
  - 习惯完成率
- 社交功能
  - 学习室浏览
  - 学习伙伴
  - 社区内容
- AI 助手
  - 聊天对话
  - AI 报告和计划
- 设置界面
  - 通知配置
  - 外观设置
  - 番茄参数配置
- SQLite 数据库集成
- SwiftUI 现代化 UI
- 完整的测试框架

### Infrastructure
- Swift Package Manager 项目结构
- 依赖注入容器
- Repository 模式数据访问
- 异步/等待并发模型
- 网络管理框架

### Documentation
- 完整的开发指南 (DEVELOPMENT.md)
- 迁移指南 (MIGRATION_GUIDE.md)
- 构建和部署指南 (BUILD_AND_DEPLOY.md)
- 源代码文档和注释

### Testing
- 单元测试框架
- Mock Repository 实现
- ViewModel 测试用例

## [计划中]

### v1.1.0
- [ ] 完整的网络层实现
- [ ] 推送通知支持
- [ ] 离线模式
- [ ] 数据同步

### v1.2.0
- [ ] Core Data 支持
- [ ] CloudKit 集成
- [ ] iCloud 同步
- [ ] 小部件支持

### v2.0.0
- [ ] watchOS 支持
- [ ] macOS 支持
- [ ] Siri 快捷指令
- [ ] Handoff 支持
- [ ] 健康应用集成

## 迁移说明

此项目从 Android 版本迁移而来。详见 MIGRATION_GUIDE.md 了解架构映射和技术细节。
