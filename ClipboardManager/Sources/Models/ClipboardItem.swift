import Foundation
import SwiftData

@Model
final class ClipboardItem {
    var id: UUID
    var type: ItemType
    var textContent: String?
    var imageData: Data?
    var imageName: String?
    var timestamp: Date
    var isPinned: Bool

    init(
        id: UUID = UUID(),
        type: ItemType,
        textContent: String? = nil,
        imageData: Data? = nil,
        imageName: String? = nil,
        timestamp: Date = Date(),
        isPinned: Bool = false
    ) {
        self.id = id
        self.type = type
        self.textContent = textContent
        self.imageData = imageData
        self.imageName = imageName
        self.timestamp = timestamp
        self.isPinned = isPinned
    }
}

enum ItemType: Int, Codable {
    case text = 0
    case image = 1
}
