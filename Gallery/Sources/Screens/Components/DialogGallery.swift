import AtlasDesign
import SwiftUI

struct DialogGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var dialog: ADDialog?
    @State private var lastResult = "None"

    var body: some View {
        GalleryScreen(.dialog) {
            GallerySection("Last choice: \(lastResult)") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ADButton("Confirm dialog", variant: .bordered) {
                        dialog = ADDialog(
                            "Delete project?",
                            message: "This permanently deletes the project and all of its files.",
                            systemImage: "trash",
                            primaryAction: ADButtonAction("Delete", role: .destructive) { lastResult = "Delete" },
                            secondaryAction: ADButtonAction("Cancel", role: .cancel) { lastResult = "Cancel" }
                        )
                    }
                    ADButton("Single action", variant: .bordered) {
                        dialog = ADDialog(
                            "Update installed",
                            message: "Restart the app to use the new version.",
                            systemImage: "arrow.down.circle",
                            primaryAction: ADButtonAction("Got it") { lastResult = "Got it" }
                        )
                    }
                    ADButton("Not dismissible", variant: .bordered) {
                        dialog = ADDialog(
                            "Accept terms",
                            message: "Tapping outside does nothing; choose an option.",
                            primaryAction: ADButtonAction("Accept") { lastResult = "Accept" },
                            secondaryAction: ADButtonAction("Decline") { lastResult = "Decline" },
                            isDismissible: false
                        )
                    }
                }
            }
        }
        .adDialog($dialog)
    }
}
