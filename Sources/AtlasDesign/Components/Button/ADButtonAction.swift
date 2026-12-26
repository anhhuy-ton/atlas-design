import SwiftUI

public struct ADButtonAction {
    let title: LocalizedStringKey
    let variant: ADButtonVariant
    let role: ButtonRole?
    let handler: () -> Void

    public init(
        _ title: LocalizedStringKey,
        variant: ADButtonVariant = .prominent,
        role: ButtonRole? = nil,
        handler: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.role = role
        self.handler = handler
    }
}
