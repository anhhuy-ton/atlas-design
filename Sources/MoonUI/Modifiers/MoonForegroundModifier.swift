import SwiftUI

struct MoonForegroundModifier: ViewModifier {
    @Environment(\.moonColorScheme) private var colors
    let color: KeyPath<MoonColorScheme, Color>

    func body(content: Content) -> some View {
        content.foregroundStyle(colors[keyPath: color])
    }
}
