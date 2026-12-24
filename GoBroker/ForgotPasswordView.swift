import SwiftUI

struct ForgotPasswordView: View {
    @State private var email = ""
    @State private var showDone = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Forgot Password")
                .font(.title.bold())
            Text("Enter your email and we'll send a reset link if an account exists.")
                .foregroundStyle(.secondary)

            TextField("Email", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)

            Button {
                showDone = true
            } label: {
                Text("Send reset link")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .disabled(email.isEmpty)

            Spacer()
        }
        .padding(24)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Check your email", isPresented: $showDone) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("If an account exists for \(email), a reset link will be sent. (Demo only)")
        }
    }
}
