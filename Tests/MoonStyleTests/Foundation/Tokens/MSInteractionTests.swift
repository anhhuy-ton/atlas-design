import Testing
@testable import MoonStyle

struct MSInteractionTests {
    @Test func pressDimsAndShrinksSlightly() {
        let interaction = MSInteraction.standard

        #expect(interaction.pressedOpacity == 0.7)
        #expect(interaction.pressedScale < 1)
        #expect(interaction.pressedScale > 0.9)
    }
}
