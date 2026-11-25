import MoonUI
import SwiftUI

struct ToastGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var toast: MoonToast?
    @State private var undoCount = 0

    var body: some View {
        GalleryScreen(.toast) {
            GallerySection("Standard") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MoonButton("Title only", variant: .bordered) {
                        toast = MoonToast("Changes saved")
                    }
                    MoonButton("With message", variant: .bordered) {
                        toast = MoonToast(
                            "Event created",
                            message: "Sunday, December 3 at 9:00 AM",
                            systemImage: "calendar"
                        )
                    }
                    MoonButton("With action", variant: .bordered) {
                        toast = MoonToast(
                            "Message archived",
                            systemImage: "archivebox",
                            action: MoonButtonAction("Undo", variant: .bordered) { undoCount += 1 }
                        )
                    }
                }
            }
            GallerySection("Error") {
                MoonButton("Show error", variant: .bordered) {
                    toast = MoonToast(
                        "Upload failed",
                        message: "Check your connection and try again.",
                        systemImage: "exclamationmark.triangle",
                        variant: .error
                    )
                }
            }
            GallerySection("Undo tapped \(undoCount) times") {
                MoonText("Toasts close after 4 seconds or when swiped down.", style: .subheadline, color: \.secondaryLabel)
            }
        }
        .moonToast($toast)
    }
}
