import SwiftUI

struct GlassBottomSheetLauncher: View {
    @State private var isPresented = false

    var body: some View {
        Button {
            isPresented = true
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "chevron.up")
                    .font(.system(size: 14, weight: .semibold))
                Text("Open Glass Sheet")
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
        .glassSurface(cornerRadius: 18, material: .ultraThinMaterial, allowsShadow: true)
        .sheet(isPresented: $isPresented) {
            GlassBottomSheetContent()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .applyGlassPresentationBackgroundIfAvailable()
        }
    }
}

private struct GlassBottomSheetContent: View {
    var body: some View {
        ZStack {
            GlassBackground()
            VStack(alignment: .leading, spacing: 12) {
                Capsule()
                    .frame(width: 44, height: 6)
                    .opacity(0.22)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 10)

                Text("Liquid Glass Sheet")
                    .font(.title3.weight(.semibold))

                Text("Sheets should feel like part of the same floating layer — soft material, a highlight stroke, and just enough shadow.")
                    .foregroundStyle(.secondary)

                Spacer()

                GlassCard {
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .foregroundStyle(.tint)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Tip")
                                .font(.headline)
                            Text("Try dragging the sheet. The background stays “alive”.")
                                .foregroundStyle(.secondary)
                                .font(.subheadline)
                        }
                    }
                }
            }
            .padding(20)
        }
    }
}

private extension View {
    func applyGlassPresentationBackgroundIfAvailable() -> some View {
        if #available(iOS 16.4, *) {
            return self.presentationBackground(.ultraThinMaterial)
        }
        return self
    }
}

#Preview {
    ZStack {
        GlassBackground()
        GlassBottomSheetLauncher()
            .padding(22)
    }
}


