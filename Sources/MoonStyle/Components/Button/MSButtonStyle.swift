import SwiftUI

public struct MSButtonStyle: ButtonStyle {
    private let variant: MSButtonVariant
    private let isIconOnly: Bool
    private let isFullWidth: Bool

    public init(variant: MSButtonVariant = .prominent, isFullWidth: Bool = false) {
        self.init(variant: variant, isIconOnly: false, isFullWidth: isFullWidth)
    }

    init(variant: MSButtonVariant, isIconOnly: Bool, isFullWidth: Bool) {
        self.variant = variant
        self.isIconOnly = isIconOnly
        self.isFullWidth = isFullWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        MSStyledButton(configuration: configuration, variant: variant, isIconOnly: isIconOnly, isFullWidth: isFullWidth)
    }
}
