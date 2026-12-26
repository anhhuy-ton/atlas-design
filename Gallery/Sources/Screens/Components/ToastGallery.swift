import AtlasDesign
import SwiftUI

struct ToastGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var toast: ADToast?
    @State private var undoCount = 0

    var body: some View {
        GalleryScreen(.toast) {
            GallerySection("Standard") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ADButton("Title only", variant: .bordered) {
                        toast = ADToast("Changes saved")
                    }
                    ADButton("With message", variant: .bordered) {
                        toast = ADToast(
                            "Event created",
                            message: "Sunday, December 3 at 9:00 AM",
                            systemImage: "calendar"
                        )
                    }
                    ADButton("With action", variant: .bordered) {
                        toast = ADToast(
                            "Message archived",
                            systemImage: "archivebox",
                            action: ADButtonAction("Undo") { undoCount += 1 }
                        )
                    }
                }
            }
            GallerySection("Status") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ADButton("Success", variant: .bordered) {
                        toast = ADToast("Backup complete", message: "2,418 items saved.", variant: .success)
                    }
                    ADButton("Warning", variant: .bordered) {
                        toast = ADToast("Storage almost full", message: "Free up space to keep syncing.", variant: .warning)
                    }
                    ADButton("Error", variant: .bordered, role: .destructive) {
                        toast = ADToast("Upload failed", message: "Check your connection and try again.", variant: .error)
                    }
                }
            }
            GallerySection("Undo tapped \(undoCount) times") {
                ADText("Toasts close after 4 seconds or when swiped up.", style: .subheadline, color: \.secondaryLabel)
            }
        }
        .adToast($toast)
    }
}
