import SwiftUI

/// A simple morphing "blob" shape. It's not physically accurate, but it reads well as a liquid accent.
struct MorphingBlob: Shape {
    var phase: Double
    var amplitude: Double = 0.10
    var points: Int = 12

    var animatableData: Double {
        get { phase }
        set { phase = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let base = min(rect.width, rect.height) * 0.42
        let n = max(6, points)

        var radii: [CGFloat] = []
        radii.reserveCapacity(n)
        for i in 0..<n {
            let t = Double(i) / Double(n) * (2 * Double.pi)
            let wobble =
                sin(phase + t * 1.0) * 0.55 +
                sin(phase * 0.7 + t * 2.0) * 0.30 +
                sin(phase * 1.3 + t * 3.0) * 0.15
            let r = base * (1 + CGFloat(amplitude * wobble))
            radii.append(r)
        }

        var pts: [CGPoint] = []
        pts.reserveCapacity(n)
        for i in 0..<n {
            let angle = Double(i) / Double(n) * (2 * Double.pi)
            let r = radii[i]
            pts.append(
                CGPoint(
                    x: center.x + r * CGFloat(Darwin.cos(angle)),
                    y: center.y + r * CGFloat(Darwin.sin(angle))
                )
            )
        }

        func mid(_ a: CGPoint, _ b: CGPoint) -> CGPoint {
            CGPoint(x: (a.x + b.x) * 0.5, y: (a.y + b.y) * 0.5)
        }

        var path = Path()
        guard let first = pts.first else { return path }

        path.move(to: mid(first, pts[1 % n]))
        for i in 1..<n + 1 {
            let p0 = pts[(i - 1 + n) % n]
            let p1 = pts[i % n]
            let m = mid(p0, p1)
            path.addQuadCurve(to: m, control: p0)
        }
        path.closeSubpath()
        return path
    }
}

#Preview {
    ZStack {
        GlassBackground()
        MorphingBlob(phase: 1.2)
            .fill(.linearGradient(colors: [.cyan, .blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
            .frame(width: 240, height: 240)
            .blur(radius: 0.5)
    }
}


