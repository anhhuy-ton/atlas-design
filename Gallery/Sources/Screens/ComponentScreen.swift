import SwiftUI

struct ComponentScreen: View {
    let component: GalleryComponent

    var body: some View {
        switch component {
        case .tokens: TokensGallery()
        case .nativeControls: NativeControlsGallery()
        case .text: TextGallery()
        case .icon: IconGallery()
        case .iconTile: IconTileGallery()
        case .button: ButtonGallery()
        case .textField: TextFieldGallery()
        case .card: CardGallery()
        case .choiceRow: ChoiceRowGallery()
        case .listRow: ListRowGallery()
        case .avatar: AvatarGallery()
        case .chip: ChipGallery()
        case .badge: BadgeGallery()
        case .banner: BannerGallery()
        case .placeholder: PlaceholderGallery()
        case .emptyState: EmptyStateGallery()
        case .toast: ToastGallery()
        case .dialog: DialogGallery()
        case .bottomSheet: BottomSheetGallery()
        case .progressBar: ProgressBarGallery()
        case .progressRing: ProgressRingGallery()
        case .flowLayout: FlowLayoutGallery()
        case .zoomableImage: ZoomableImageGallery()
        case .coordinator: CoordinatorGallery()
        }
    }
}
