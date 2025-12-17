import SwiftUI

/// Centralized styling for the app's "Liquid Glass" surfaces.
/// This stays on shipping SwiftUI APIs (materials + highlights) so it compiles on current SDKs.
struct GlassStyle: Equatable {
    var strokeOpacity: Double = 0.18
    var highlightOpacity: Double = 0.14
    var shadowOpacity: Double = 0.22
    var shadowRadius: CGFloat = 18
    var shadowY: CGFloat = 10
}

private struct GlassStyleKey: EnvironmentKey {
    static let defaultValue = GlassStyle()
}

extension EnvironmentValues {
    var glassStyle: GlassStyle {
        get { self[GlassStyleKey.self] }
        set { self[GlassStyleKey.self] = newValue }
    }
}

struct GlassContainer<Content: View>: View {
    let style: GlassStyle
    let content: Content

    init(style: GlassStyle = GlassStyle(), @ViewBuilder content: () -> Content) {
        self.style = style
        self.content = content()
    }

    var body: some View {
        content.environment(\.glassStyle, style)
    }
}

private struct GlassSurface: ViewModifier {
    let cornerRadius: CGFloat
    let material: Material
    let allowsShadow: Bool
    let highlightOffset: CGSize

    @Environment(\.glassStyle) private var style
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        reduceTransparency
                        ? AnyShapeStyle(Color(.secondarySystemBackground).opacity(colorScheme == .dark ? 0.86 : 0.72))
                        : AnyShapeStyle(material)
                    )
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(style.strokeOpacity), lineWidth: 1)
            }
            .overlay {
                // Soft "lensing" cue: a highlight that can be offset by interaction (drag/press).
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        RadialGradient(
                            colors: [
                                Color.white.opacity(style.highlightOpacity),
                                Color.clear
                            ],
                            center: .topLeading,
                            startRadius: 16,
                            endRadius: 240
                        )
                    )
                    .offset(x: highlightOffset.width, y: highlightOffset.height)
                    .blendMode(.softLight)
                    .allowsHitTesting(false)
            }
            .compositingGroup()
            .shadow(
                color: Color.black.opacity(allowsShadow ? style.shadowOpacity : 0),
                radius: allowsShadow ? style.shadowRadius : 0,
                x: 0,
                y: allowsShadow ? style.shadowY : 0
            )
    }
}

extension View {
    func glassSurface(
        cornerRadius: CGFloat = 22,
        material: Material = .ultraThinMaterial,
        allowsShadow: Bool = true,
        highlightOffset: CGSize = .zero
    ) -> some View {
        modifier(
            GlassSurface(
                cornerRadius: cornerRadius,
                material: material,
                allowsShadow: allowsShadow,
                highlightOffset: highlightOffset
            )
        )
    }
}


