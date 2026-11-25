import MoonUI
import SwiftUI

struct PlaceholderGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var isLoading = true

    var body: some View {
        GalleryScreen(.placeholder) {
            GallerySection("Loading card") {
                MoonCard {
                    VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                        MoonText("Weekly summary", style: .headline)
                        MoonText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                    }
                }
                .moonPlaceholder(isActive: isLoading)
            }
            GallerySection("Toggle") {
                Toggle("Loading", isOn: $isLoading)
            }
        }
    }
}
