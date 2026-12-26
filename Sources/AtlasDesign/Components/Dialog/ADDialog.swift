import SwiftUI

public struct ADDialog: Identifiable {
    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let systemImage: String?
    let primaryAction: ADButtonAction
    let secondaryAction: ADButtonAction?
    let isDismissible: Bool

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        primaryAction: ADButtonAction,
        secondaryAction: ADButtonAction? = nil,
        isDismissible: Bool = true
    ) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.primaryAction = primaryAction
        self.secondaryAction = secondaryAction
        self.isDismissible = isDismissible
    }

    var symbolColor: KeyPath<ADColors, Color> {
        primaryAction.role == .destructive ? \.destructive : \.tint
    }
}
