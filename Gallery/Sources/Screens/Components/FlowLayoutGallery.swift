import AtlasDesign
import SwiftUI

struct FlowLayoutGallery: View {
    @Environment(\.adTheme) private var theme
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
        ADFlowLayout(spacing: spacing) {
            ForEach(tags, id: \.self) { tag in
                ADBadge(LocalizedStringKey(tag), tone: .tint)
            }
        }
    }
}
