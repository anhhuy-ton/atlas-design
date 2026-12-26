import SwiftUI

public extension View {
    func adBottomSheet<SheetContent: View>(
        isPresented: Binding<Bool>,
        title: LocalizedStringKey? = nil,
        message: LocalizedStringKey? = nil,
        @ViewBuilder content: @escaping () -> SheetContent
    ) -> some View {
        modifier(
            ADBottomSheetModifier(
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
        .adBottomSheet(isPresented: .constant(true), title: "Share link", message: "Anyone with the link can view.") {
            ADTextField("Link", text: .constant("moon.example/p/42"))
            ADButton("Copy link") {}
        }
}
