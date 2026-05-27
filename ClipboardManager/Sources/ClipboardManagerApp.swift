import SwiftUI
import SwiftData
import ServiceManagement
import AppKit

// MARK: - Welcome View

struct WelcomeView: View {
    let dismiss: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 40))
                .foregroundColor(.green)

            VStack(spacing: 6) {
                Text(AppStrings.welcomeTitle)
                    .font(.system(size: 16, weight: .semibold))
                Text(AppStrings.welcomeMessage)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            Button(action: dismiss) {
                Text(isChinese ? "知道了" : "Got it")
                    .font(.system(size: 13, weight: .medium))
                    .frame(width: 80, height: 28)
            }
            .buttonStyle(.borderedProminent)
            .keyboardShortcut(.return)
        }
        .padding(.vertical, 28)
        .padding(.horizontal, 44)
        .fixedSize()
    }

    private var isChinese: Bool {
        Locale.preferredLanguages.first?.hasPrefix("zh") ?? false
    }
}

// MARK: - App Delegate

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var welcomeWindow: NSWindow?

    func applicationDidFinishLaunching(_ notification: Notification) {
        showWelcomePopup()
    }

    private func showWelcomePopup() {
        let view = WelcomeView { [weak self] in
            self?.welcomeWindow?.close()
            self?.welcomeWindow = nil
        }

        let hosting = NSHostingView(rootView: view)
        hosting.frame.size = hosting.fittingSize

        let window = NSPanel(
            contentRect: NSRect(origin: .zero, size: hosting.fittingSize),
            styleMask: [.titled, .fullSizeContentView, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        window.contentView = hosting
        window.isMovableByWindowBackground = true
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .hidden
        window.level = .floating
        window.isReleasedWhenClosed = false
        window.center()
        window.makeKeyAndOrderFront(nil)

        self.welcomeWindow = window
    }
}

// MARK: - App

@main
struct ClipboardManagerApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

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
