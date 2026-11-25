import MoonUI
import SwiftUI

struct IconGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.icon) {
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.large) {
                    ForEach(MoonIconSize.allCases, id: \.self) { size in
                        MoonIcon(systemName: "star.fill", size: size, color: \.tint)
                    }
                }
            }
            GallerySection("Colors") {
                HStack(spacing: theme.spacing.large) {
                    MoonIcon(systemName: "heart.fill", color: \.tint)
                    MoonIcon(systemName: "heart.fill", color: \.info)
                    MoonIcon(systemName: "heart.fill", color: \.warning)
                    MoonIcon(systemName: "heart.fill", color: \.destructive)
                    MoonIcon(systemName: "heart.fill")
                }
            }
        }
    }
}
