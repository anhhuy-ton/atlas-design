import SwiftUI

public extension View {
    func adBackground(_ color: KeyPath<ADColors, Color> = \.background) -> some View {
        modifier(ADBackgroundModifier(color: color))
    }
}
