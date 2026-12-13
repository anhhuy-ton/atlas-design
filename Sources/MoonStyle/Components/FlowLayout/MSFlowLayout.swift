import SwiftUI

public struct MSFlowLayout: Layout {
    private let spacing: CGFloat

    public init(spacing: CGFloat = MSSpacing.standard.small) {
        self.spacing = spacing
    }

    public func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let arrangement = MSFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: proposal.width ?? .infinity, spacing: spacing)
        return CGSize(width: proposal.width ?? arrangement.size.width, height: arrangement.size.height)
    }

    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let arrangement = MSFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: bounds.width, spacing: spacing)
        for (subview, origin) in zip(subviews, arrangement.origins) {
            subview.place(at: CGPoint(x: bounds.minX + origin.x, y: bounds.minY + origin.y), proposal: .unspecified)
        }
    }
}

#Preview {
    MSFlowLayout {
        ForEach(["Hạng B", "600 câu", "Điểm liệt", "Biển báo", "Sa hình", "Kỹ thuật lái xe"], id: \.self) { title in
            MSText(LocalizedStringKey(title), style: .subheadline)
                .padding(.horizontal, MSSpacing.standard.small)
                .padding(.vertical, MSSpacing.standard.extraSmall)
                .msBackground(\.secondaryGroupedBackground)
        }
    }
    .padding(MSSpacing.standard.medium)
    .msBackground(\.groupedBackground)
}
