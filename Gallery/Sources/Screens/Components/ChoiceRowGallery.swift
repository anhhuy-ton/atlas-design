import MoonUI
import SwiftUI

struct ChoiceRowGallery: View {
    @State private var selected: Int?
    @State private var isRevealed = false

    private let options = ["Turn left", "Go straight", "Turn right", "Stop"]
    private let correctIndex = 1

    var body: some View {
        GalleryScreen(.choiceRow) {
            GallerySection("Interactive") {
                ForEach(options.indices, id: \.self) { index in
                    MoonChoiceRow(key: key(for: index), text: options[index], state: state(for: index)) {
                        guard !isRevealed else { return }
                        selected = index
                    }
                }
                Toggle("Reveal answer", isOn: $isRevealed)
            }
            GallerySection("States") {
                ForEach(Array(MoonChoiceState.allCases.enumerated()), id: \.offset) { index, state in
                    MoonChoiceRow(key: key(for: index), text: "\(state)".capitalized, state: state) {}
                }
            }
        }
    }

    private func key(for index: Int) -> String {
        String(UnicodeScalar(UInt8(65 + index)))
    }

    private func state(for index: Int) -> MoonChoiceState {
        guard isRevealed else { return selected == index ? .selected : .idle }
        if index == correctIndex { return .correct }
        return selected == index ? .incorrect : .dimmed
    }
}
