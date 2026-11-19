import MoonUI
import SwiftUI

struct FlowLayoutGallery: View {
    @Environment(\.moonTheme) private var theme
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
        MoonFlowLayout(spacing: spacing) {
            ForEach(tags, id: \.self) { tag in
                MoonText(LocalizedStringKey(tag), style: \.labelLarge, color: \.onSecondaryContainer)
                    .padding(.horizontal, theme.spacing.small)
                    .padding(.vertical, theme.spacing.extraSmall)
                    .moonBackground(\.secondaryContainer)
                    .clipShape(Capsule())
            }
        }
    }
}
