import SwiftUI

struct MoonForegroundModifier: ViewModifier {
    @Environment(\.moonColors) private var colors
    let color: KeyPath<MoonColors, Color>

    func body(content: Content) -> some View {
        content.foregroundStyle(colors[keyPath: color])
    }
}
