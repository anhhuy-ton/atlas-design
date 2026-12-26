import AtlasDesign
import SwiftUI

struct TextFieldGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var nickname = ""
    @State private var disabledValue = "Read only"

    var body: some View {
        GalleryScreen(.textField) {
            GallerySection("Filled") {
                VStack(spacing: theme.spacing.medium) {
                    ADTextField("Name", text: $name, placeholder: "Jane Doe", helperText: "Shown on your profile.")
                        .textContentType(.name)
                    ADTextField(
                        "Email",
                        text: $email,
                        placeholder: "you@example.com",
                        helperText: isEmailInvalid ? "Enter an email address with an @." : "We never share it.",
                        isError: isEmailInvalid
                    )
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    ADTextField("Password", text: $password, placeholder: "At least 8 characters", isSecure: true)
                        .textContentType(.newPassword)
                }
            }
            GallerySection("Plain on a grouped row") {
                ADCard {
                    ADTextField("Nickname", text: $nickname, placeholder: "Nickname", variant: .plain)
                }
            }
            GallerySection("Disabled") {
                ADTextField("Account ID", text: $disabledValue)
                    .disabled(true)
            }
        }
    }

    private var isEmailInvalid: Bool {
        !email.isEmpty && !email.contains("@")
    }
}
