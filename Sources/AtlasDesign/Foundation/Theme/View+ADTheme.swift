import SwiftUI

public extension View {
    func adTheme(_ theme: ADTheme) -> some View {
        environment(\.adTheme, theme)
            .tint(theme.tint)
    }
}
