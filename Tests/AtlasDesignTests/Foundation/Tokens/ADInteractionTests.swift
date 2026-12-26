import Testing
@testable import AtlasDesign

struct ADInteractionTests {
    @Test func pressDimsAndShrinksSlightly() {
        let interaction = ADInteraction.standard

        #expect(interaction.pressedOpacity == 0.7)
        #expect(interaction.pressedScale < 1)
        #expect(interaction.pressedScale > 0.9)
    }
}
