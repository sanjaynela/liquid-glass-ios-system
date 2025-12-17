import SwiftUI

struct GlassButton: View {
    let title: String
    var systemImage: String? = nil
    var action: () -> Void

    @State private var pressed = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 16, weight: .semibold))
                }
                Text(title)
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .buttonStyle(.plain)
        .glassSurface(
            cornerRadius: 18,
            material: .ultraThinMaterial,
            allowsShadow: true,
            highlightOffset: pressed ? CGSize(width: -10, height: -10) : .zero
        )
        .scaleEffect(pressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.24, dampingFraction: 0.32), value: pressed)
        .onLongPressGesture(minimumDuration: 0, pressing: { isPressing in
            pressed = isPressing
        }, perform: {})
    }
}

#Preview {
    ZStack {
        GlassBackground()
        VStack(spacing: 14) {
            GlassButton(title: "Primary Action", systemImage: "sparkles") { }
            GlassButton(title: "Continue") { }
        }
        .padding(22)
    }
}


