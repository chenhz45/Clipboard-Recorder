import SwiftUI

// MARK: - Design Colors

enum DesignColor {
    static let primaryBlue = Color(red: 0.357, green: 0.624, blue: 0.929)
    static let primaryBlueLight = Color(red: 0.922, green: 0.957, blue: 0.992)
    static let cardBackground = Color.white
    static let secondaryText = Color(red: 0.557, green: 0.557, blue: 0.576)
    static let destructiveRed = Color(red: 1.0, green: 0.231, blue: 0.188)
    static let deleteMuted = Color(red: 0.82, green: 0.40, blue: 0.38)
    static let deleteLight = Color(red: 0.98, green: 0.94, blue: 0.93)
}

// MARK: - Card View

struct ClipboardCardView: View {
    let item: ClipboardItem
    let relativeTime: String
    var isConfirmingDelete: Bool
    var isJustCopied: Bool
    var onPin: () -> Void
    var onDelete: () -> Void
    var onConfirmDelete: () -> Void
    var onCancelDelete: () -> Void
    var onTap: () -> Void
    var isPinned: Bool { item.isPinned }

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            // Type icon
            Image(systemName: isJustCopied ? "checkmark.circle.fill" : (item.type == .text ? "doc.text" : "photo"))
                .font(.system(size: 16))
                .foregroundColor(DesignColor.primaryBlue)
                .frame(width: 24)
                .animation(.spring(response: 0.35, dampingFraction: 0.6), value: isJustCopied)

            // Content
            VStack(alignment: .leading, spacing: 6) {
                if item.type == .image, let data = item.imageData {
                    imageThumbnail(from: data)

                    HStack {
                        if let name = item.imageName {
                            Text(name)
                                .font(.system(size: 11))
                                .foregroundColor(DesignColor.secondaryText)
                                .lineLimit(1)
                                .truncationMode(.middle)
                        }
                        Spacer()
                        Text(relativeTime)
                            .font(.system(size: 11))
                            .foregroundColor(DesignColor.secondaryText)
                    }
                } else {
                    Text(item.textContent ?? "")
                        .font(.system(size: 13))
                        .lineLimit(3)
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Text(relativeTime)
                        .font(.system(size: 11))
                        .foregroundColor(DesignColor.secondaryText)
                }
            }

            // Action buttons
            if isConfirmingDelete {
                HStack(spacing: 4) {
                    Button(action: onCancelDelete) {
                        Text(AppStrings.cancel)
                            .font(.system(size: 11))
                            .foregroundColor(DesignColor.secondaryText)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)

                    Button(action: onConfirmDelete) {
                        Text(AppStrings.confirmDelete)
                            .font(.system(size: 11))
                            .foregroundColor(DesignColor.deleteMuted)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(DesignColor.deleteLight)
                            )
                    }
                    .buttonStyle(.plain)
                }
            } else {
                VStack(spacing: 8) {
                    Button(action: onPin) {
                        Image(systemName: isPinned ? "pin.fill" : "pin")
                            .font(.system(size: 13))
                            .foregroundColor(isPinned ? DesignColor.primaryBlue : DesignColor.secondaryText)
                    }
                    .buttonStyle(.plain)

                    Button(action: onDelete) {
                        Image(systemName: "trash")
                            .font(.system(size: 13))
                            .foregroundColor(DesignColor.secondaryText)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(isPinned ? DesignColor.primaryBlueLight : DesignColor.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.black.opacity(0.06), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.06), radius: 2, y: 1)
        .padding(.horizontal, 12)
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture(perform: onTap)
    }

    // MARK: - Image Thumbnail

    private func imageThumbnail(from data: Data) -> some View {
        Group {
            if let nsImage = NSImage(data: data) {
                Image(nsImage: nsImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity, maxHeight: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            } else {
                HStack {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 13))
                    Text(AppStrings.imageLoadFailed)
                        .font(.system(size: 13))
                }
                .foregroundColor(DesignColor.secondaryText)
            }
        }
    }
}
