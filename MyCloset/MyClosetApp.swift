import SwiftUI
import SwiftData

@main
struct MyClosetApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ClosetView()
                    .tabItem {
                        Label("Dolabım", systemImage: "tshirt")
                    }

                OutfitsView()
                    .tabItem {
                        Label("Kombinlerim", systemImage: "sparkles")
                    }
                
                SuggestionView()
                    .tabItem {
                        Label("Öneri", systemImage: "dice")
                    }

            }
        }
        .modelContainer(for: [Clothing.self, Outfit.self])
    }
}
