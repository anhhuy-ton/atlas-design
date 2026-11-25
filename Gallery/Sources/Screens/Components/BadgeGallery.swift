import MoonUI
import SwiftUI

struct BadgeGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.badge) {
            GallerySection("Count") {
                HStack(spacing: theme.spacing.medium) {
                    MoonBadge(count: 1)
                    MoonBadge(count: 12)
                    MoonBadge(count: 120)
                }
            }
            GallerySection("Label tones") {
                MoonFlowLayout {
                    ForEach(MoonBadgeTone.allCases, id: \.self) { tone in
                        MoonBadge(LocalizedStringKey("\(tone)".capitalized), tone: tone)
                    }
                }
            }
        }
    }
}
