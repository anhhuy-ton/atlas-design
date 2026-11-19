import SwiftUI

struct MoonBackgroundModifier: ViewModifier {
    @Environment(\.moonColorScheme) private var colors
    let color: KeyPath<MoonColorScheme, Color>

    func body(content: Content) -> some View {
        content.background(colors[keyPath: color])
    }
}
