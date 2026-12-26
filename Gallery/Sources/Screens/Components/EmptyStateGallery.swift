import AtlasDesign
import SwiftUI

struct EmptyStateGallery: View {
    private static let refreshDuration: Duration = .seconds(2)

    @State private var isRefreshing = false

    var body: some View {
        GalleryScreen(.emptyState) {
            GallerySection("With message and action") {
                if isRefreshing {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                } else {
                    ADEmptyState(
                        systemImage: "tray",
                        title: "No messages",
                        message: "New messages will appear here.",
                        action: ADButtonAction("Refresh") { refresh() },
                        secondaryAction: ADButtonAction("Notification settings") {}
                    )
                }
            }
            GallerySection("Title only") {
                ADEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            GallerySection("Custom image") {
                ADEmptyState(title: "All caught up", message: "Nothing left to review.") {
                    ADIcon(systemName: "checkmark.seal.fill", scale: .large, textStyle: .title1, color: \.tint)
                }
            }
        }
    }

    private func refresh() {
        isRefreshing = true
        Task {
            try? await Task.sleep(for: Self.refreshDuration)
            isRefreshing = false
        }
    }
}
