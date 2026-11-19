import SwiftUI

public struct MoonButtonAction {
    let title: LocalizedStringKey
    let variant: MoonButtonVariant
    let handler: () -> Void

    public init(
        _ title: LocalizedStringKey,
        variant: MoonButtonVariant = .filled,
        handler: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.handler = handler
    }
}
