import SwiftUI

struct MSBackgroundModifier: ViewModifier {
    @Environment(\.msColors) private var colors
    let color: KeyPath<MSColors, Color>

    func body(content: Content) -> some View {
        content.background(colors[keyPath: color])
    }
}
