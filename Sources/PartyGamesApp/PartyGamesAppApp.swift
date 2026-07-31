import SwiftUI

@main
struct PartyGamesAppApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                GamesView()
                    .tabItem {
                        Label("Juegos", systemImage: "gamecontroller")
                    }
                
                ImpostorView()
                    .tabItem {
                        Label("Impostor", systemImage: "person.3")
                    }
                
                BottleView()
                    .tabItem {
                        Label("Botella", systemImage: "waterbottle")
                    }
            }
        }
    }
}
