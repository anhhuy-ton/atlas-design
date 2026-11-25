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
                            MoonText("Weekly summary", style: .headline)
                            MoonText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            GallerySection("Pressable") {
                Button {} label: {
                    MoonCard(variant: .tinted) {
                        HStack {
                            MoonText("Press and hold", style: .headline)
                            Spacer()
                            MoonIcon(systemName: "chevron.right", textStyle: .footnote, color: \.tertiaryLabel)
                        }
                    }
                }
                .buttonStyle(.moonPressable)
            }
        }
    }
}
