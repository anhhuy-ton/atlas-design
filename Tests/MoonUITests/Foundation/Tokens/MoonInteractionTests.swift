import Testing
@testable import MoonUI

struct MoonInteractionTests {
    @Test func pressDimsAndShrinksSlightly() {
        let interaction = MoonInteraction.standard

        #expect(interaction.pressedOpacity == 0.7)
        #expect(interaction.pressedScale < 1)
        #expect(interaction.pressedScale > 0.9)
    }
}
