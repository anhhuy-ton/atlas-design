import MoonStyle
import SwiftUI

struct DialogGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var dialog: MSDialog?
    @State private var lastResult = "None"

    var body: some View {
        GalleryScreen(.dialog) {
            GallerySection("Last choice: \(lastResult)") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MSButton("Confirm dialog", variant: .bordered) {
                        dialog = MSDialog(
                            "Delete project?",
                            message: "This permanently deletes the project and all of its files.",
                            systemImage: "trash",
                            primaryAction: MSButtonAction("Delete", role: .destructive) { lastResult = "Delete" },
                            secondaryAction: MSButtonAction("Cancel", role: .cancel) { lastResult = "Cancel" }
                        )
                    }
                    MSButton("Single action", variant: .bordered) {
                        dialog = MSDialog(
                            "Update installed",
                            message: "Restart the app to use the new version.",
                            systemImage: "arrow.down.circle",
                            primaryAction: MSButtonAction("Got it") { lastResult = "Got it" }
                        )
                    }
                    MSButton("Not dismissible", variant: .bordered) {
                        dialog = MSDialog(
                            "Accept terms",
                            message: "Tapping outside does nothing; choose an option.",
                            primaryAction: MSButtonAction("Accept") { lastResult = "Accept" },
                            secondaryAction: MSButtonAction("Decline") { lastResult = "Decline" },
                            isDismissible: false
                        )
                    }
                }
            }
        }
        .msDialog($dialog)
    }
}
