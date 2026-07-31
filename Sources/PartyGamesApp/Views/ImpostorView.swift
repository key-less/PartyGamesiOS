import SwiftUI

struct ImpostorView: View {
    @State private var players = ["Ana", "Juan", "Luis", "María", "Carlos"]
    @State private var impostor = ""
    @State private var showResult = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Modo Impostor")
                .font(.largeTitle)
                .padding()
            
            Text("Jugadores: \(players.joined(separator: ", "))")
                .font(.title2)
            
            Button("Seleccionar Impostor") {
                impostor = players.randomElement() ?? ""
                showResult = true
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            
            if showResult && !impostor.isEmpty {
                Text("¡El impostor es: \(impostor)!")
                    .font(.title)
                    .foregroundColor(.red)
                    .padding()
            }
            
            Spacer()
        }
        .padding()
    }
}
