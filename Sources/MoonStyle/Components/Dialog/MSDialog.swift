import SwiftUI

public struct MSDialog: Identifiable {
    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let systemImage: String?
    let primaryAction: MSButtonAction
    let secondaryAction: MSButtonAction?
    let isDismissible: Bool

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        primaryAction: MSButtonAction,
        secondaryAction: MSButtonAction? = nil,
        isDismissible: Bool = true
    ) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.primaryAction = primaryAction
        self.secondaryAction = secondaryAction
        self.isDismissible = isDismissible
    }

    var symbolColor: KeyPath<MSColors, Color> {
        primaryAction.role == .destructive ? \.destructive : \.tint
    }
}
