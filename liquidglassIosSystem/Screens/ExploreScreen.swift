import SwiftUI

struct ExploreScreen: View {
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Explore")
                        .font(.title2.weight(.semibold))
                        .padding(.top, 6)

                    Text("Browse a few themed spaces. The goal is density + calm, not empty screens.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)

                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(SystemMockData.spaces) { space in
                            NavigationLink {
                                SpaceDetailScreen(space: space)
                            } label: {
                                SpaceCard(space: space)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    GlassCard(cornerRadius: 28) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Trending")
                                .font(.headline)

                            ForEach(SystemMockData.trends) { trend in
                                HStack(spacing: 12) {
                                    Circle()
                                        .fill(trend.accent.opacity(0.75))
                                        .frame(width: 10, height: 10)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(trend.title)
                                            .font(.subheadline.weight(.semibold))
                                        Text(trend.subtitle)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }

                    Spacer(minLength: 20)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .scrollIndicators(.hidden)
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct SpaceCard: View {
    let space: SystemSpace

    var body: some View {
        GlassCard(cornerRadius: 24) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: space.icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 34, height: 34)
                        .background(space.color.opacity(0.65), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    Spacer()
                }

                Text(space.name)
                    .font(.headline)
                Text(space.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
    }
}

private struct SpaceDetailScreen: View {
    let space: SystemSpace
    @State private var note = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                GlassCard(cornerRadius: 30) {
                    HStack(spacing: 12) {
                        Image(systemName: space.icon)
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 54, height: 54)
                            .background(space.color.opacity(0.75), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                        VStack(alignment: .leading, spacing: 3) {
                            Text(space.name)
                                .font(.title3.weight(.semibold))
                            Text(space.description)
                                .foregroundStyle(.secondary)
                                .font(.subheadline)
                        }
                        Spacer()
                    }
                }

                GlassCard(cornerRadius: 28) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Quick note")
                            .font(.headline)
                        Text("This is a simple detail page to avoid dead-end navigation.")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                        GlassTextField(placeholder: "Add a note…", text: $note, systemImage: "pencil")
                    }
                }

                GlassBottomSheetLauncher()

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
        .navigationTitle(space.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ExploreScreen()
}


