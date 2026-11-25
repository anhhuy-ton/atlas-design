import SwiftUI

public extension View {
    func moonTheme(_ theme: MoonTheme) -> some View {
        environment(\.moonTheme, theme)
            .tint(theme.tint)
    }
}
