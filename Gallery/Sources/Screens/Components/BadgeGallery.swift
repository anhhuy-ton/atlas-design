import MoonStyle
import SwiftUI

struct BadgeGallery: View {
    @Environment(\.msTheme) private var theme

    var body: some View {
        GalleryScreen(.badge) {
            GallerySection("Count") {
                HStack(spacing: theme.spacing.medium) {
                    MSBadge(count: 1)
                    MSBadge(count: 12)
                    MSBadge(count: 120)
                }
            }
            GallerySection("Label tones") {
                MSFlowLayout {
                    ForEach(MSBadgeTone.allCases, id: \.self) { tone in
                        MSBadge(LocalizedStringKey("\(tone)".capitalized), tone: tone)
                    }
                }
            }
        }
    }
}
