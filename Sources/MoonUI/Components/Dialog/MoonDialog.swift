import SwiftUI

public struct MoonDialog: Identifiable {
    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let systemImage: String?
    let primaryAction: MoonButtonAction
    let secondaryAction: MoonButtonAction?
    let isDismissible: Bool

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        primaryAction: MoonButtonAction,
        secondaryAction: MoonButtonAction? = nil,
        isDismissible: Bool = true
    ) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.primaryAction = primaryAction
        self.secondaryAction = secondaryAction
        self.isDismissible = isDismissible
    }

    var symbolColor: KeyPath<MoonColors, Color> {
        primaryAction.role == .destructive ? \.destructive : \.tint
    }
}
