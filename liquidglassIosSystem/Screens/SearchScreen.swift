import SwiftUI

struct SearchScreen: View {
    @State private var query = ""

    private var filteredSpaces: [SystemSpace] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return SystemMockData.spaces }
        return SystemMockData.spaces.filter {
            $0.name.localizedCaseInsensitiveContains(q) || $0.description.localizedCaseInsensitiveContains(q)
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                GlassSearchBar(text: $query, placeholder: "Search spaces…")
                    .padding(.horizontal, 20)
                    .padding(.top, 10)

                ScrollView {
                    VStack(spacing: 12) {
                        GlassCard(cornerRadius: 28) {
                            HStack {
                                Text("Results")
                                    .font(.headline)
                                Spacer()
                                Text("\(filteredSpaces.count)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        ForEach(filteredSpaces) { space in
                            NavigationLink {
                                SearchResultDetail(space: space)
                            } label: {
                                GlassCard(cornerRadius: 26) {
                                    HStack(spacing: 12) {
                                        Image(systemName: space.icon)
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundStyle(.white)
                                            .frame(width: 40, height: 40)
                                            .background(space.color.opacity(0.75), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(space.name)
                                                .font(.subheadline.weight(.semibold))
                                            Text(space.description)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                                .lineLimit(2)
                                        }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 12, weight: .semibold))
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            .buttonStyle(.plain)
                        }

                        Spacer(minLength: 20)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
                .scrollIndicators(.hidden)
            }
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct SearchResultDetail: View {
    let space: SystemSpace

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
                        Text("Why this exists")
                            .font(.headline)
                        Text("Search needs a real destination screen so the app doesn't feel empty or unfinished.")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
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
    SearchScreen()
}


