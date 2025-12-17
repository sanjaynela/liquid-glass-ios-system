import SwiftUI

struct GlassCardDemoScreen: View {
    @State private var cornerRadius: Double = 28

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                GlassCard(cornerRadius: cornerRadius) {
                    HStack(spacing: 14) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundStyle(.tint)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Liquid Glass")
                                .font(.title3.weight(.semibold))
                            Text("A frosted surface with a subtle highlight stroke.")
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                GlassCard(cornerRadius: cornerRadius) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Controls")
                            .font(.headline)

                        HStack {
                            Text("Corner radius")
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text("\(Int(cornerRadius))")
                                .monospacedDigit()
                        }

                        Slider(value: $cornerRadius, in: 12...44, step: 1)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.vertical, 22)
        }
        .scrollIndicators(.hidden)
        .background {
            GlassBackground()
                .ignoresSafeArea()
        }
        .navigationTitle("Glass Card")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { GlassCardDemoScreen() }
}


