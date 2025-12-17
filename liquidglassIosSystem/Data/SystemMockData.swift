import SwiftUI

struct SystemSpace: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let color: Color
    let icon: String
}

struct SystemTrend: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let accent: Color
}

struct SystemActivity: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let time: String
    let icon: String
}

enum SystemMockData {
    static let spaces: [SystemSpace] = [
        .init(name: "Design System", description: "Components, tokens, and patterns", color: .purple, icon: "swatchpalette.fill"),
        .init(name: "Focus", description: "Deep work sessions + habits", color: .cyan, icon: "scope"),
        .init(name: "Wellness", description: "Sleep, hydration, activity", color: .mint, icon: "heart.fill"),
        .init(name: "Projects", description: "Milestones and deliverables", color: .blue, icon: "shippingbox.fill"),
        .init(name: "Ideas", description: "Capture, connect, build", color: .orange, icon: "lightbulb.fill"),
        .init(name: "Music", description: "Ambient mixes for flow", color: .pink, icon: "waveform"),
    ]

    static let trends: [SystemTrend] = [
        .init(title: "Glassmorphism, but deeper", subtitle: "Lensing, highlights, and motion", accent: .cyan),
        .init(title: "Aurora gradients", subtitle: "Soft light that feels alive", accent: .indigo),
        .init(title: "Micro‑interactions", subtitle: "Delight without noise", accent: .pink),
        .init(title: "Readable dark UI", subtitle: "Contrast + typographic rhythm", accent: .purple),
    ]

    static let recent: [SystemActivity] = [
        .init(title: "Updated tokens", detail: "Stroke + highlight tuned for dark mode", time: "2m", icon: "sparkles"),
        .init(title: "Built a new card", detail: "Interactive “liquid” surface prototype", time: "18m", icon: "rectangle.inset.filled"),
        .init(title: "Explored trends", detail: "Saved 3 inspirations to your library", time: "1h", icon: "bookmark.fill"),
        .init(title: "Focus session", detail: "42 minutes of deep work", time: "3h", icon: "timer"),
    ]
}


