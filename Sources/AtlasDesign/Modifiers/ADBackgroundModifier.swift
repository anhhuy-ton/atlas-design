import SwiftUI

struct ADBackgroundModifier: ViewModifier {
    @Environment(\.adColors) private var colors
    let color: KeyPath<ADColors, Color>

    func body(content: Content) -> some View {
        content.background(colors[keyPath: color])
    }
}
