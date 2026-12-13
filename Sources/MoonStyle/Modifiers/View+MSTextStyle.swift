import SwiftUI

public extension View {
    func msTextStyle(_ style: MSTextStyle, weight: Font.Weight? = nil) -> some View {
        modifier(MSTextStyleModifier(style: style, weight: weight))
    }
}
