import MoonUI
import SwiftUI

struct BannerGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var isTipVisible = true

    var body: some View {
        GalleryScreen(.banner) {
            GallerySection("Tones") {
                VStack(spacing: theme.spacing.small) {
                    MoonBanner("Updates arrive every Monday.", tone: .info)
                    MoonBanner("Your backup finished.", tone: .success)
                    MoonBanner("Storage is 90% full.", tone: .warning)
                    MoonBanner("Payment failed. Update your card to keep syncing.", tone: .destructive)
                }
            }
            GallerySection("Title, action and dismiss") {
                if isTipVisible {
                    MoonBanner(
                        "Review last week in two minutes.",
                        title: "Try weekly review",
                        tone: .tint,
                        action: MoonButtonAction("Start review") {},
                        onDismiss: { isTipVisible = false }
                    )
                } else {
                    MoonButton("Show tip again", variant: .plain) { isTipVisible = true }
                }
            }
        }
    }
}
