import SwiftUI

public extension View {
    func adDialog(_ dialog: Binding<ADDialog?>) -> some View {
        modifier(ADDialogModifier(dialog: dialog))
    }
}
