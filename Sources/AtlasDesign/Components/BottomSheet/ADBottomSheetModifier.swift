import SwiftUI

struct ADBottomSheetModifier<SheetContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    let title: LocalizedStringKey?
    let message: LocalizedStringKey?
    let sheetContent: () -> SheetContent

    func body(content: Content) -> some View {
        content.sheet(isPresented: $isPresented) {
            ADBottomSheetContainer(title: title, message: message, content: sheetContent)
        }
    }
}
