import MoonUI
import SwiftUI

struct IconGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.icon) {
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.large) {
                    ForEach(MoonIconSize.allCases, id: \.self) { size in
                        MoonIcon(systemName: "star.fill", size: size, color: \.primary)
                    }
                }
            }
            GallerySection("Colors") {
                HStack(spacing: theme.spacing.large) {
                    MoonIcon(systemName: "heart.fill", color: \.primary)
                    MoonIcon(systemName: "heart.fill", color: \.secondary)
                    MoonIcon(systemName: "heart.fill", color: \.tertiary)
                    MoonIcon(systemName: "heart.fill", color: \.error)
                    MoonIcon(systemName: "heart.fill")
                }
            }
        }
    }
}
