import MoonUI
import SwiftUI

struct IconGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.icon) {
            GallerySection("Scales") {
                HStack(spacing: theme.spacing.large) {
                    MoonIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    MoonIcon(systemName: "star.fill", color: \.tint)
                    MoonIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
            }
            GallerySection("Follows text style") {
                HStack(alignment: .firstTextBaseline, spacing: theme.spacing.large) {
                    MoonIcon(systemName: "bell.fill", textStyle: .caption1, color: \.tint)
                    MoonIcon(systemName: "bell.fill", textStyle: .body, color: \.tint)
                    MoonIcon(systemName: "bell.fill", textStyle: .title2, color: \.tint)
                    MoonIcon(systemName: "bell.fill", textStyle: .largeTitle, color: \.tint)
                }
            }
            GallerySection("Colors") {
                HStack(spacing: theme.spacing.large) {
                    MoonIcon(systemName: "heart.fill")
                    MoonIcon(systemName: "heart.fill", color: \.tint)
                    MoonIcon(systemName: "heart.fill", color: \.success)
                    MoonIcon(systemName: "heart.fill", color: \.warning)
                    MoonIcon(systemName: "heart.fill", color: \.destructive)
                    MoonIcon(systemName: "heart.fill", color: \.info)
                }
            }
        }
    }
}
