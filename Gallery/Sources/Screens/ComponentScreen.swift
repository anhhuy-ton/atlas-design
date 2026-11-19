import SwiftUI

struct ComponentScreen: View {
    let component: GalleryComponent

    var body: some View {
        switch component {
        case .text: TextGallery()
        case .icon: IconGallery()
        case .button: ButtonGallery()
        case .textField: TextFieldGallery()
        case .card: CardGallery()
        case .spinner: SpinnerGallery()
        case .emptyState: EmptyStateGallery()
        case .toast: ToastGallery()
        case .dialog: DialogGallery()
        case .bottomSheet: BottomSheetGallery()
        case .progressBar: ProgressBarGallery()
        case .flowLayout: FlowLayoutGallery()
        }
    }
}
