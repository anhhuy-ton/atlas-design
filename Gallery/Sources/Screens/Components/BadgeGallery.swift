import AtlasDesign
import SwiftUI

struct BadgeGallery: View {
    @Environment(\.adTheme) private var theme

    var body: some View {
        GalleryScreen(.badge) {
            GallerySection("Count") {
                HStack(spacing: theme.spacing.medium) {
                    ADBadge(count: 1)
                    ADBadge(count: 12)
                    ADBadge(count: 120)
                }
            }
            GallerySection("Label tones") {
                ADFlowLayout {
                    ForEach(ADBadgeTone.allCases, id: \.self) { tone in
                        ADBadge(LocalizedStringKey("\(tone)".capitalized), tone: tone)
                    }
                }
            }
        }
    }
}
