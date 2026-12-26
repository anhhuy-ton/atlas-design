import SwiftUI

struct ADForegroundModifier: ViewModifier {
    @Environment(\.adColors) private var colors
    let color: KeyPath<ADColors, Color>

    func body(content: Content) -> some View {
        content.foregroundStyle(colors[keyPath: color])
    }
}
