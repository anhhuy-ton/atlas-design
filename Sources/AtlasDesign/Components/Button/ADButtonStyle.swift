import SwiftUI

public struct ADButtonStyle: ButtonStyle {
    private let variant: ADButtonVariant
    private let isIconOnly: Bool
    private let isFullWidth: Bool

    public init(variant: ADButtonVariant = .prominent, isFullWidth: Bool = false) {
        self.init(variant: variant, isIconOnly: false, isFullWidth: isFullWidth)
    }

    init(variant: ADButtonVariant, isIconOnly: Bool, isFullWidth: Bool) {
        self.variant = variant
        self.isIconOnly = isIconOnly
        self.isFullWidth = isFullWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        ADStyledButton(configuration: configuration, variant: variant, isIconOnly: isIconOnly, isFullWidth: isFullWidth)
    }
}
