import SwiftUI

public extension View {
    func moonBackground(_ color: KeyPath<MoonColors, Color> = \.background) -> some View {
        modifier(MoonBackgroundModifier(color: color))
    }
}
