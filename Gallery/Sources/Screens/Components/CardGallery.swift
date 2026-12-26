import AtlasDesign
import SwiftUI

struct CardGallery: View {
    @Environment(\.adTheme) private var theme

    var body: some View {
        GalleryScreen(.card) {
            ForEach(ADCardVariant.allCases, id: \.self) { variant in
                GallerySection("\(variant)".capitalized) {
                    ADCard(variant: variant) {
                        VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                            ADText("Weekly summary", style: .headline)
                            ADText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            GallerySection("Pressable") {
                Button {} label: {
                    ADCard(variant: .tinted) {
                        HStack {
                            ADText("Press and hold", style: .headline)
                            Spacer()
                            ADIcon(systemName: "chevron.right", textStyle: .footnote, color: \.tertiaryLabel)
                        }
                    }
                }
                .buttonStyle(.adPressable)
            }
        }
    }
}
