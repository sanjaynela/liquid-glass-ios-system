import SwiftUI

struct MainTabView: View {
    @Binding var isLoggedIn: Bool

    @State private var selection: Tab = .dashboard
    @State private var isExpanded = true
    @Namespace private var navMorph

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selection) {
                DashboardScreen()
                    .tag(Tab.dashboard)

                ExploreScreen()
                    .tag(Tab.explore)

                SearchScreen()
                    .tag(Tab.search)

                ProfileScreen(isLoggedIn: $isLoggedIn)
                    .tag(Tab.profile)

                LabScreen()
                    .tag(Tab.lab)
            }
            .onAppear {
                UITabBar.appearance().isHidden = true
            }
            .safeAreaInset(edge: .bottom) {
                // Reserve space for the floating tab bar so content doesn't scroll underneath
                Color.clear
                    .frame(height: 90)
            }

            GlassFloatingTabBar(
                selection: $selection,
                isExpanded: $isExpanded,
                navMorph: navMorph
            )
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .ignoresSafeArea(.keyboard)
    }
}

enum Tab: Int, Hashable, CaseIterable {
    case dashboard, explore, search, profile, lab

    var title: String {
        switch self {
        case .dashboard: return "Home"
        case .explore: return "Explore"
        case .search: return "Search"
        case .profile: return "Profile"
        case .lab: return "Lab"
        }
    }

    var systemImage: String {
        switch self {
        case .dashboard: return "house.fill"
        case .explore: return "sparkles"
        case .search: return "magnifyingglass"
        case .profile: return "person.fill"
        case .lab: return "testtube.2"
        }
    }
}

private struct GlassFloatingTabBar: View {
    @Binding var selection: Tab
    @Binding var isExpanded: Bool
    let navMorph: Namespace.ID

    var body: some View {
        ZStack {
            if isExpanded {
                HStack(spacing: 18) {
                    ForEach(Tab.allCases, id: \.self) { tab in
                        GlassTabButton(
                            title: tab.title,
                            systemImage: tab.systemImage,
                            isSelected: selection == tab
                        ) {
                            selection = tab
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .transition(.opacity.combined(with: .scale))
            } else {
                Button {
                    withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                        isExpanded = true
                    }
                } label: {
                    Image(systemName: selection.systemImage)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.primary)
                        .frame(width: 46, height: 46)
                }
                .buttonStyle(.plain)
                .transition(.opacity.combined(with: .scale))
            }
        }
        .background {
            Group {
                if isExpanded {
                    Capsule(style: .continuous)
                        .fill(.ultraThinMaterial)
                        .matchedGeometryEffect(id: "tab-surface", in: navMorph)
                } else {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .matchedGeometryEffect(id: "tab-surface", in: navMorph)
                }
            }
            .overlay {
                Group {
                    if isExpanded {
                        Capsule(style: .continuous)
                            .stroke(Color.white.opacity(0.18), lineWidth: 1)
                    } else {
                        Circle()
                            .stroke(Color.white.opacity(0.18), lineWidth: 1)
                    }
                }
            }
            .shadow(color: .black.opacity(0.20), radius: 18, x: 0, y: 10)
        }
        .onTapGesture {
            if isExpanded {
                withAnimation(.spring(response: 0.36, dampingFraction: 0.86)) {
                    isExpanded = false
                }
            }
        }
    }
}

private struct GlassTabButton: View {
    let title: String
    let systemImage: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: systemImage)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(isSelected ? .primary : .secondary)

                Text(title)
                    .font(.caption2)
                    .foregroundStyle(isSelected ? .primary : .secondary)
                    .opacity(isSelected ? 1.0 : 0.85)
            }
            .frame(width: 54)
            .padding(.vertical, 2)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MainTabView(isLoggedIn: .constant(true))
}


