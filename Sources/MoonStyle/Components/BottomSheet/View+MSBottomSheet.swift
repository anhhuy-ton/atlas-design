import SwiftUI

public extension View {
    func msBottomSheet<SheetContent: View>(
        isPresented: Binding<Bool>,
        title: LocalizedStringKey? = nil,
        message: LocalizedStringKey? = nil,
        @ViewBuilder content: @escaping () -> SheetContent
    ) -> some View {
        modifier(
            MSBottomSheetModifier(
                isPresented: isPresented,
                title: title,
                message: message,
                sheetContent: content
            )
        )
    }
}

#Preview {
    Color.clear
        .msBottomSheet(isPresented: .constant(true), title: "Share link", message: "Anyone with the link can view.") {
            MSTextField("Link", text: .constant("moon.example/p/42"))
            MSButton("Copy link") {}
        }
}
