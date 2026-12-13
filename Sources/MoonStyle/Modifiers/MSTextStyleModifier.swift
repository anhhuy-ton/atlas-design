import SwiftUI

struct MSTextStyleModifier: ViewModifier {
    let style: MSTextStyle
    let weight: Font.Weight?

    func body(content: Content) -> some View {
        content.font(style.font(weight: weight))
    }
}
