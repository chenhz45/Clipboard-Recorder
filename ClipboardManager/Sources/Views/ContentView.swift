import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \ClipboardItem.timestamp, order: .reverse) private var items: [ClipboardItem]
    @State private var vm = ContentViewModel()
    @State private var confirmingDeleteID: UUID?
    @State private var copiedItemID: UUID?

    private var displayedItems: [ClipboardItem] {
        vm.displayedItems(from: items)
    }

    var body: some View {
        VStack(spacing: 0) {
            // Search bar
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)
                    .font(.system(size: 13))

                TextField(AppStrings.searchPlaceholder, text: $vm.searchQuery)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))

                if !vm.searchQuery.isEmpty {
                    Button(action: { vm.searchQuery = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(.windowBackgroundColor))
            )
            .padding(.horizontal, 10)
            .padding(.vertical, 6)

            Divider()

            // Clipboard list
            if displayedItems.isEmpty {
                Spacer()
                VStack(spacing: 12) {
                    Image(systemName: "clipboard")
                        .font(.system(size: 32))
                        .foregroundColor(.secondary)
                    if items.isEmpty {
                        Text(AppStrings.emptyTitle)
                            .font(.body)
                            .foregroundColor(.secondary)
                        Text(AppStrings.emptySubtitle)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    } else {
                        Text(AppStrings.noResults)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                }
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(displayedItems) { item in
                            ClipboardCardView(
                                item: item,
                                relativeTime: vm.relativeTimeString(for: item.timestamp),
                                isConfirmingDelete: confirmingDeleteID == item.id,
                                isJustCopied: copiedItemID == item.id,
                                onPin: { vm.togglePin(item, in: modelContext) },
                                onDelete: { confirmingDeleteID = item.id },
                                onConfirmDelete: {
                                    vm.delete(item, from: modelContext)
                                    confirmingDeleteID = nil
                                },
                                onCancelDelete: { confirmingDeleteID = nil },
                                onTap: {
                                    vm.copyToPasteboard(item)
                                    copiedItemID = item.id
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                                        copiedItemID = nil
                                    }
                                }
                            )
                        }
                    }
                    .padding(.vertical, 8)
                }
            }

            Divider()

            // Bottom bar
            HStack {
                Text(AppStrings.retainLabel)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Picker("", selection: $vm.retentionDays) {
                    Text(AppStrings.retainDays(1)).tag(1)
                    Text(AppStrings.retainDays(3)).tag(3)
                    Text(AppStrings.retainDays(5)).tag(5)
                }
                .pickerStyle(.segmented)
                .frame(width: 130)
                Spacer()
                Text(AppStrings.totalCount(items.count))
                    .font(.caption)
                    .foregroundColor(.secondary)

                Button(action: { NSApplication.shared.terminate(nil) }) {
                    Image(systemName: "power")
                        .font(.system(size: 11))
                        .foregroundColor(DesignColor.secondaryText)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.windowBackgroundColor))
        }
    }
}

#Preview {
    ContentView()
        .frame(width: 360, height: 520)
        .modelContainer(for: ClipboardItem.self, inMemory: true)
}
