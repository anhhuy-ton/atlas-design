import Testing
@testable import AtlasDesign

struct ADToastTests {
    @Test func defaultsToStandardVariantAndFourSeconds() {
        let toast = ADToast("Saved")

        #expect(toast.variant == .standard)
        #expect(toast.duration == .seconds(4))
        #expect(toast.message == nil)
        #expect(toast.action == nil)
        #expect(toast.systemImage == nil)
    }

    @Test func variantSuppliesDefaultSymbol() {
        #expect(ADToast("Failed", variant: .error).systemImage == ADToastVariant.error.defaultSystemImage)
    }

    @Test func explicitSymbolOverridesVariantDefault() {
        #expect(ADToast("Failed", systemImage: "wifi.slash", variant: .error).systemImage == "wifi.slash")
    }

    @Test func eachToastHasItsOwnIdentity() {
        #expect(ADToast("Saved").id != ADToast("Saved").id)
    }
}
