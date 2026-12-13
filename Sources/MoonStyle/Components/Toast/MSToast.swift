import Foundation

public struct MSToast: Identifiable {
    public static let defaultDuration: Duration = .seconds(4)

    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let variant: MSToastVariant
    let systemImage: String?
    let action: MSButtonAction?
    let duration: Duration

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        variant: MSToastVariant = .standard,
        action: MSButtonAction? = nil,
        duration: Duration = MSToast.defaultDuration
    ) {
        self.title = title
        self.message = message
        self.variant = variant
        self.systemImage = systemImage ?? variant.defaultSystemImage
        self.action = action
        self.duration = duration
    }
}
