import SwiftUI

public extension View {
    func moonForeground(_ color: KeyPath<MoonColors, Color>) -> some View {
        modifier(MoonForegroundModifier(color: color))
    }
}
