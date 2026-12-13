import SwiftUI

struct MSForegroundModifier: ViewModifier {
    @Environment(\.msColors) private var colors
    let color: KeyPath<MSColors, Color>

    func body(content: Content) -> some View {
        content.foregroundStyle(colors[keyPath: color])
    }
}
