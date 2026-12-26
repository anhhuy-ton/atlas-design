import AtlasDesign
import SwiftUI

struct OnboardingDemoStep: View {
    @Environment(\.adTheme) private var theme
    let number: Int
    let total: Int
    let onNext: () -> Void
    let onFinish: () -> Void

    private var isLast: Bool {
        number == total
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.large) {
            ADText(verbatim: "Step \(number) of \(total)", style: .title2)
            ADText("This flow runs on a child coordinator with its own navigation stack.", color: \.secondaryLabel)
            ADProgressBar(value: number, total: total)
            Spacer()
            if isLast {
                ADButton("Finish", isFullWidth: true, action: onFinish)
            } else {
                ADButton("Next", isFullWidth: true, action: onNext)
            }
        }
        .padding(theme.spacing.medium)
        .frame(maxWidth: .infinity, alignment: .leading)
        .adBackground(\.groupedBackground)
        .navigationTitle("Child flow")
        .navigationBarTitleDisplayMode(.inline)
    }
}
