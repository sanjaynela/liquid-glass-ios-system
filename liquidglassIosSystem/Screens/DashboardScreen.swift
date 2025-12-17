import SwiftUI

struct DashboardScreen: View {
    @State private var showSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header

                    heroCard

                    statsRow

                    quickActions

                    recentActivity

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
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSheet = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Open quick settings")
                }
            }
            .sheet(isPresented: $showSheet) {
                QuickSettingsSheet()
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Good evening")
                .foregroundStyle(.secondary)
            Text("Liquid Glass System")
                .font(.title2.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 4)
    }

    private var heroCard: some View {
        GlassCard(cornerRadius: 30) {
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(.cyan.opacity(0.18))
                        .frame(width: 54, height: 54)
                        .blur(radius: 0.2)
                    Image(systemName: "sparkles")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(.tint)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Built to feel alive")
                        .font(.headline)
                    Text("A fuller app shell: tabs, screens, components, and motion — all using the same GlassKit surface.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
            }
        }
    }

    private var statsRow: some View {
        HStack(spacing: 12) {
            statCard(title: "Surfaces", value: "12", icon: "rectangle.inset.filled")
            statCard(title: "Motion", value: "On", icon: "drop.degreesign.fill")
            statCard(title: "Theme", value: "Dark", icon: "moon.stars.fill")
        }
    }

    private func statCard(title: String, value: String, icon: String) -> some View {
        GlassCard(cornerRadius: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .foregroundStyle(.tint)
                    .font(.system(size: 16, weight: .semibold))
                Text(value)
                    .font(.title3.weight(.semibold))
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var quickActions: some View {
        GlassCard(cornerRadius: 28) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Quick actions")
                    .font(.headline)

                HStack(spacing: 12) {
                    NavigationLink {
                        ExploreScreen()
                    } label: {
                        actionPill(title: "Explore", icon: "sparkles")
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        SearchScreen()
                    } label: {
                        actionPill(title: "Search", icon: "magnifyingglass")
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        LabScreen()
                    } label: {
                        actionPill(title: "Lab", icon: "testtube.2")
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func actionPill(title: String, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
            Text(title)
                .font(.subheadline.weight(.semibold))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .glassSurface(cornerRadius: 18, material: .thinMaterial, allowsShadow: false)
    }

    private var recentActivity: some View {
        GlassCard(cornerRadius: 28) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Recent")
                        .font(.headline)
                    Spacer()
                    Text("Today")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 10) {
                    ForEach(SystemMockData.recent.prefix(4)) { item in
                        HStack(spacing: 12) {
                            Image(systemName: item.icon)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.tint)
                                .frame(width: 30)

                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.title)
                                    .font(.subheadline.weight(.semibold))
                                Text(item.detail)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(item.time)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
        }
    }
}

private struct QuickSettingsSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var reduceMotion = false
    @State private var strongerStroke = false

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                GlassCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Quick settings")
                            .font(.title3.weight(.semibold))
                        Text("This is a lightweight sheet just to make the app feel more complete.")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    }
                }

                GlassCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Toggle("Reduce motion (demo)", isOn: $reduceMotion)
                        Toggle("Stronger stroke (demo)", isOn: $strongerStroke)

                        Text("Tip: You can tune the global look via `GlassContainer(style:)`.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .tint(.cyan)
                }

                GlassButton(title: "Done", systemImage: "checkmark") {
                    dismiss()
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.top, 14)
            .padding(.bottom, 30)
        }
        .scrollIndicators(.hidden)
        .background {
            GlassBackground()
                .ignoresSafeArea()
        }
    }
}

#Preview {
    DashboardScreen()
}


