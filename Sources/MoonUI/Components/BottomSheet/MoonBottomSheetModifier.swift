import SwiftUI

struct MoonBottomSheetModifier<SheetContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    let title: LocalizedStringKey?
    let message: LocalizedStringKey?
    let sheetContent: () -> SheetContent

    func body(content: Content) -> some View {
        content.sheet(isPresented: $isPresented) {
            MoonBottomSheetContainer(title: title, message: message, content: sheetContent)
        }
    }
}
