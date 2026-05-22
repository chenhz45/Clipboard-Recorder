# Clipboard Recorder

A macOS menu bar clipboard manager — automatically records text and images you copy, with search, pin, and paste-back support.

## Who is this for

Mac users who frequently need to find previously copied content without switching between windows.

## Features

- **Auto-capture** — Automatically saves copied text and images; skips consecutive duplicates
- **Card layout** — Time-descending list; text preview up to 3 lines, image thumbnails with aspect ratio
- **Real-time search** — Filters as you type, matches text content and image names
- **Pin** — Keep important items at the top; pinned items are exempt from auto-cleanup
- **Paste-back** — Click a card to copy its content back to the system clipboard
- **Retention** — Choose 1/3/5 days; non-pinned items expire and auto-clean on schedule
- **Launch at login** — Registers as a login item via SMAppService

## Tech Stack

| Layer | Technology |
|------|------|
| Language | Swift 5.9 |
| UI | SwiftUI |
| Persistence | SwiftData |
| Architecture | MVVM |
| Clipboard | NSPasteboard (AppKit) |
| Menu bar | MenuBarExtra |
| Login item | SMAppService |
| Minimum OS | macOS 14.0 |

## Architecture

```
ClipboardManagerApp (MenuBarExtra)
├── Views/          ContentView, ClipboardCardView
├── ViewModels/     ContentViewModel (@Observable)
├── Services/       ClipboardMonitor (polls NSPasteboard every 0.5s)
└── Models/         ClipboardItem (@Model, SwiftData)
```

## Installation

Download `ClipboardManager-v1.0.zip` from [Releases](../../releases), unzip, and drag `ClipboardManager.app` into `/Applications`.

First launch: **right-click → Open** (app is not notarized).

## Build from Source

```bash
git clone https://github.com/chenhz45/Clipboard-Recorder.git
cd Clipboard-Recorder
open ClipboardManager/ClipboardManager.xcodeproj
```

In Xcode: `Product → Run` (`Cmd+R`).

## Privacy

All data is stored locally (`~/Library/Application Support/ClipboardManager/`). No network access.

## License

MIT
