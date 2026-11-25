import MoonUI
import SwiftUI

struct DialogGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var dialog: MoonDialog?
    @State private var lastResult = "None"

    var body: some View {
        GalleryScreen(.dialog) {
            GallerySection("Last choice: \(lastResult)") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MoonButton("Confirm dialog", variant: .bordered) {
                        dialog = MoonDialog(
                            "Delete project?",
                            message: "This permanently deletes the project and all of its files.",
                            systemImage: "trash",
                            primaryAction: MoonButtonAction("Delete", role: .destructive) { lastResult = "Delete" },
                            secondaryAction: MoonButtonAction("Cancel", role: .cancel) { lastResult = "Cancel" }
                        )
                    }
                    MoonButton("Single action", variant: .bordered) {
                        dialog = MoonDialog(
                            "Update installed",
                            message: "Restart the app to use the new version.",
                            systemImage: "arrow.down.circle",
                            primaryAction: MoonButtonAction("Got it") { lastResult = "Got it" }
                        )
                    }
                    MoonButton("Not dismissible", variant: .bordered) {
                        dialog = MoonDialog(
                            "Accept terms",
                            message: "Tapping outside does nothing; choose an option.",
                            primaryAction: MoonButtonAction("Accept") { lastResult = "Accept" },
                            secondaryAction: MoonButtonAction("Decline") { lastResult = "Decline" },
                            isDismissible: false
                        )
                    }
                }
            }
        }
        .moonDialog($dialog)
    }
}
