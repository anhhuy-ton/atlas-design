import SwiftUI

struct MoonBackgroundModifier: ViewModifier {
    @Environment(\.moonColors) private var colors
    let color: KeyPath<MoonColors, Color>

    func body(content: Content) -> some View {
        content.background(colors[keyPath: color])
    }
}
