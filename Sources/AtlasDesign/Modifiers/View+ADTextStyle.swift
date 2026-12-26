import SwiftUI

public extension View {
    func adTextStyle(_ style: ADTextStyle, weight: Font.Weight? = nil) -> some View {
        modifier(ADTextStyleModifier(style: style, weight: weight))
    }
}
