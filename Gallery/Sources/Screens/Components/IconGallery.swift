import MoonStyle
import SwiftUI

struct IconGallery: View {
    @Environment(\.msTheme) private var theme

    var body: some View {
        GalleryScreen(.icon) {
            GallerySection("Scales") {
                HStack(spacing: theme.spacing.large) {
                    MSIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    MSIcon(systemName: "star.fill", color: \.tint)
                    MSIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
            }
            GallerySection("Follows text style") {
                HStack(alignment: .firstTextBaseline, spacing: theme.spacing.large) {
                    MSIcon(systemName: "bell.fill", textStyle: .caption1, color: \.tint)
                    MSIcon(systemName: "bell.fill", textStyle: .body, color: \.tint)
                    MSIcon(systemName: "bell.fill", textStyle: .title2, color: \.tint)
                    MSIcon(systemName: "bell.fill", textStyle: .largeTitle, color: \.tint)
                }
            }
            GallerySection("Colors") {
                HStack(spacing: theme.spacing.large) {
                    MSIcon(systemName: "heart.fill")
                    MSIcon(systemName: "heart.fill", color: \.tint)
                    MSIcon(systemName: "heart.fill", color: \.success)
                    MSIcon(systemName: "heart.fill", color: \.warning)
                    MSIcon(systemName: "heart.fill", color: \.destructive)
                    MSIcon(systemName: "heart.fill", color: \.info)
                }
            }
        }
    }
}
