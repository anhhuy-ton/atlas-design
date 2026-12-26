import SwiftUI

extension ADEmptyState where Media == ADEmptyStateSymbol {
    public init(
        systemImage: String,
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: ADButtonAction? = nil,
        secondaryAction: ADButtonAction? = nil
    ) {
        self.init(title: title, message: message, action: action, secondaryAction: secondaryAction) {
            ADEmptyStateSymbol(systemName: systemImage)
        }
    }
}
