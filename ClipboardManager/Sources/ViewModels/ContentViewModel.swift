import Foundation
import SwiftUI
import SwiftData
import AppKit

@Observable
final class ContentViewModel {
    var searchQuery = ""

    var retentionDays: Int = {
        let saved = UserDefaults.standard.integer(forKey: "retentionDays")
        return saved > 0 ? saved : 3
    }() {
        didSet {
            UserDefaults.standard.set(retentionDays, forKey: "retentionDays")
        }
    }

    // MARK: - Computed

    func displayedItems(from items: [ClipboardItem]) -> [ClipboardItem] {
        var result = items

        // Pin-first, then time-descending within each group
        result.sort { a, b in
            if a.isPinned != b.isPinned { return a.isPinned }
            return a.timestamp > b.timestamp
        }

        // Search filter — matches text content and image names
        if !searchQuery.isEmpty {
            result = result.filter { item in
                (item.textContent?.localizedCaseInsensitiveContains(searchQuery) ?? false) ||
                (item.imageName?.localizedCaseInsensitiveContains(searchQuery) ?? false)
            }
        }

        return result
    }

    func relativeTimeString(for date: Date) -> String {
        let interval = Date().timeIntervalSince(date)
        switch interval {
        case ..<60:
            return AppStrings.justNow
        case ..<3600:
            return AppStrings.minutesAgo(Int(interval / 60))
        case ..<86400:
            return AppStrings.hoursAgo(Int(interval / 3600))
        case ..<172800:
            return AppStrings.yesterday
        default:
            return AppStrings.daysAgo(Int(interval / 86400))
        }
    }

    // MARK: - Actions (wired in later phases)

    func togglePin(_ item: ClipboardItem, in context: ModelContext) {
        item.isPinned.toggle()
        try? context.save()
    }

    func delete(_ item: ClipboardItem, from context: ModelContext) {
        context.delete(item)
        try? context.save()
    }

    func copyToPasteboard(_ item: ClipboardItem) {
        let pb = NSPasteboard.general
        pb.clearContents()
        switch item.type {
        case .text:
            if let text = item.textContent {
                pb.setString(text, forType: .string)
            }
        case .image:
            if let data = item.imageData {
                pb.setData(data, forType: .tiff)
            }
        }
        ClipboardMonitor.shared?.notifyDidWrite()
    }

    func cleanupExpired(in context: ModelContext) {
        let cutoff = Date().addingTimeInterval(-Double(retentionDays) * 86400)
        let fetchDescriptor = FetchDescriptor<ClipboardItem>()
        guard let allItems = try? context.fetch(fetchDescriptor) else { return }
        for item in allItems where !item.isPinned && item.timestamp < cutoff {
            context.delete(item)
        }
        try? context.save()
    }
}
