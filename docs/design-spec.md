# 设计规范 — 历史粘贴板

## 色彩系统

| 用途 | 色值 | 名称 |
|------|------|------|
| 主色调 | `#5B9FED` | primaryBlue |
| 主色调浅色 | `#EBF3FD` | primaryBlueLight |
| 主色调深色 (hover) | `#4A8EDC` | primaryBlueDark |
| 置顶卡片背景 | `#EDF4FD` | pinnedBackground |
| 面板背景 | `#F5F6F8` | panelBackground |
| 卡片背景 | `#FFFFFF` | cardBackground |
| 卡片阴影 | `#000000` 8% | cardShadow |
| 主要文字 | `#1A1A1A` | primaryText |
| 次要文字（时间戳） | `#8E8E93` | secondaryText |
| 搜索栏背景 | `#EBECEE` | searchBackground |
| 删除按钮 | `#FF3B30` | destructiveRed |
| 分隔线 | `#E5E5EA` | separator |

## 字体

| 用途 | 字体 | 大小 | 字重 |
|------|------|------|------|
| 卡片标题/预览 | SF Pro | 13pt | Regular |
| 时间戳 | SF Pro | 11pt | Regular |
| 搜索栏文字 | SF Pro | 13pt | Regular |
| 设置标签 | SF Pro | 11pt | Medium |
| 按钮图标 | SF Symbols | 14pt | — |

## 尺寸与间距

| 元素 | 尺寸 |
|------|------|
| 弹出窗口 | 宽 360pt，高 520pt |
| 搜索栏高度 | 36pt |
| 卡片内边距 | 12pt horizontal, 10pt vertical |
| 卡片间距 | 8pt |
| 卡片圆角 | 10pt |
| 图片缩略图最大高度 | 120pt |
| 按钮区域 | 24pt × 24pt 点击区域 |
| 底部设置栏高度 | 36pt |
| 列表水平内边距 | 12pt |

## 组件规范

### 搜索栏
- 圆角搜索框（cornerRadius: 8）
- 左侧放大镜图标，灰色
- placeholder: "搜索复制历史..."
- 右侧清除按钮（输入时显示）

### 文字卡片
- 白底 + 轻微阴影（y: 1, radius: 3）
- 左侧文字预览（最多 3 行，lineLimit: 3）
- 右下角相对时间
- 右上角操作按钮（hover 时显示或不透明）
- 置顶状态：淡蓝色背景 + 图钉图标变为主色调

### 图片卡片
- 白底 + 阴影（同上）
- 左侧缩略图（maxHeight: 120, scaledToFit）
- 右下角时间
- 右上角操作按钮

### 设置栏
- 面板底部固定
- 左侧：Picker 选择保留天数
- 右侧：总条数统计

## 交互规范

| 操作 | 反馈 |
|------|------|
| 点击菜单栏图标 | 弹出/收起面板 |
| 点击卡片 | 内容回写粘贴板 + 短暂振动或高亮 |
| 点击置顶按钮 | 立即切换置顶状态 + 卡片移动到顶部 |
| 点击删除按钮 | 弹出确认对话框 → 删除后卡片移除 |
| 输入搜索 | 实时过滤，200ms 防抖 |
| 面板外点击 | 自动关闭面板 |
| 切换保留天数 | 立即生效，保存到 UserDefaults |
