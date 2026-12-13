import MoonStyle
import SwiftUI

struct ToastGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var toast: MSToast?
    @State private var undoCount = 0

    var body: some View {
        GalleryScreen(.toast) {
            GallerySection("Standard") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MSButton("Title only", variant: .bordered) {
                        toast = MSToast("Changes saved")
                    }
                    MSButton("With message", variant: .bordered) {
                        toast = MSToast(
                            "Event created",
                            message: "Sunday, December 3 at 9:00 AM",
                            systemImage: "calendar"
                        )
                    }
                    MSButton("With action", variant: .bordered) {
                        toast = MSToast(
                            "Message archived",
                            systemImage: "archivebox",
                            action: MSButtonAction("Undo") { undoCount += 1 }
                        )
                    }
                }
            }
            GallerySection("Status") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MSButton("Success", variant: .bordered) {
                        toast = MSToast("Backup complete", message: "2,418 items saved.", variant: .success)
                    }
                    MSButton("Warning", variant: .bordered) {
                        toast = MSToast("Storage almost full", message: "Free up space to keep syncing.", variant: .warning)
                    }
                    MSButton("Error", variant: .bordered, role: .destructive) {
                        toast = MSToast("Upload failed", message: "Check your connection and try again.", variant: .error)
                    }
                }
            }
            GallerySection("Undo tapped \(undoCount) times") {
                MSText("Toasts close after 4 seconds or when swiped up.", style: .subheadline, color: \.secondaryLabel)
            }
        }
        .msToast($toast)
    }
}
