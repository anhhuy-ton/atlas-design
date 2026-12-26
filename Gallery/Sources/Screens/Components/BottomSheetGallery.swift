import AtlasDesign
import SwiftUI

struct BottomSheetGallery: View {
    private static let longListCount = 30

    @Environment(\.adTheme) private var theme
    @State private var isShortSheetPresented = false
    @State private var isLongSheetPresented = false
    @State private var isFormSheetPresented = false
    @State private var name = ""

    var body: some View {
        GalleryScreen(.bottomSheet) {
            GallerySection("Height follows content") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ADButton("Short sheet", variant: .bordered) { isShortSheetPresented = true }
                    ADButton("Long scrolling sheet", variant: .bordered) { isLongSheetPresented = true }
                    ADButton("Sheet with text field", variant: .bordered) { isFormSheetPresented = true }
                }
            }
        }
        .adBottomSheet(isPresented: $isShortSheetPresented, title: "Share link", message: "Anyone with the link can view this project.") {
            ADButton("Copy link", systemImage: "link") { isShortSheetPresented = false }
        }
        .adBottomSheet(isPresented: $isLongSheetPresented, title: "Pick a member") {
            ForEach(1...Self.longListCount, id: \.self) { index in
                ADText(verbatim: "Member \(index)")
            }
        }
        .adBottomSheet(isPresented: $isFormSheetPresented, title: "Rename", message: "Choose a new display name.") {
            ADTextField("Name", text: $name, placeholder: "Jane Doe")
            ADButton("Save") { isFormSheetPresented = false }
        }
    }
}
