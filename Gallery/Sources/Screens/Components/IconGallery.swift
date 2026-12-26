import AtlasDesign
import SwiftUI

struct IconGallery: View {
    @Environment(\.adTheme) private var theme

    var body: some View {
        GalleryScreen(.icon) {
            GallerySection("Scales") {
                HStack(spacing: theme.spacing.large) {
                    ADIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    ADIcon(systemName: "star.fill", color: \.tint)
                    ADIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
            }
            GallerySection("Follows text style") {
                HStack(alignment: .firstTextBaseline, spacing: theme.spacing.large) {
                    ADIcon(systemName: "bell.fill", textStyle: .caption1, color: \.tint)
                    ADIcon(systemName: "bell.fill", textStyle: .body, color: \.tint)
                    ADIcon(systemName: "bell.fill", textStyle: .title2, color: \.tint)
                    ADIcon(systemName: "bell.fill", textStyle: .largeTitle, color: \.tint)
                }
            }
            GallerySection("Colors") {
                HStack(spacing: theme.spacing.large) {
                    ADIcon(systemName: "heart.fill")
                    ADIcon(systemName: "heart.fill", color: \.tint)
                    ADIcon(systemName: "heart.fill", color: \.success)
                    ADIcon(systemName: "heart.fill", color: \.warning)
                    ADIcon(systemName: "heart.fill", color: \.destructive)
                    ADIcon(systemName: "heart.fill", color: \.info)
                }
            }
        }
    }
}
