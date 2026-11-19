import SwiftUI

public extension View {
    func moonDialog(_ dialog: Binding<MoonDialog?>) -> some View {
        modifier(MoonDialogModifier(dialog: dialog))
    }
}
