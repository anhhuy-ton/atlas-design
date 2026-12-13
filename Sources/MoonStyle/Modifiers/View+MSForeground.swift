import SwiftUI

public extension View {
    func msForeground(_ color: KeyPath<MSColors, Color>) -> some View {
        modifier(MSForegroundModifier(color: color))
    }
}
