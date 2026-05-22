import Foundation
import AppKit
import SwiftData
import UniformTypeIdentifiers

final class ClipboardMonitor {
    static weak var shared: ClipboardMonitor?

    private var timer: Timer?
    private var lastChangeCount: Int = 0
    private var lastTextContent: String?
    private var lastImageData: Data?
    private weak var modelContext: ModelContext?

    var isRunning: Bool { timer != nil }

    func start(context: ModelContext) {
        guard !isRunning else { return }
        Self.shared = self
        modelContext = context
        lastChangeCount = NSPasteboard.general.changeCount
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.checkPasteboard()
        }
    }

    func notifyDidWrite() {
        lastChangeCount = NSPasteboard.general.changeCount
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }

    // MARK: - Private

    private func checkPasteboard() {
        let pb = NSPasteboard.general
        guard pb.changeCount != lastChangeCount else { return }
        lastChangeCount = pb.changeCount

        // 1. Finder file copy — check for image file URLs, read from disk
        if let urls = pb.readObjects(forClasses: [NSURL.self]) as? [URL],
           let imageURL = urls.first(where: { isImageExtension($0.pathExtension) }),
           let data = try? Data(contentsOf: imageURL) {
            guard data != lastImageData else { return }
            lastImageData = data
            lastTextContent = nil
            print("ClipboardMonitor: loaded image from file (\(data.count) bytes) — \(imageURL.lastPathComponent)")
            saveItem(type: .image, imageData: data, imageName: imageURL.lastPathComponent)
            return
        }

        // 2. Direct image on pasteboard (screenshot, browser, Preview)
        if let images = pb.readObjects(forClasses: [NSImage.self]) as? [NSImage],
           let nsImage = images.first,
           let tiffData = nsImage.tiffRepresentation {
            guard tiffData != lastImageData else { return }
            lastImageData = tiffData
            lastTextContent = nil
            let name = AppStrings.imageName(formattedNow())
            print("ClipboardMonitor: captured image from pasteboard (\(tiffData.count) bytes)")
            saveItem(type: .image, imageData: tiffData, imageName: name)
            return
        }

        // 3. Text
        if let text = pb.string(forType: .string), !text.isEmpty {
            guard text != lastTextContent else { return }
            lastTextContent = text
            lastImageData = nil
            print("ClipboardMonitor: captured text (\(text.count) chars)")
            saveItem(type: .text, textContent: text)
        }
    }

    private func isImageExtension(_ ext: String) -> Bool {
        let lower = ext.lowercased()
        return ["png", "jpg", "jpeg", "gif", "bmp", "tiff", "tif", "heic", "webp", "heif"].contains(lower)
    }

    private func saveItem(
        type: ItemType,
        textContent: String? = nil,
        imageData: Data? = nil,
        imageName: String? = nil
    ) {
        guard let context = modelContext else { return }
        let item = ClipboardItem(
            type: type,
            textContent: textContent,
            imageData: imageData,
            imageName: imageName
        )
        context.insert(item)
        do {
            try context.save()
            print("ClipboardMonitor: saved type=\(type == .image ? "image" : "text")")
        } catch {
            print("ClipboardMonitor: save failed - \(error)")
        }
    }

    private func formattedNow() -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd HH:mm"
        return f.string(from: Date())
    }
}
