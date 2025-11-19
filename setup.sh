#!/bin/bash

# FocusApp iOS 项目初始化脚本
# 此脚本设置开发环境

set -e

echo "🚀 FocusApp iOS 项目初始化"
echo "================================"
echo

# 检查 Xcode
echo "✓ 检查 Xcode 安装..."
if ! command -v xcode-select &> /dev/null; then
    echo "❌ 未找到 Xcode。请安装 Xcode 15.0+"
    exit 1
fi
echo "✓ Xcode 已安装"
echo

# 检查 Swift
echo "✓ 检查 Swift..."
SWIFT_VERSION=$(swift --version)
echo "✓ $SWIFT_VERSION"
echo

# 打印项目信息
echo "📋 项目信息"
echo "================================"
echo "项目名: FocusApp iOS"
echo "版本: v1.0.0"
echo "位置: $(pwd)"
echo "最小iOS: 15.0"
echo "Swift: 5.9+"
echo

# 打印文件结构
echo "📁 项目文件"
echo "================================"
echo "Swift 源文件: $(find Sources -name "*.swift" | wc -l)"
echo "测试文件: $(find Tests -name "*.swift" 2>/dev/null | wc -l)"
echo "文档文件: $(find . -maxdepth 1 -name "*.md" | wc -l)"
echo "总代码行: $(find Sources -name "*.swift" -exec wc -l {} + | tail -1 | awk '{print $1}')"
echo

# 建议下一步
echo "🎯 下一步"
echo "================================"
echo "1. 打开项目:"
echo "   open -a Xcode ."
echo
echo "2. 在 Xcode 中选择 iOS 模拟器"
echo
echo "3. 运行应用:"
echo "   按 Cmd+R 或点击 Play 按钮"
echo
echo "4. 阅读文档:"
echo "   - QUICK_START.md (5分钟快速入门)"
echo "   - PROJECT_SUMMARY.md (完整项目总结)"
echo "   - DEVELOPMENT.md (开发指南)"
echo

# 打印快速命令
echo "⚡ 快速命令"
echo "================================"
echo "swift build          # 编译项目"
echo "swift test           # 运行测试"
echo "swift build -c release  # 发布版本"
echo

echo "✅ 初始化完成！"
echo

# 打开 Xcode
read -p "是否打开 Xcode? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    open -a Xcode .
fi
