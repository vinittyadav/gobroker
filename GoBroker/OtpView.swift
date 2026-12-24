import SwiftUI
import Combine

struct OtpView: View {
    @EnvironmentObject var auth: AuthStore
    let mobile: String

    @State private var otp = ""
    @State private var errorText = ""
    @State private var loading = false
    @State private var seconds = 30

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Verify OTP")
                .font(.title.bold())
            Text("Enter the 6-digit code sent to +91 \(mobile)")
                .foregroundStyle(.secondary)

            TextField("------", text: $otp)
                .keyboardType(.numberPad)
                .textContentType(.oneTimeCode)
                .multilineTextAlignment(.center)
                .font(.title2)
                .textFieldStyle(.roundedBorder)

            if !errorText.isEmpty {
                Text(errorText).foregroundStyle(.red)
            }

            Button(action: verify) {
                Text(loading ? "Verifying..." : "Verify")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .disabled(loading || otp.count != 6)

            Button(seconds > 0 ? "Resend OTP in \(seconds)s" : "Resend OTP") {
                resend()
            }
            .disabled(seconds > 0)
            .frame(maxWidth: .infinity)

            Spacer()
        }
        .padding(24)
        .onReceive(timer) { _ in
            if seconds > 0 { seconds -= 1 }
        }
    }

    func verify() {
        errorText = ""
        loading = true
        Task {
            do {
                let token = try await AuthService.verifyOtp(otp: otp)
                auth.signIn(token: token)
            } catch {
                errorText = error.localizedDescription
                loading = false
            }
        }
    }

    func resend() {
        otp = ""
        errorText = ""
        seconds = 30
        Task { try? await AuthService.sendOtp(mobile: mobile) }
    }
}
