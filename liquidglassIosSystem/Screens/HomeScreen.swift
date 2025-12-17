import SwiftUI

struct HomeScreen: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink {
                        GlassCardDemoScreen()
                    } label: {
                        Label("Glass Card", systemImage: "rectangle.inset.filled")
                    }

                    NavigationLink {
                        MorphingBlobDemoScreen()
                    } label: {
                        Label("Morphing Blob", systemImage: "drop.degreesign.fill")
                    }
                } header: {
                    Text("Demos")
                }
            }
            .scrollContentBackground(.hidden)
            .background {
                GlassBackground()
                    .ignoresSafeArea()
            }
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeScreen()
}


