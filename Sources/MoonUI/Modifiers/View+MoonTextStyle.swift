import SwiftUI

public extension View {
    func moonTextStyle(_ style: MoonTextStyle, weight: Font.Weight? = nil) -> some View {
        modifier(MoonTextStyleModifier(style: style, weight: weight))
    }
}
