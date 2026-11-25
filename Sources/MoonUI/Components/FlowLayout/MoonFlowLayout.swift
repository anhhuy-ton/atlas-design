import SwiftUI

public struct MoonFlowLayout: Layout {
    private let spacing: CGFloat

    public init(spacing: CGFloat = MoonSpacing.standard.small) {
        self.spacing = spacing
    }

    public func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let arrangement = MoonFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: proposal.width ?? .infinity, spacing: spacing)
        return CGSize(width: proposal.width ?? arrangement.size.width, height: arrangement.size.height)
    }

    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let arrangement = MoonFlowArrangement(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, maxWidth: bounds.width, spacing: spacing)
        for (subview, origin) in zip(subviews, arrangement.origins) {
            subview.place(at: CGPoint(x: bounds.minX + origin.x, y: bounds.minY + origin.y), proposal: .unspecified)
        }
    }
}

#Preview {
    MoonFlowLayout {
        ForEach(["Hạng B", "600 câu", "Điểm liệt", "Biển báo", "Sa hình", "Kỹ thuật lái xe"], id: \.self) { title in
            MoonText(LocalizedStringKey(title), style: .subheadline)
                .padding(.horizontal, MoonSpacing.standard.small)
                .padding(.vertical, MoonSpacing.standard.extraSmall)
                .moonBackground(\.secondaryGroupedBackground)
        }
    }
    .padding(MoonSpacing.standard.medium)
    .moonBackground(\.groupedBackground)
}
