import Testing
@testable import MoonStyle

struct MSToastTests {
    @Test func defaultsToStandardVariantAndFourSeconds() {
        let toast = MSToast("Saved")

        #expect(toast.variant == .standard)
        #expect(toast.duration == .seconds(4))
        #expect(toast.message == nil)
        #expect(toast.action == nil)
        #expect(toast.systemImage == nil)
    }

    @Test func variantSuppliesDefaultSymbol() {
        #expect(MSToast("Failed", variant: .error).systemImage == MSToastVariant.error.defaultSystemImage)
    }

    @Test func explicitSymbolOverridesVariantDefault() {
        #expect(MSToast("Failed", systemImage: "wifi.slash", variant: .error).systemImage == "wifi.slash")
    }

    @Test func eachToastHasItsOwnIdentity() {
        #expect(MSToast("Saved").id != MSToast("Saved").id)
    }
}
