import MoonUI
import SwiftUI

struct BottomSheetGallery: View {
    private static let longListCount = 30

    @Environment(\.moonTheme) private var theme
    @State private var isShortSheetPresented = false
    @State private var isLongSheetPresented = false
    @State private var isFormSheetPresented = false
    @State private var name = ""

    var body: some View {
        GalleryScreen(.bottomSheet) {
            GallerySection("Height follows content") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    MoonButton("Short sheet", variant: .outlined) { isShortSheetPresented = true }
                    MoonButton("Long scrolling sheet", variant: .outlined) { isLongSheetPresented = true }
                    MoonButton("Sheet with text field", variant: .outlined) { isFormSheetPresented = true }
                }
            }
        }
        .moonBottomSheet(isPresented: $isShortSheetPresented, title: "Share link", message: "Anyone with the link can view this project.") {
            MoonButton("Copy link", systemImage: "link") { isShortSheetPresented = false }
        }
        .moonBottomSheet(isPresented: $isLongSheetPresented, title: "Pick a member") {
            ForEach(1...Self.longListCount, id: \.self) { index in
                MoonText(verbatim: "Member \(index)")
            }
        }
        .moonBottomSheet(isPresented: $isFormSheetPresented, title: "Rename", message: "Choose a new display name.") {
            MoonTextField("Name", text: $name, placeholder: "Jane Doe")
            MoonButton("Save") { isFormSheetPresented = false }
        }
    }
}
