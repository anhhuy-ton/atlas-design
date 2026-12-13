import Testing
@testable import MoonStyle

struct MSAvatarTests {
    @Test func usesFirstAndLastInitials() {
        #expect(MSAvatar.initials(from: "Jane Maria Appleseed") == "JA")
    }

    @Test func singleWordGivesOneInitial() {
        #expect(MSAvatar.initials(from: "moon") == "M")
    }

    @Test func emptyNameGivesNoInitials() {
        #expect(MSAvatar.initials(from: "   ").isEmpty)
    }

    @Test func diametersGrowWithSize() {
        #expect(MSAvatarSize.small.diameter == 28)
        #expect(MSAvatarSize.medium.diameter == 40)
        #expect(MSAvatarSize.large.diameter == 64)
    }
}
