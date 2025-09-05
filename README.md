# EDC Push Card Widget

一个创新的iOS小组件，模拟真实EDC（Everyday Carry）推牌的交互体验。用户可以在桌面上放置这个小组件，通过触摸和滑动来体验推牌的触觉反馈和流畅动画。

## 功能特性

- 🎯 **虚拟推牌交互** - 模拟真实EDC推牌的推动体验
- 📱 **iOS小组件集成** - 支持iOS 17+的小组件系统
- 🔄 **流畅动画过渡** - 推开时的丝滑动画效果
- 📳 **触觉反馈** - 推动时的震动反馈
- 🎨 **自定义外观** - 多种推牌样式和颜色主题

## 技术架构

### 开发环境
- **平台**: iOS 17.0+
- **开发语言**: Swift
- **UI框架**: SwiftUI + WidgetKit
- **动画**: SwiftUI Animations + Core Haptics
- **版本控制**: Git + GitHub

### 项目结构
```
EDCWidget/
├── EDCWidget/                    # 主应用
│   ├── EDCWidgetApp.swift       # 应用入口
│   ├── ContentView.swift        # 主视图
│   └── Shared/                  # 共享代码
│       ├── Models/
│       │   └── PushCardState.swift
│       ├── Views/
│       │   └── PushCardView.swift
│       └── Managers/
│           └── HapticManager.swift
├── EDCWidget Extension/         # 小组件扩展
│   ├── EDCPushCardWidget.swift
│   ├── EDCPushCardWidgetBundle.swift
│   └── EDCPushCardWidgetEntryView.swift
├── Assets.xcassets/             # 应用资源
└── Documentation/               # 文档
    └── Product_Document.md
```

## 安装说明

1. 克隆项目
```bash
git clone https://github.com/yourusername/EDCWidget.git
cd EDCWidget
```

2. 打开项目
```bash
open EDCWidget.xcodeproj
```

3. 在Xcode中运行项目

## 使用方法

1. 运行应用并安装到设备
2. 长按主屏幕空白区域
3. 点击左上角的"+"按钮
4. 搜索"EDC Push Card"
5. 选择小组件尺寸并添加到主屏幕
6. 享受虚拟推牌体验！

## 开发状态

🚧 **开发中** - 核心功能已完成，正在优化用户体验

### 已完成功能
- ✅ 基础推牌UI设计
- ✅ 金属质感和纹理效果
- ✅ 推动动画和弹性效果
- ✅ 触觉反馈系统
- ✅ iOS小组件集成
- ✅ 多种颜色主题

### 待完成功能
- 🔄 性能优化
- 🔄 用户设置界面
- 🔄 更多主题选项
- 🔄 高级动画效果

## 技术特点

### 动画系统
- 使用SwiftUI的Spring动画实现流畅的推动效果
- 自定义动画曲线模拟真实物理特性
- 支持手势驱动的实时动画

### 触觉反馈
- 集成Core Haptics框架
- 多种触觉模式：推动、完成、重置
- 根据推动力度调整反馈强度

### 小组件优化
- 适配不同小组件尺寸
- 优化内存使用和性能
- 支持实时更新

## 贡献指南

欢迎提交Issue和Pull Request！

## 许可证

MIT License

## 联系方式

如有问题，请通过GitHub Issues联系我们。

---

**版本**: v1.0.0-beta  
**创建日期**: 2024年12月19日  
**最后更新**: 2024年12月19日
