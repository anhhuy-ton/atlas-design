import Foundation

public struct MoonToast: Identifiable {
    public static let defaultDuration: Duration = .seconds(4)

    public let id = UUID()
    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let systemImage: String?
    let variant: MoonToastVariant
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
        self.systemImage = systemImage
        self.variant = variant
        self.action = action
        self.duration = duration
    }
}
