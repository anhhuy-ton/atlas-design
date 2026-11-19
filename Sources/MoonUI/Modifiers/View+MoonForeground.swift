import SwiftUI

public extension View {
    func moonForeground(_ color: KeyPath<MoonColorScheme, Color>) -> some View {
        modifier(MoonForegroundModifier(color: color))
    }
}
