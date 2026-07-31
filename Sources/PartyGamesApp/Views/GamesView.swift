import SwiftUI

struct GamesView: View {
    let games = Game.examples
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Juegos Clásicos")) {
                    ForEach(games) { game in
                        NavigationLink(destination: GameDetailView(game: game)) {
                            HStack {
                                Image(systemName: game.imageName)
                                    .font(.title2)
                                    .frame(width: 50, height: 50)
                                    .foregroundColor(.purple)
                                
                                VStack(alignment: .leading) {
                                    Text(game.name)
                                        .font(.headline)
                                    Text(game.description)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
                
                Section(header: Text("Modos Especiales")) {
                    NavigationLink("Modo Impostor", destination: ImpostorView())
                    NavigationLink("Botella Giratoria", destination: BottleView())
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Party Games RD")
        }
    }
}

struct GameDetailView: View {
    let game: Game
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: game.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .foregroundColor(.purple)
                .padding()
            
            Text(game.name)
                .font(.title)
                .fontWeight(.bold)
            
            Text(game.description)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding()
            
            Button("Play \(game.name)") {
                // TODO: Launch game
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
            
            Spacer()
        }
        .padding()
        .navigationTitle(game.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
