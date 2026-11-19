import SwiftUI

public struct MoonButtonStyle: ButtonStyle {
    private let variant: MoonButtonVariant
    private let size: MoonButtonSize
    private let isIconOnly: Bool

    public init(variant: MoonButtonVariant = .filled, size: MoonButtonSize = .medium) {
        self.init(variant: variant, size: size, isIconOnly: false)
    }

    init(variant: MoonButtonVariant, size: MoonButtonSize, isIconOnly: Bool) {
        self.variant = variant
        self.size = size
        self.isIconOnly = isIconOnly
    }

    public func makeBody(configuration: Configuration) -> some View {
        MoonStyledButton(configuration: configuration, variant: variant, size: size, isIconOnly: isIconOnly)
    }
}
