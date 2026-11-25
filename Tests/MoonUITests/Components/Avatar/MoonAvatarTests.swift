import Testing
@testable import MoonUI

struct MoonAvatarTests {
    @Test func usesFirstAndLastInitials() {
        #expect(MoonAvatar.initials(from: "Jane Maria Appleseed") == "JA")
    }

    @Test func singleWordGivesOneInitial() {
        #expect(MoonAvatar.initials(from: "moon") == "M")
    }

    @Test func emptyNameGivesNoInitials() {
        #expect(MoonAvatar.initials(from: "   ").isEmpty)
    }

    @Test func diametersGrowWithSize() {
        #expect(MoonAvatarSize.small.diameter == 28)
        #expect(MoonAvatarSize.medium.diameter == 40)
        #expect(MoonAvatarSize.large.diameter == 64)
    }
}
