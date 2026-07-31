import SwiftUI

struct BottleView: View {
    @State private var isSpinning = false
    @State private var dare = ""
    @State private var showDare = false
    
    let dares = [
        "Cantar una canción en voz alta.",
        "Hacer 10 sentadillas.",
        "Contar un chiste horrible.",
        "Imitar a un celebrity por 30 segundos.",
        "Enviar un mensaje coqueto al contacto más reciente.",
        "Beber un trago de agua de un sorbo.",
        "Hacer una postura de yoga ridícula.",
        "Llamar a un familiar y decir \"Te quiero\".",
        "Dar un masaje de hombros a la persona a tu derecha.",
        "Contar un secreto que nunca has dicho."
    ]
    
    var body: some View {
        VStack {
            Image(systemName: "bubble.right.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .foregroundColor(.red)
                .rotationEffect(.degrees(isSpinning ? 360 : 0))
                .animation(.linear(duration: 2).repeatForever(autoreverses: false), value: isSpinning)
            
            Button("Girar Botella") {
                isSpinning.toggle()
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    dare = dares.randomElement() ?? ""
                    showDare = true
                    isSpinning = false
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
            .padding()
            
            if showDare && !dare.isEmpty {
                Text(dare)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
        }
        .padding()
        .navigationTitle("Botella Giratoria")
    }
}
