import MoonStyle
import SwiftUI

struct FlowLayoutGallery: View {
    @Environment(\.msTheme) private var theme
    private let tags = ["Swift", "SwiftUI", "Combine", "Concurrency", "Layout", "Accessibility", "Dark Mode", "Dynamic Type"]

    var body: some View {
        GalleryScreen(.flowLayout) {
            GallerySection("Small spacing") {
                tagRow(spacing: theme.spacing.small)
            }
            GallerySection("Medium spacing") {
                tagRow(spacing: theme.spacing.medium)
            }
        }
    }

    private func tagRow(spacing: CGFloat) -> some View {
        MSFlowLayout(spacing: spacing) {
            ForEach(tags, id: \.self) { tag in
                MSBadge(LocalizedStringKey(tag), tone: .tint)
            }
        }
    }
}
