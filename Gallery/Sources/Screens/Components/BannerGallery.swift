import MoonStyle
import SwiftUI

struct BannerGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var isTipVisible = true

    var body: some View {
        GalleryScreen(.banner) {
            GallerySection("Tones") {
                VStack(spacing: theme.spacing.small) {
                    MSBanner("Updates arrive every Monday.", tone: .info)
                    MSBanner("Your backup finished.", tone: .success)
                    MSBanner("Storage is 90% full.", tone: .warning)
                    MSBanner("Payment failed. Update your card to keep syncing.", tone: .destructive)
                }
            }
            GallerySection("Title, action and dismiss") {
                if isTipVisible {
                    MSBanner(
                        "Review last week in two minutes.",
                        title: "Try weekly review",
                        tone: .tint,
                        action: MSButtonAction("Start review") {},
                        onDismiss: { isTipVisible = false }
                    )
                } else {
                    MSButton("Show tip again", variant: .plain) { isTipVisible = true }
                }
            }
        }
    }
}
