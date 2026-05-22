# 实施计划 — 历史粘贴板

> 状态图例：⬜ 待开始 | 🔄 进行中 | ✅ 已完成

---

## Phase 0 — 项目初始化 ✅

**目标：** 搭好项目骨架，写完所有规范文档，创建空 Xcode 项目

- [x] 创建 `docs/requirements.md`
- [x] 创建 `docs/tech-spec.md`
- [x] 创建 `docs/design-spec.md`
- [x] 创建 `docs/implementation-plan.md`
- [x] 创建 `CLAUDE.md`
- [x] 创建 Xcode 项目并配置 SwiftUI + SwiftData
- [x] 创建基础文件夹结构
- [x] 编译验证通过
- [x] 记录 dev-log

---

## Phase 1 — 数据层 ✅

**目标：** 定义数据模型，SwiftData 容器可用

- [x] 编写 `ClipboardItem.swift` 数据模型
- [x] 在 App 入口注入 SwiftData 容器
- [x] 测试数据写入和读取
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 2 — 剪贴板监控 ✅

**目标：** 后台轮询剪贴板，变化时自动存入数据库

- [x] 编写 `ClipboardMonitor.swift`（Timer 0.5s 轮询）
- [x] 支持文字和图片类型
- [x] 去重逻辑（连续相同内容不重复写入）
- [x] App 启动时自动开始监控
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 3 — 菜单栏 + 主面板骨架 ✅

**目标：** MVVM 架构建立，视图与逻辑分离

- [x] ContentViewModel 实现（排序/过滤/相对时间/操作预留）
- [x] ContentView 接入 ViewModel
- [x] 空状态区分「无数据」和「搜索无结果」
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 4 — 文字卡片列表 ✅

**目标：** 复制的文字内容以卡片形式展示

- [x] 编写 `ClipboardCardView.swift`（圆角卡片 + 阴影 + 淡蓝图标 + 置顶底色）
- [x] List → ScrollView + LazyVStack 卡片式布局
- [x] 时间降序排列（ViewModel 已实现）
- [x] 中文相对时间（ViewModel 已实现）
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 5 — 图片卡片 ✅

**目标：** 复制的图片以缩略图卡片展示

- [x] ClipboardCardView 图片模式（NSImage → 缩略图，maxHeight 120pt）
- [x] 图片存储和读取验证
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 6 — 置顶与删除 ✅

**目标：** 卡片可置顶、删除、点击回写

- [x] 置顶/取消置顶
- [x] 置顶排序 + 视觉差异
- [x] 删除 + 确认
- [x] 点击回写剪贴板
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 7 — 搜索功能 ✅

**目标：** 实时搜索过滤文字内容

- [x] 搜索栏组件
- [x] 实时过滤逻辑
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 8 — 保留期限与清理 ✅

**目标：** 可设置保留天数，过期自动清理

- [x] 底部设置栏（Picker 选择 1/3/5 天）
- [x] 自动清理逻辑（启动 + 每 10 分钟定时）
- [x] 置顶项不清理
- [x] 保留天数持久化到 UserDefaults
- [x] 编译验证
- [x] 记录 dev-log

---

## Phase 9 — 收尾打磨 ✅

**目标：** 应用图标、开机自启、最终测试

- [x] 添加应用图标（primaryBlue 圆角底 + 白色 clipboard.fill）
- [x] 配置 SMAppService 开机自启
- [x] 全流程测试
- [x] 编译验证
- [x] 记录 dev-log
- [x] 项目完成

---

## 变更记录

| 日期 | 变更内容 |
|------|----------|
| 2026-05-22 | 初始创建，Phase 0 完成 |
| 2026-05-22 | Phase 1 完成 — SwiftData 数据模型 + 容器注入 + 读写验证 |
| 2026-05-22 | Phase 2 完成 — ClipboardMonitor 轮询服务 + 去重 + App 启动自启 |
| 2026-05-22 | Phase 3 完成 — ContentViewModel + MVVM 架构 + 中文相对时间 |
| 2026-05-22 | Phase 4 完成 — ClipboardCardView 卡片组件 + ScrollView 布局 |
| 2026-05-22 | Phase 5 完成 — 图片缩略图卡片 + 图文自动切换 |
| 2026-05-22 | Phase 6 完成 — 置顶/取消置顶 + 删除确认 + 点击回写 |
| 2026-05-22 | Phase 7 完成 — 搜索栏 TextField + 实时过滤 + 清除按钮 |
| 2026-05-22 | Phase 8 完成 — 保留天数 Picker + 启动/定时清理 + UserDefaults 持久化 |
| 2026-05-22 | Phase 9 完成 — 应用图标 + SMAppService 开机自启 + 全流程测试 |
