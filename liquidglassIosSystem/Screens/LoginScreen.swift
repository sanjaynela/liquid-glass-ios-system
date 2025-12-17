import SwiftUI

struct LoginScreen: View {
    @Binding var isLoggedIn: Bool

    @State private var email = ""
    @State private var password = ""
    @State private var rememberMe = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    VStack(spacing: 8) {
                        Text("Liquid Glass System")
                            .font(.largeTitle.weight(.semibold))
                        Text("A fuller demo app shell built from GlassKit surfaces.")
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 34)

                    GlassCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Sign in")
                                .font(.headline)

                            GlassTextField(
                                placeholder: "Email",
                                text: $email,
                                systemImage: "envelope.fill",
                                isSecure: false
                            )

                            GlassTextField(
                                placeholder: "Password",
                                text: $password,
                                systemImage: "lock.fill",
                                isSecure: true
                            )

                            Toggle(isOn: $rememberMe) {
                                Text("Remember me")
                            }
                            .tint(.cyan)
                            .padding(.top, 4)

                            GlassButton(title: "Continue", systemImage: "arrow.right") {
                                isLoggedIn = true
                            }
                            .padding(.top, 6)

                            Button {
                                isLoggedIn = true
                            } label: {
                                Text("Skip for now")
                                    .foregroundStyle(.secondary)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 6)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    GlassCard {
                        HStack(spacing: 12) {
                            Image(systemName: "sparkles")
                                .foregroundStyle(.tint)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Theme note")
                                    .font(.headline)
                                Text("Everything in this app is built from the same glass surface treatment for consistency.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }

                    Spacer(minLength: 18)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .scrollIndicators(.hidden)
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    LoginScreen(isLoggedIn: .constant(false))
}


