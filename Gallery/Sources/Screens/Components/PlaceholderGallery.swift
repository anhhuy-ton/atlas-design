import AtlasDesign
import SwiftUI

struct PlaceholderGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var isLoading = true

    var body: some View {
        GalleryScreen(.placeholder) {
            GallerySection("Loading card") {
                ADCard {
                    VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                        ADText("Weekly summary", style: .headline)
                        ADText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                    }
                }
                .adPlaceholder(isActive: isLoading)
            }
            GallerySection("Toggle") {
                Toggle("Loading", isOn: $isLoading)
            }
        }
    }
}
