# CLAUDE.md — AI 助手指引

## 项目概述
「我们的回忆」— 双人互动回忆录 App。基于真实回忆的社交养成游戏。
Flutter 开发，支持 Android + Web（PWA，苹果可用）。

## 关键文件路径

### 项目文档
| 文件 | 路径 | 用途 |
|------|------|------|
| 开发需求 | `docs/requirements.md` | 功能需求、目标用户、平台 |
| 技术规范 | `docs/tech-spec.md` | 技术栈、项目结构、命名、构建命令 |
| 设计规范 | `docs/design-spec.md` | 色彩、字体、圆角、动画、图标 |
| 开发计划 | `docs/dev-plan.md` | 8个阶段执行步骤、进度跟踪 |

### 开发日志
- 日志目录：`devlog/`
- 命名格式：`YYYY-MM-DD.md`
- 每次对话结束时自动生成当日日志
- 记录：完成事项、当前状态、待办事项、下一步

### 核心代码
| 文件 | 用途 |
|------|------|
| `lib/main.dart` | App 入口 + 底部导航（场景/日历/成长） |
| `lib/models/growth_value.dart` | 成长维度数据模型 |
| `lib/models/story_event.dart` | 剧情事件数据模型 |
| `lib/data/story_data.dart` | 用户回忆数据（用户自行修改） |
| `lib/screens/home_screen.dart` | 场景主页 |
| `lib/screens/calendar_screen.dart` | 回忆日历 |
| `lib/screens/story_screen.dart` | 剧情对话页 |
| `lib/screens/growth_screen.dart` | 成长值总览 |

## 工作流程

### 每次对话开始时
1. 阅读 `devlog/` 最新日志了解当前进度
2. 阅读 `docs/dev-plan.md` 确认当前阶段
3. 询问用户本次要做什么

### 每次对话结束时
1. 在 `devlog/` 创建当日日志
2. 更新 `docs/dev-plan.md` 勾选完成项
3. 运行 `flutter analyze` 确保零错误

### 每次代码修改前
1. 先读 `docs/tech-spec.md` 确认命名和结构规范
2. 先读 `docs/design-spec.md` 确认颜色和样式
3. 不一次性做太多改动，稳步推进

### 稳定性原则
- 一个功能一个功能做，不并行开发
- 每次改动后运行 `flutter analyze`
- 保持项目随时可运行
- 不引入未验证的第三方依赖
- 用户是编程小白，指令必须详细到每一步

## 用户偏好
- 用户是编程初学者，所有操作给超详细步骤
- 用户想先免费发布（安卓APK + Web PWA），以后可能付费上架App Store
- 用户电脑：七彩虹隐星P16（Windows 11）
- 目标是双人专属使用，不是公开社交平台

## 开发环境
- Flutter SDK：`C:\flutter\`
- 项目路径：`C:\Users\Harper\Desktop\memory_app\`
- 运行命令需加：`export PATH="/c/flutter/bin:$PATH"`
