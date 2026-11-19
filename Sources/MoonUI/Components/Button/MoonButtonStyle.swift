import SwiftUI

public struct MoonButtonStyle: ButtonStyle {
    private let variant: MoonButtonVariant

    public init(variant: MoonButtonVariant = .filled) {
        self.variant = variant
    }

    public func makeBody(configuration: Configuration) -> some View {
        MoonStyledButton(configuration: configuration, variant: variant)
    }
}
