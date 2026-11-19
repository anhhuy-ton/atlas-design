import Testing
@testable import MoonUI

struct MoonToastTests {
    @Test func defaultsToStandardVariantAndFourSeconds() {
        let toast = MoonToast("Saved")

        #expect(toast.variant == .standard)
        #expect(toast.duration == .seconds(4))
        #expect(toast.message == nil)
        #expect(toast.action == nil)
    }

    @Test func eachToastHasItsOwnIdentity() {
        #expect(MoonToast("Saved").id != MoonToast("Saved").id)
    }
}
