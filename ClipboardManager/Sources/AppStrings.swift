import Foundation

enum AppStrings {
    private static var isChinese: Bool {
        Locale.preferredLanguages.first?.hasPrefix("zh") ?? false
    }

    // MARK: - Search & Content

    static var searchPlaceholder: String { isChinese ? "搜索复制历史..." : "Search clipboard history..." }
    static var emptyTitle: String { isChinese ? "暂无复制历史" : "No clipboard history" }
    static var emptySubtitle: String { isChinese ? "复制文字或图片后会自动出现在这里" : "Copied text or images will appear here" }
    static var noResults: String { isChinese ? "无匹配结果" : "No matching results" }

    // MARK: - Bottom Bar

    static var retainLabel: String { isChinese ? "保留:" : "Retain:" }
    static func retainDays(_ n: Int) -> String { isChinese ? "\(n)天" : "\(n)d" }
    static func totalCount(_ n: Int) -> String { isChinese ? "共 \(n) 条" : "\(n) items" }

    // MARK: - Card Actions

    static var cancel: String { isChinese ? "取消" : "Cancel" }
    static var confirmDelete: String { isChinese ? "确认删除" : "Delete" }
    static var imageLoadFailed: String { isChinese ? "无法显示图片" : "Cannot display image" }

    // MARK: - Relative Time

    static var justNow: String { isChinese ? "刚刚" : "just now" }
    static func minutesAgo(_ n: Int) -> String { isChinese ? "\(n) 分钟前" : "\(n) min ago" }
    static func hoursAgo(_ n: Int) -> String { isChinese ? "\(n) 小时前" : "\(n) hr ago" }
    static var yesterday: String { isChinese ? "昨天" : "Yesterday" }
    static func daysAgo(_ n: Int) -> String { isChinese ? "\(n) 天前" : "\(n) days ago" }

    // MARK: - Welcome

    static var welcomeTitle: String { isChinese ? "运行成功" : "App is running" }
    static var welcomeMessage: String { isChinese ? "请在状态栏找寻图标" : "Look for the icon in the status bar" }

    // MARK: - Clipboard Monitor

    static func imageName(_ time: String) -> String {
        isChinese ? "图片 \(time)" : "Image \(time)"
    }
}
