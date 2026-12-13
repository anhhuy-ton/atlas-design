import MoonStyle
import SwiftUI

struct BottomSheetGallery: View {
    private static let longListCount = 30

    @Environment(\.msTheme) private var theme
    @State private var isShortSheetPresented = false
    @State private var isLongSheetPresented = false
    @State private var isFormSheetPresented = false
    @State private var name = ""

    var body: some View {
        GalleryScreen(.bottomSheet) {
            GallerySection("Height follows content") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MSButton("Short sheet", variant: .bordered) { isShortSheetPresented = true }
                    MSButton("Long scrolling sheet", variant: .bordered) { isLongSheetPresented = true }
                    MSButton("Sheet with text field", variant: .bordered) { isFormSheetPresented = true }
                }
            }
        }
        .msBottomSheet(isPresented: $isShortSheetPresented, title: "Share link", message: "Anyone with the link can view this project.") {
            MSButton("Copy link", systemImage: "link") { isShortSheetPresented = false }
        }
        .msBottomSheet(isPresented: $isLongSheetPresented, title: "Pick a member") {
            ForEach(1...Self.longListCount, id: \.self) { index in
                MSText(verbatim: "Member \(index)")
            }
        }
        .msBottomSheet(isPresented: $isFormSheetPresented, title: "Rename", message: "Choose a new display name.") {
            MSTextField("Name", text: $name, placeholder: "Jane Doe")
            MSButton("Save") { isFormSheetPresented = false }
        }
    }
}
