import Foundation

public struct ADToast: Identifiable {
    public static let defaultDuration: Duration = .seconds(4)

    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let variant: ADToastVariant
    let systemImage: String?
    let action: ADButtonAction?
    let duration: Duration

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        variant: ADToastVariant = .standard,
        action: ADButtonAction? = nil,
        duration: Duration = ADToast.defaultDuration
    ) {
        self.title = title
        self.message = message
        self.variant = variant
        self.systemImage = systemImage ?? variant.defaultSystemImage
        self.action = action
        self.duration = duration
    }
}
