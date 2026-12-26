import AtlasDesign
import SwiftUI

struct BannerGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var isTipVisible = true

    var body: some View {
        GalleryScreen(.banner) {
            GallerySection("Tones") {
                VStack(spacing: theme.spacing.small) {
                    ADBanner("Updates arrive every Monday.", tone: .info)
                    ADBanner("Your backup finished.", tone: .success)
                    ADBanner("Storage is 90% full.", tone: .warning)
                    ADBanner("Payment failed. Update your card to keep syncing.", tone: .destructive)
                }
            }
            GallerySection("Title, action and dismiss") {
                if isTipVisible {
                    ADBanner(
                        "Review last week in two minutes.",
                        title: "Try weekly review",
                        tone: .tint,
                        action: ADButtonAction("Start review") {},
                        onDismiss: { isTipVisible = false }
                    )
                } else {
                    ADButton("Show tip again", variant: .plain) { isTipVisible = true }
                }
            }
        }
    }
}
