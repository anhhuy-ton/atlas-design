import MoonStyle
import SwiftUI

struct OnboardingDemoStep: View {
    @Environment(\.msTheme) private var theme
    let number: Int
    let total: Int
    let onNext: () -> Void
    let onFinish: () -> Void

    private var isLast: Bool {
        number == total
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.large) {
            MSText(verbatim: "Step \(number) of \(total)", style: .title2)
            MSText("This flow runs on a child coordinator with its own navigation stack.", color: \.secondaryLabel)
            MSProgressBar(value: number, total: total)
            Spacer()
            if isLast {
                MSButton("Finish", isFullWidth: true, action: onFinish)
            } else {
                MSButton("Next", isFullWidth: true, action: onNext)
            }
        }
        .padding(theme.spacing.medium)
        .frame(maxWidth: .infinity, alignment: .leading)
        .msBackground(\.groupedBackground)
        .navigationTitle("Child flow")
        .navigationBarTitleDisplayMode(.inline)
    }
}
