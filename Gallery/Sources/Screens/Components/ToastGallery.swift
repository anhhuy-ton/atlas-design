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
                    MoonButton("Title only", variant: .outlined) {
                        toast = MoonToast("Changes saved")
                    }
                    MoonButton("With message", variant: .outlined) {
                        toast = MoonToast(
                            "Event created",
                            message: "Sunday, December 3 at 9:00 AM",
                            systemImage: "calendar"
                        )
                    }
                    MoonButton("With action", variant: .outlined) {
                        toast = MoonToast(
                            "Message archived",
                            systemImage: "archivebox",
                            action: MoonButtonAction("Undo", variant: .outlined) { undoCount += 1 }
                        )
                    }
                }
            }
            GallerySection("Error") {
                MoonButton("Show error", variant: .outlined) {
                    toast = MoonToast(
                        "Upload failed",
                        message: "Check your connection and try again.",
                        systemImage: "exclamationmark.triangle",
                        variant: .error
                    )
                }
            }
            GallerySection("Undo tapped \(undoCount) times") {
                MoonText("Toasts close after 4 seconds or when swiped down.", style: \.bodyMedium, color: \.onSurfaceVariant)
            }
        }
        .moonToast($toast)
    }
}
