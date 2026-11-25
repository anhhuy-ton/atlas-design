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
                            action: MoonButtonAction("Undo") { undoCount += 1 }
                        )
                    }
                }
            }
            GallerySection("Status") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MoonButton("Success", variant: .bordered) {
                        toast = MoonToast("Backup complete", message: "2,418 items saved.", variant: .success)
                    }
                    MoonButton("Warning", variant: .bordered) {
                        toast = MoonToast("Storage almost full", message: "Free up space to keep syncing.", variant: .warning)
                    }
                    MoonButton("Error", variant: .bordered, role: .destructive) {
                        toast = MoonToast("Upload failed", message: "Check your connection and try again.", variant: .error)
                    }
                }
            }
            GallerySection("Undo tapped \(undoCount) times") {
                MoonText("Toasts close after 4 seconds or when swiped up.", style: .subheadline, color: \.secondaryLabel)
            }
        }
        .moonToast($toast)
    }
}
