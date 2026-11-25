import Testing
@testable import MoonUI

struct MoonToastTests {
    @Test func defaultsToStandardVariantAndFourSeconds() {
        let toast = MoonToast("Saved")

        #expect(toast.variant == .standard)
        #expect(toast.duration == .seconds(4))
        #expect(toast.message == nil)
        #expect(toast.action == nil)
        #expect(toast.systemImage == nil)
    }

    @Test func variantSuppliesDefaultSymbol() {
        #expect(MoonToast("Failed", variant: .error).systemImage == MoonToastVariant.error.defaultSystemImage)
    }

    @Test func explicitSymbolOverridesVariantDefault() {
        #expect(MoonToast("Failed", systemImage: "wifi.slash", variant: .error).systemImage == "wifi.slash")
    }

    @Test func eachToastHasItsOwnIdentity() {
        #expect(MoonToast("Saved").id != MoonToast("Saved").id)
    }
}
