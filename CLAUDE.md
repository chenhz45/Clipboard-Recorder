# CLAUDE.md — 历史粘贴板项目

## 项目概述

macOS 菜单栏粘贴板管理工具。SwiftUI + SwiftData 原生应用，自动记录复制内容（文字/图片），支持搜索、置顶、删除、过期清理。

## 文档索引

开始任何工作前，先阅读对应文档：

| 想了解 | 看这个 |
|--------|--------|
| 功能需求和优先级 | [docs/requirements.md](docs/requirements.md) |
| 技术栈、架构、数据模型 | [docs/tech-spec.md](docs/tech-spec.md) |
| 颜色、字体、布局、交互 | [docs/design-spec.md](docs/design-spec.md) |
| 当前进度和任务清单 | [docs/implementation-plan.md](docs/implementation-plan.md) |
| 历史开发记录 | [dev-logs/](dev-logs/) |

## Xcode 项目

项目位于 [ClipboardManager/](ClipboardManager/)。

用 Xcode 打开 `ClipboardManager/ClipboardManager.xcodeproj`，`Cmd+R` 编译运行。

源文件在 `ClipboardManager/Sources/` 下按职责分目录：
- `Models/` — SwiftData 数据模型
- `Services/` — 剪贴板监控等服务
- `ViewModels/` — 视图模型
- `Views/` — SwiftUI 视图

## 工作规范

### 开发节奏
1. **一次只做一个 Phase**，严格按照 [docs/implementation-plan.md](docs/implementation-plan.md) 的划分
2. 每 Phase 完成后必须 **编译通过**（Xcode `Cmd+R` 无报错）
3. 完成一个 Phase 后，更新 `docs/implementation-plan.md` 勾选对应任务
4. 在 `dev-logs/` 创建或更新当日日志（`YYYY-MM-DD.md`）

### 代码风格
- SwiftUI 视图保持简洁，单个 View 不超过 150 行
- 业务逻辑放 ViewModel，不写进 View
- 参考 [docs/design-spec.md](docs/design-spec.md) 中的颜色和尺寸常量
- 图片用 SF Symbols，不引入外部图标库

### 质量要求
- 编译零警告（尽可能处理所有 warning）
- 粘贴板监控不阻塞主线程
- 列表支持 500+ 条记录不卡顿
- 遇到问题先记录到 dev-log，不盲目推进

### 日常流程
1. 打开 [docs/implementation-plan.md](docs/implementation-plan.md) 确认当前 Phase
2. 阅读相关的 spec 文档
3. 实施 Phase 中的任务
4. 编译验证
5. 更新 `docs/implementation-plan.md`
6. 写 dev-log
