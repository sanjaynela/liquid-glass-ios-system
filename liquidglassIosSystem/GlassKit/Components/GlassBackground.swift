import SwiftUI

struct GlassBackground: View {
    var showsAnimatedAccent: Bool = true

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.06, green: 0.07, blue: 0.10),
                    Color(red: 0.02, green: 0.02, blue: 0.03),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            if showsAnimatedAccent {
                TimelineView(.animation) { context in
                    let t = context.date.timeIntervalSinceReferenceDate
                    ZStack {
                        MorphingBlob(phase: t * 0.55, amplitude: 0.14, points: 14)
                            .fill(
                                .linearGradient(
                                    colors: [
                                        .cyan.opacity(0.70),
                                        .blue.opacity(0.45),
                                        .purple.opacity(0.42),
                                        .pink.opacity(0.30),
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 420, height: 420)
                            .blur(radius: 38)
                            .offset(x: 160, y: -260)
                            .opacity(0.55)

                        MorphingBlob(phase: t * 0.38 + 1.7, amplitude: 0.10, points: 12)
                            .fill(
                                .linearGradient(
                                    colors: [
                                        .purple.opacity(0.55),
                                        .indigo.opacity(0.40),
                                        .cyan.opacity(0.24),
                                    ],
                                    startPoint: .topTrailing,
                                    endPoint: .bottomLeading
                                )
                            )
                            .frame(width: 520, height: 520)
                            .blur(radius: 52)
                            .offset(x: -180, y: 220)
                            .opacity(0.45)
                    }
                    .blendMode(.plusLighter)
                }
            }

            Circle()
                .fill(.cyan.opacity(0.25))
                .frame(width: 340, height: 340)
                .blur(radius: 40)
                .offset(x: 140, y: -260)

            Circle()
                .fill(.purple.opacity(0.22))
                .frame(width: 420, height: 420)
                .blur(radius: 55)
                .offset(x: -160, y: 200)

            Circle()
                .fill(.pink.opacity(0.12))
                .frame(width: 260, height: 260)
                .blur(radius: 45)
                .offset(x: 120, y: 260)
        }
    }
}

#Preview {
    GlassBackground()
}


