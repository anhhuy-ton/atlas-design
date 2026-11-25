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
                            MoonText("Card title", style: .headline)
                            MoonText("Supporting text that explains the card content.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            GallerySection("Pressable") {
                Button {} label: {
                    MoonCard(variant: .outlined) {
                        MoonText("Press and hold", style: .headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .buttonStyle(.moonPressable)
            }
        }
    }
}
