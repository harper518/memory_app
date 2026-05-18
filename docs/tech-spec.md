# 技术规范

## 技术栈

| 层 | 选型 | 原因 |
|----|------|------|
| 前端框架 | Flutter 3.38+ | 一套代码 → Android + iOS + Web |
| 语言 | Dart 3.10+ | Flutter 原生语言 |
| 状态管理 | setState（初期） → Riverpod（进阶）| 简单起步，按需升级 |
| 本地存储 | SharedPreferences | 键值对存储，轻量 |
| 后端 | Supabase（免费版）| 数据库 + 认证 + 存储，免费额度够用 |
| 认证 | Supabase Auth | 邮箱/手机登录 |
| 存储 | Supabase Storage | 照片上传 |
| 实时联机 | Supabase Realtime | WebSocket 推送 |

## 项目结构

```
memory_app/
├── lib/
│   ├── main.dart              # 入口 + 路由
│   ├── models/                # 数据模型
│   │   ├── growth_value.dart
│   │   └── story_event.dart
│   ├── data/                  # 数据层
│   │   └── story_data.dart    # 剧情数据（用户自定义）
│   ├── screens/               # 页面
│   │   ├── home_screen.dart
│   │   ├── calendar_screen.dart
│   │   ├── story_screen.dart
│   │   └── growth_screen.dart
│   ├── widgets/               # 复用组件
│   └── services/              # 后端服务（后续加入）
├── docs/                      # 项目文档
├── devlog/                    # 开发日志
├── CLAUDE.md                  # AI 助手指引
└── pubspec.yaml               # 依赖配置
```

## 命名规范

- 文件名：snake_case（`home_screen.dart`）
- 类名：PascalCase（`HomeScreen`）
- 变量/函数：camelCase（`applyGrowth`）
- 常量：camelCase 或 UPPER_CASE
- 颜色：`const Color(0xFFE7547A)` 格式

## 安全规范

- 不在代码中硬编码密钥
- 使用 Supabase Row Level Security 保护数据
- 照片上传前压缩（最大 2MB）
- 用户只能访问自己房间的数据

## 构建命令

```bash
# 开发运行
flutter run

# 构建安卓 APK
flutter build apk --release

# 构建 Web
flutter build web --release

# 代码检查
flutter analyze

# 格式化
flutter format lib/
```
