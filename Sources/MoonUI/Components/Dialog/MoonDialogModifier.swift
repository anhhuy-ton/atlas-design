import SwiftUI

struct MoonDialogModifier: ViewModifier {
    @Binding var dialog: MoonDialog?
    @State private var presented: MoonDialog?

    func body(content: Content) -> some View {
        content
            .onChange(of: dialog?.id, initial: true) {
                present(dialog)
            }
            .fullScreenCover(item: $presented) { shown in
                MoonDialogView(dialog: shown) { dialog = nil }
                    .presentationBackground(.clear)
            }
    }

    private func present(_ next: MoonDialog?) {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            presented = next
        }
    }
}
