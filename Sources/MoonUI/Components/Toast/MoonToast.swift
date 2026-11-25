import Foundation

public struct MoonToast: Identifiable {
    public static let defaultDuration: Duration = .seconds(4)

    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let variant: MoonToastVariant
    let systemImage: String?
    let action: MoonButtonAction?
    let duration: Duration

    public init(
        _ title: LocalizedStringResource,
        message: LocalizedStringResource? = nil,
        systemImage: String? = nil,
        variant: MoonToastVariant = .standard,
        action: MoonButtonAction? = nil,
        duration: Duration = MoonToast.defaultDuration
    ) {
        self.title = title
        self.message = message
        self.variant = variant
        self.systemImage = systemImage ?? variant.defaultSystemImage
        self.action = action
        self.duration = duration
    }
}
