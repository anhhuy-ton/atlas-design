import SwiftUI

public extension View {
    func adForeground(_ color: KeyPath<ADColors, Color>) -> some View {
        modifier(ADForegroundModifier(color: color))
    }
}
