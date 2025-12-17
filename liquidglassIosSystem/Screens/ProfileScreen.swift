import SwiftUI

struct ProfileScreen: View {
    @Binding var isLoggedIn: Bool

    @State private var notifications = true
    @State private var haptics = true
    @State private var highContrast = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    GlassCard(cornerRadius: 30) {
                        HStack(spacing: 12) {
                            Circle()
                                .fill(.cyan.opacity(0.35))
                                .frame(width: 56, height: 56)
                                .overlay {
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 22, weight: .semibold))
                                        .foregroundStyle(.primary)
                                }

                            VStack(alignment: .leading, spacing: 3) {
                                Text("Sanjay")
                                    .font(.title3.weight(.semibold))
                                Text("Liquid Glass enthusiast")
                                    .foregroundStyle(.secondary)
                                    .font(.subheadline)
                            }
                            Spacer()
                        }
                    }

                    GlassCard(cornerRadius: 28) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Preferences")
                                .font(.headline)

                            Toggle("Notifications", isOn: $notifications)
                            Toggle("Haptics", isOn: $haptics)
                            Toggle("High contrast (demo)", isOn: $highContrast)

                            Text("These toggles are local demo state — here mainly to make the screen feel complete.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .tint(.cyan)
                    }

                    GlassCard(cornerRadius: 28) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("About")
                                .font(.headline)
                            Text("This project keeps the liquid‑glass vibe via consistent surfaces, highlights, and motion accents.")
                                .foregroundStyle(.secondary)
                                .font(.subheadline)
                        }
                    }

                    GlassButton(title: "Sign out", systemImage: "rectangle.portrait.and.arrow.right") {
                        isLoggedIn = false
                    }

                    Spacer(minLength: 20)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .padding(.top, 14)
                .padding(.bottom, 20)
            }
            .scrollIndicators(.hidden)
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ProfileScreen(isLoggedIn: .constant(true))
}


