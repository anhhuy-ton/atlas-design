import SwiftUI

public struct MSButtonAction {
    let title: LocalizedStringKey
    let variant: MSButtonVariant
    let role: ButtonRole?
    let handler: () -> Void

    public init(
        _ title: LocalizedStringKey,
        variant: MSButtonVariant = .prominent,
        role: ButtonRole? = nil,
        handler: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.role = role
        self.handler = handler
    }
}
