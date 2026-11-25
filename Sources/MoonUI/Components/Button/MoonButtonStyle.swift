import SwiftUI

public struct MoonButtonStyle: ButtonStyle {
    private let variant: MoonButtonVariant
    private let isIconOnly: Bool
    private let isFullWidth: Bool

    public init(variant: MoonButtonVariant = .prominent, isFullWidth: Bool = false) {
        self.init(variant: variant, isIconOnly: false, isFullWidth: isFullWidth)
    }

    init(variant: MoonButtonVariant, isIconOnly: Bool, isFullWidth: Bool) {
        self.variant = variant
        self.isIconOnly = isIconOnly
        self.isFullWidth = isFullWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        MoonStyledButton(configuration: configuration, variant: variant, isIconOnly: isIconOnly, isFullWidth: isFullWidth)
    }
}
