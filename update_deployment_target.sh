#!/bin/bash

# 更新 Package.swift 中的平台最小版本
# 并清除 Xcode 缓存

PROJECT_DIR="/Users/zhankuli/Downloads/year2/FocusApp_iOS"

# 清除 Xcode 构建缓存
echo "清除 Xcode 构建缓存..."
rm -rf "$PROJECT_DIR/.build"
rm -rf "$PROJECT_DIR/.swiftpm"
rm -rf ~/Library/Developer/Xcode/DerivedData/*FocusApp*

# 清除 iOS 模拟器缓存
echo "重启 iOS 模拟器..."
xcrun simctl shutdown all
xcrun simctl erase all

echo "完成！请在 Xcode 中重新打开项目"
