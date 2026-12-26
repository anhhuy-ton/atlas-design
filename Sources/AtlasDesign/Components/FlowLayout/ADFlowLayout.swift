import SwiftUI

public struct ADFlowLayout: Layout {
    private let spacing: CGFloat

    public init(spacing: CGFloat = ADSpacing.standard.small) {
        self.spacing = spacing
    }

    public func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let arrangement = ADFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: proposal.width ?? .infinity, spacing: spacing)
        return CGSize(width: proposal.width ?? arrangement.size.width, height: arrangement.size.height)
    }

    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let arrangement = ADFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: bounds.width, spacing: spacing)
        for (subview, origin) in zip(subviews, arrangement.origins) {
            subview.place(at: CGPoint(x: bounds.minX + origin.x, y: bounds.minY + origin.y), proposal: .unspecified)
        }
    }
}

#Preview {
    ADFlowLayout {
        ForEach(["Hạng B", "600 câu", "Điểm liệt", "Biển báo", "Sa hình", "Kỹ thuật lái xe"], id: \.self) { title in
            ADText(LocalizedStringKey(title), style: .subheadline)
                .padding(.horizontal, ADSpacing.standard.small)
                .padding(.vertical, ADSpacing.standard.extraSmall)
                .adBackground(\.secondaryGroupedBackground)
        }
    }
    .padding(ADSpacing.standard.medium)
    .adBackground(\.groupedBackground)
}
