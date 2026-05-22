import SwiftUI
import SwiftData
import ServiceManagement

@main
struct ClipboardManagerApp: App {
    let modelContainer: ModelContainer
    private let monitor = ClipboardMonitor()

    init() {
        do {
            modelContainer = try ModelContainer(for: ClipboardItem.self)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
        monitor.start(context: modelContainer.mainContext)
        runCleanup()
        startCleanupTimer()
        registerLoginItem()
    }

    private func registerLoginItem() {
        do {
            try SMAppService.mainApp.register()
        } catch {
            print("SMAppService register failed: \(error)")
        }
    }

    // MARK: - Cleanup

    private func startCleanupTimer() {
        let container = modelContainer
        Timer.scheduledTimer(withTimeInterval: 600, repeats: true) { _ in
            let retentionDays = UserDefaults.standard.integer(forKey: "retentionDays")
            let days = retentionDays > 0 ? retentionDays : 3
            let cutoff = Date().addingTimeInterval(-Double(days) * 86400)
            let context = container.mainContext
            guard let allItems = try? context.fetch(FetchDescriptor<ClipboardItem>()) else { return }
            for item in allItems where !item.isPinned && item.timestamp < cutoff {
                context.delete(item)
            }
            try? context.save()
        }
    }

    private func runCleanup() {
        let retentionDays = UserDefaults.standard.integer(forKey: "retentionDays")
        let days = retentionDays > 0 ? retentionDays : 3
        let cutoff = Date().addingTimeInterval(-Double(days) * 86400)
        guard let allItems = try? modelContainer.mainContext.fetch(FetchDescriptor<ClipboardItem>()) else { return }
        for item in allItems where !item.isPinned && item.timestamp < cutoff {
            modelContainer.mainContext.delete(item)
        }
        try? modelContainer.mainContext.save()
    }

    var body: some Scene {
        MenuBarExtra("Clipboard", systemImage: "clipboard") {
            ContentView()
                .modelContext(modelContainer.mainContext)
                .frame(minWidth: 340, idealWidth: 360, maxWidth: 380,
                       minHeight: 400, idealHeight: 520, maxHeight: 600)
        }
        .menuBarExtraStyle(.window)
    }
}
