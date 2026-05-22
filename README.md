# Clipboard Recorder

macOS 菜单栏剪贴板管理工具 — 自动记录复制过的文字和图片，支持搜索、置顶、回写。

## 适用对象

Mac 用户，经常需要找回之前复制过的内容，不想在窗口之间来回切换。

## 功能

- **自动记录** — 复制文字或图片后自动存入历史，连续相同内容自动去重
- **卡片浏览** — 时间降序排列，文字预览最多 3 行，图片显示缩略图
- **实时搜索** — 输入即过滤，匹配文字内容和图片名
- **置顶** — 重要内容固定在列表顶部，不受自动清理影响
- **点击回写** — 点击卡片将内容重新写入系统剪贴板
- **保留期限** — 可选 1/3/5 天，过期非置顶内容自动清理
- **开机自启** — 注册为登录项，开机自动运行

## 技术栈

| 项目 | 选型 |
|------|------|
| 语言 | Swift 5.9 |
| UI | SwiftUI |
| 数据 | SwiftData |
| 架构 | MVVM |
| 粘贴板 | NSPasteboard (AppKit) |
| 菜单栏 | MenuBarExtra |
| 开机启动 | SMAppService |
| 最低系统 | macOS 14.0 |

## 架构

```
ClipboardManagerApp (MenuBarExtra)
├── Views/          ContentView, ClipboardCardView
├── ViewModels/     ContentViewModel (@Observable)
├── Services/       ClipboardMonitor (NSPasteboard 轮询)
└── Models/         ClipboardItem (@Model, SwiftData)
```

## 安装

从 [Releases](../../releases) 下载 `ClipboardManager-v1.0.zip`，解压后将 `ClipboardManager.app` 拖入 `/Applications` 文件夹。

首次打开请**右键 → 打开**（App 未签名公证）。

## 本地构建

```bash
git clone https://github.com/chenhz45/Clipboard-Recorder.git
cd Clipboard-Recorder
open ClipboardManager/ClipboardManager.xcodeproj
```

Xcode 中 `Product → Run`（`Cmd+R`）。

## 隐私

所有数据存储在本地（`~/Library/Application Support/ClipboardManager/`），不上传网络。

## 许可

MIT License
