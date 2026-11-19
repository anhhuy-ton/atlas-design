import Foundation

public struct MoonDialog: Identifiable {
    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let primaryAction: MoonButtonAction
    let secondaryAction: MoonButtonAction?
    let isDismissible: Bool

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        primaryAction: MoonButtonAction,
        secondaryAction: MoonButtonAction? = nil,
        isDismissible: Bool = true
    ) {
        self.title = title
        self.message = message
        self.primaryAction = primaryAction
        self.secondaryAction = secondaryAction
        self.isDismissible = isDismissible
    }
}
