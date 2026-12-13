import MoonStyle
import SwiftUI

struct PlaceholderGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var isLoading = true

    var body: some View {
        GalleryScreen(.placeholder) {
            GallerySection("Loading card") {
                MSCard {
                    VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                        MSText("Weekly summary", style: .headline)
                        MSText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                    }
                }
                .msPlaceholder(isActive: isLoading)
            }
            GallerySection("Toggle") {
                Toggle("Loading", isOn: $isLoading)
            }
        }
    }
}
