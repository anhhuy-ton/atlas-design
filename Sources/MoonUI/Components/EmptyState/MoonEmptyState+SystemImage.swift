import SwiftUI

extension MoonEmptyState where Media == MoonEmptyStateSymbol {
    public init(
        systemImage: String,
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MoonButtonAction? = nil
    ) {
        self.init(title: title, message: message, action: action) {
            MoonEmptyStateSymbol(systemName: systemImage)
        }
    }
}
