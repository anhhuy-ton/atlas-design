import SwiftUI

public extension View {
    func moonBackground(_ color: KeyPath<MoonColorScheme, Color> = \.background) -> some View {
        modifier(MoonBackgroundModifier(color: color))
    }
}
