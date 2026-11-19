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
                    MoonButton("Confirm dialog", variant: .outlined) {
                        dialog = MoonDialog(
                            "Delete project?",
                            message: "This permanently deletes the project and all of its files.",
                            primaryAction: MoonButtonAction("Delete") { lastResult = "Delete" },
                            secondaryAction: MoonButtonAction("Cancel", variant: .outlined) { lastResult = "Cancel" }
                        )
                    }
                    MoonButton("Single action", variant: .outlined) {
                        dialog = MoonDialog(
                            "Update installed",
                            message: "Restart the app to use the new version.",
                            primaryAction: MoonButtonAction("Got it") { lastResult = "Got it" }
                        )
                    }
                    MoonButton("Not dismissible", variant: .outlined) {
                        dialog = MoonDialog(
                            "Accept terms",
                            message: "Tapping outside does nothing; choose an option.",
                            primaryAction: MoonButtonAction("Accept") { lastResult = "Accept" },
                            secondaryAction: MoonButtonAction("Decline", variant: .text) { lastResult = "Decline" },
                            isDismissible: false
                        )
                    }
                }
            }
        }
        .moonDialog($dialog)
    }
}
