# 技术规格 — 历史粘贴板

## 技术选型

| 项目 | 选型 | 理由 |
|------|------|------|
| 开发语言 | Swift 5.9+ | macOS 原生开发唯一推荐语言 |
| UI 框架 | SwiftUI | 声明式 UI，代码简洁，Apple 主推 |
| 数据持久化 | SwiftData | 基于 Core Data 的现代封装，代码量极少 |
| 菜单栏 | MenuBarExtra (.window 样式) | macOS 14+ 原生 API，一行代码实现菜单栏图标 |
| 粘贴板 | NSPasteboard (AppKit) | 读取系统粘贴板的唯一官方 API |
| 开机启动 | SMAppService | macOS 13+ 官方 API，无需 Helper App |
| 最低系统 | macOS 14.0 | 与用户当前系统一致，MenuBarExtra(.window) 需要 14+ |
| 架构模式 | MVVM | SwiftUI 官方推荐模式 |

## 架构图

```
┌─────────────────────────────────────────────────┐
│                  ClipboardManagerApp             │
│  @main App: MenuBarExtra(.window) + SwiftData    │
├─────────────────────────────────────────────────┤
│                    Views Layer                    │
│  ContentView → CardView, SearchBar, SettingsRow  │
├─────────────────────────────────────────────────┤
│                  ViewModel Layer                  │
│  ContentViewModel: @Observable                    │
│  - filteredItems, searchQuery, retentionDays      │
│  - pin(), delete(), copyBack(), cleanup()         │
├─────────────────────────────────────────────────┤
│                  Service Layer                    │
│  ClipboardMonitor: Timer-based poller             │
│  - Polls NSPasteboard.general every 0.5s          │
│  - Detects text/string, image/tiff data           │
│  - Dedup: compares with last changeCount          │
├─────────────────────────────────────────────────┤
│                  Model Layer                      │
│  ClipboardItem: @Model (SwiftData)                │
│  - id, type, textContent?, imageData?             │
│  - timestamp, isPinned                           │
└─────────────────────────────────────────────────┘
```

## 数据模型

```swift
@Model
final class ClipboardItem {
    var id: UUID
    var type: ItemType       // .text 或 .image
    var textContent: String?  // type == .text 时有值
    var imageData: Data?      // type == .image 时有值
    var timestamp: Date
    var isPinned: Bool

    enum ItemType: Int, Codable {
        case text = 0
        case image = 1
    }
}
```

- `imageData` 存储为 `Data`，SwiftData 对 >1MB 的 blob 自动启用外部存储（写入独立文件）
- `ItemType` 用 `Int` 枚举以兼容 SwiftData

## 关键 API

### NSPasteboard 读取

```swift
let pb = NSPasteboard.general

// 文字
if let str = pb.string(forType: .string) { ... }

// 图片
if let imgData = pb.data(forType: .tiff) { ... }
if let imgData = pb.data(forType: .png) { ... }
```

### MenuBarExtra 配置

```swift
MenuBarExtra("Clipboard", systemImage: "clipboard") {
    ContentView()
}
.menuBarExtraStyle(.window)
```

`.window` 样式将内容渲染为弹出面板而非下拉菜单。

### SMAppService 注册登录项

```swift
try SMAppService.mainApp.register()
```

## 存储位置

- SwiftData 数据库：`~/Library/Application Support/ClipboardManager/`
- 图片外存文件：同上（由 Core Data 自动管理）
- 用户偏好（保留天数）：`@AppStorage` → UserDefaults

## 轮询策略

- 间隔：**0.5 秒**（高频但不影响性能，仅读取 changeCount）
- 检测到 changeCount 变化 → 读取内容 → 比对上次内容去重 → 写入 SwiftData
- 使用 `Timer.scheduledTimer` 在后台线程运行
