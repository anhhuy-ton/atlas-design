import SwiftUI

struct ADTextStyleModifier: ViewModifier {
    let style: ADTextStyle
    let weight: Font.Weight?

    func body(content: Content) -> some View {
        content.font(style.font(weight: weight))
    }
}
