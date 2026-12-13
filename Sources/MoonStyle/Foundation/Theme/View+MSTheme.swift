import SwiftUI

public extension View {
    func msTheme(_ theme: MSTheme) -> some View {
        environment(\.msTheme, theme)
            .tint(theme.tint)
    }
}
