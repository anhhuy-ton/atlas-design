import SwiftUI

public extension View {
    func msBackground(_ color: KeyPath<MSColors, Color> = \.background) -> some View {
        modifier(MSBackgroundModifier(color: color))
    }
}
