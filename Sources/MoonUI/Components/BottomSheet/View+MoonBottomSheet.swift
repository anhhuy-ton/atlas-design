import SwiftUI

public extension View {
    func moonBottomSheet<SheetContent: View>(
        isPresented: Binding<Bool>,
        title: LocalizedStringKey? = nil,
        message: LocalizedStringKey? = nil,
        @ViewBuilder content: @escaping () -> SheetContent
    ) -> some View {
        modifier(
            MoonBottomSheetModifier(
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
        .moonBottomSheet(isPresented: .constant(true), title: "Share link", message: "Anyone with the link can view.") {
            MoonTextField("Link", text: .constant("moon.example/p/42"))
            MoonButton("Copy link") {}
        }
}
