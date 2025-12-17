import SwiftUI

struct GlassCard<Content: View>: View {
    private let cornerRadius: CGFloat
    private let content: Content

    init(cornerRadius: CGFloat = 28, @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(cornerRadius: cornerRadius, material: .ultraThinMaterial, allowsShadow: true)
    }
}

#Preview {
    ZStack {
        GlassBackground()
        VStack(spacing: 16) {
            GlassCard {
                Text("GlassCard")
                    .font(.title3.weight(.semibold))
                Text("This is a simple starter glass surface.")
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 20)
        }
    }
}


