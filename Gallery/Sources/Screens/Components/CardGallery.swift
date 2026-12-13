import MoonStyle
import SwiftUI

struct CardGallery: View {
    @Environment(\.msTheme) private var theme

    var body: some View {
        GalleryScreen(.card) {
            ForEach(MSCardVariant.allCases, id: \.self) { variant in
                GallerySection("\(variant)".capitalized) {
                    MSCard(variant: variant) {
                        VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                            MSText("Weekly summary", style: .headline)
                            MSText("12 tasks done, 3 due tomorrow.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            GallerySection("Pressable") {
                Button {} label: {
                    MSCard(variant: .tinted) {
                        HStack {
                            MSText("Press and hold", style: .headline)
                            Spacer()
                            MSIcon(systemName: "chevron.right", textStyle: .footnote, color: \.tertiaryLabel)
                        }
                    }
                }
                .buttonStyle(.msPressable)
            }
        }
    }
}
