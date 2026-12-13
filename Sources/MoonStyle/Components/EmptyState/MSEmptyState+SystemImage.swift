import SwiftUI

extension MSEmptyState where Media == MSEmptyStateSymbol {
    public init(
        systemImage: String,
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MSButtonAction? = nil,
        secondaryAction: MSButtonAction? = nil
    ) {
        self.init(title: title, message: message, action: action, secondaryAction: secondaryAction) {
            MSEmptyStateSymbol(systemName: systemImage)
        }
    }
}
