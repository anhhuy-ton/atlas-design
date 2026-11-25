import SwiftUI

public struct MoonButtonAction {
    let title: LocalizedStringKey
    let variant: MoonButtonVariant
    let role: ButtonRole?
    let handler: () -> Void

    public init(
        _ title: LocalizedStringKey,
        variant: MoonButtonVariant = .prominent,
        role: ButtonRole? = nil,
        handler: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.role = role
        self.handler = handler
    }
}
