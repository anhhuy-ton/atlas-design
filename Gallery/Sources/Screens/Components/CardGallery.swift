import MoonUI
import SwiftUI

struct CardGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.card) {
            ForEach(MoonCardVariant.allCases, id: \.self) { variant in
                GallerySection("\(variant)".capitalized) {
                    MoonCard(variant: variant) {
                        VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                            MoonText("Card title", style: \.titleMedium)
                            MoonText("Supporting text that explains the card content.", style: \.bodyMedium, color: \.onSurfaceVariant)
                        }
                    }
                }
            }
            GallerySection("Pressable") {
                Button {} label: {
                    MoonCard(variant: .outlined) {
                        MoonText("Press and hold", style: \.titleMedium)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .buttonStyle(.moonPressable)
            }
        }
    }
}
