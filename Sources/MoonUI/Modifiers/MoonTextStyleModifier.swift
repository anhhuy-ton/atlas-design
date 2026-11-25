import SwiftUI

struct MoonTextStyleModifier: ViewModifier {
    let style: MoonTextStyle
    let weight: Font.Weight?

    func body(content: Content) -> some View {
        content.font(style.font(weight: weight))
    }
}
