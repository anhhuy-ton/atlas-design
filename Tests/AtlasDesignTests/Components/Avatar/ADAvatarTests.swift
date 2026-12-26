import Testing
@testable import AtlasDesign

struct ADAvatarTests {
    @Test func usesFirstAndLastInitials() {
        #expect(ADAvatar.initials(from: "Jane Maria Appleseed") == "JA")
    }

    @Test func singleWordGivesOneInitial() {
        #expect(ADAvatar.initials(from: "moon") == "M")
    }

    @Test func emptyNameGivesNoInitials() {
        #expect(ADAvatar.initials(from: "   ").isEmpty)
    }

    @Test func diametersGrowWithSize() {
        #expect(ADAvatarSize.small.diameter == 28)
        #expect(ADAvatarSize.medium.diameter == 40)
        #expect(ADAvatarSize.large.diameter == 64)
    }
}
