import SwiftUI

public struct MSZoomableImage: View {
    @Environment(\.msTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding private var isZoomed: Bool
    @State private var scale = MSZoomScale.minimum
    @State private var committedScale = MSZoomScale.minimum
    @State private var offset = CGSize.zero
    @State private var committedOffset = CGSize.zero
    private let image: Image
    private let zoomActionLabel: Text

    public init(image: Image, isZoomed: Binding<Bool>, zoomActionLabel: Text) {
        self.image = image
        self._isZoomed = isZoomed
        self.zoomActionLabel = zoomActionLabel
    }

    public var body: some View {
        GeometryReader { proxy in
            image
                .resizable()
                .scaledToFit()
                .frame(width: proxy.size.width, height: proxy.size.height)
                .scaleEffect(scale)
                .offset(offset)
                .gesture(magnify(in: proxy.size))
                .gesture(pan(in: proxy.size), including: committedScale > MSZoomScale.minimum ? .all : .subviews)
                .onTapGesture(count: 2) { toggleZoom(in: proxy.size) }
                .accessibilityAction(named: zoomActionLabel) { toggleZoom(in: proxy.size) }
        }
        .onChange(of: scale) { _, newValue in isZoomed = MSZoomScale.isZoomed(newValue) }
    }

    private var settle: Animation? {
        theme.motion.animation(\.standard, reduceMotion: reduceMotion)
    }

    private func magnify(in size: CGSize) -> some Gesture {
        MagnifyGesture()
            .onChanged { value in
                let proposed = committedScale * value.magnification
                scale = min(max(proposed, MSZoomScale.minimum * MSZoomScale.overshoot), MSZoomScale.maximum)
            }
            .onEnded { _ in
                withAnimation(settle) {
                    scale = MSZoomScale.clamped(scale)
                    commit(in: size)
                }
            }
    }

    private func pan(in size: CGSize) -> some Gesture {
        DragGesture(minimumDistance: 1)
            .onChanged { value in
                guard committedScale > MSZoomScale.minimum else { return }
                offset = CGSize(
                    width: committedOffset.width + value.translation.width,
                    height: committedOffset.height + value.translation.height
                )
            }
            .onEnded { _ in
                guard committedScale > MSZoomScale.minimum else { return }
                withAnimation(settle) { commit(in: size) }
            }
    }

    private func toggleZoom(in size: CGSize) {
        withAnimation(settle) {
            scale = MSZoomScale.toggled(from: committedScale)
            commit(in: size)
        }
    }

    private func commit(in size: CGSize) {
        committedScale = scale
        offset = MSZoomScale.clampedOffset(offset, scale: scale, in: size)
        committedOffset = offset
    }
}

#Preview {
    @Previewable @State var isZoomed = false
    MSZoomableImage(
        image: Image(systemName: "car.side.fill"),
        isZoomed: $isZoomed,
        zoomActionLabel: Text(verbatim: "Zoom")
    )
    .padding(MSSpacing.standard.medium)
    .msBackground(\.groupedBackground)
}
