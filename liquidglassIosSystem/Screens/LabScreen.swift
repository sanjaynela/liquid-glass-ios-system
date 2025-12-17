import SwiftUI

struct LabScreen: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Demos") {
                    NavigationLink {
                        GlassCardDemoScreen()
                    } label: {
                        Label("Glass Card", systemImage: "rectangle.inset.filled")
                    }

                    NavigationLink {
                        MorphingBlobDemoScreen()
                    } label: {
                        Label("Morphing Blob", systemImage: "drop.degreesign.fill")
                    }
                }

                Section("Components") {
                    NavigationLink {
                        ComponentsScreen()
                    } label: {
                        Label("Buttons, fields, sheets", systemImage: "square.stack.3d.up.fill")
                    }
                }

                Section("Notes") {
                    GlassCard(cornerRadius: 24) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Why a Lab tab?")
                                .font(.headline)
                            Text("It keeps experiments discoverable while the main app still feels like a \"real\" product.")
                                .foregroundStyle(.secondary)
                                .font(.subheadline)
                        }
                    }
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                }
            }
            .scrollContentBackground(.hidden)
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationTitle("Lab")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct ComponentsScreen: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                GlassCard(cornerRadius: 28) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Fields")
                            .font(.headline)
                        GlassTextField(placeholder: "Email", text: $email, systemImage: "envelope.fill")
                        GlassTextField(placeholder: "Password", text: $password, systemImage: "lock.fill", isSecure: true)
                    }
                }

                GlassCard(cornerRadius: 28) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Buttons")
                            .font(.headline)
                        GlassButton(title: "Primary", systemImage: "sparkles") { }
                        GlassButton(title: "Secondary", systemImage: "chevron.right") { }
                    }
                }

                GlassCard(cornerRadius: 28) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Sheet")
                            .font(.headline)
                        Text("A quick bottom sheet launcher to validate the glass treatment in modal contexts.")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                        GlassBottomSheetLauncher()
                    }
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
        .navigationTitle("Components")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    LabScreen()
}


