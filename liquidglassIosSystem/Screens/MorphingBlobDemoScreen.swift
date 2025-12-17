import SwiftUI

struct MorphingBlobDemoScreen: View {
    @State private var speed: Double = 1.0
    @State private var amplitude: Double = 0.12
    @State private var size: Double = 240

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                GlassCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Morphing blob")
                            .font(.title3.weight(.semibold))

                        Text("A simple animated shape that reads like liquid behind glass.")
                            .foregroundStyle(.secondary)

                        TimelineView(.animation) { context in
                            let t = context.date.timeIntervalSinceReferenceDate
                            let phase = t * speed
                            ZStack {
                                MorphingBlob(phase: phase, amplitude: amplitude)
                                    .fill(
                                        .linearGradient(
                                            colors: [
                                                .cyan.opacity(0.95),
                                                .blue.opacity(0.85),
                                                .purple.opacity(0.75),
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .blur(radius: 0.8)
                                    .shadow(color: .cyan.opacity(0.22), radius: 26, x: 0, y: 16)
                            }
                            .frame(width: size, height: size)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 6)
                        }
                    }
                }

                GlassCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Controls")
                            .font(.headline)

                        VStack(alignment: .leading) {
                            HStack {
                                Text("Speed")
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text(String(format: "%.2fx", speed))
                                    .monospacedDigit()
                            }
                            Slider(value: $speed, in: 0.2...2.5)
                        }

                        VStack(alignment: .leading) {
                            HStack {
                                Text("Amplitude")
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text(String(format: "%.2f", amplitude))
                                    .monospacedDigit()
                            }
                            Slider(value: $amplitude, in: 0.02...0.22)
                        }

                        VStack(alignment: .leading) {
                            HStack {
                                Text("Size")
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text("\(Int(size))")
                                    .monospacedDigit()
                            }
                            Slider(value: $size, in: 140...320, step: 1)
                        }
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
        .navigationTitle("Morphing Blob")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { MorphingBlobDemoScreen() }
}


