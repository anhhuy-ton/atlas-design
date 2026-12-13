import MoonStyle
import SwiftUI

struct TextFieldGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var nickname = ""
    @State private var disabledValue = "Read only"

    var body: some View {
        GalleryScreen(.textField) {
            GallerySection("Filled") {
                VStack(spacing: theme.spacing.medium) {
                    MSTextField("Name", text: $name, placeholder: "Jane Doe", helperText: "Shown on your profile.")
                        .textContentType(.name)
                    MSTextField(
                        "Email",
                        text: $email,
                        placeholder: "you@example.com",
                        helperText: isEmailInvalid ? "Enter an email address with an @." : "We never share it.",
                        isError: isEmailInvalid
                    )
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    MSTextField("Password", text: $password, placeholder: "At least 8 characters", isSecure: true)
                        .textContentType(.newPassword)
                }
            }
            GallerySection("Plain on a grouped row") {
                MSCard {
                    MSTextField("Nickname", text: $nickname, placeholder: "Nickname", variant: .plain)
                }
            }
            GallerySection("Disabled") {
                MSTextField("Account ID", text: $disabledValue)
                    .disabled(true)
            }
        }
    }

    private var isEmailInvalid: Bool {
        !email.isEmpty && !email.contains("@")
    }
}
