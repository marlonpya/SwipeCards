import SwiftUI

// La tarjeta: adelante el término, atrás la definición.
// Para voltearla la giramos 180° sobre el eje Y, como una carta real.
struct CardView: View {
    let card: StudyCard
    let isFlipped: Bool

    var body: some View {
        ZStack {
            front
                .opacity(isFlipped ? 0 : 1)
            back
                .opacity(isFlipped ? 1 : 0)
                // TODO 1 (parte b): gira la cara de atrás 180° para que su texto no se vea al revés
                //   .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        }
        .frame(width: 300, height: 400)
        .background(.background, in: .rect(cornerRadius: 24))
        .overlay(RoundedRectangle(cornerRadius: 24).stroke(.quaternary, lineWidth: 1))
        .shadow(color: .black.opacity(0.15), radius: 12, y: 6)
        // TODO 1 (parte c): gira toda la tarjeta. 0° muestra el frente, 180° el reverso
        //   .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0),
        //                     perspective: 0.6)
    }

    private var front: some View {
        VStack(spacing: 20) {
            Image(systemName: card.symbol)
                .font(.system(size: 56))
                .foregroundStyle(.tint)
            Text(card.term)
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)
            Text("Toca para ver la definición")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(24)
    }

    private var back: some View {
        VStack(spacing: 16) {
            Text(card.term)
                .font(.headline)
                .foregroundStyle(.tint)
            Text(card.definition)
                .font(.title3)
                .multilineTextAlignment(.center)
        }
        .padding(28)
    }
}

#Preview("Frente") {
    CardView(card: SampleCards.all[0], isFlipped: false)
}

#Preview("Reverso") {
    CardView(card: SampleCards.all[0], isFlipped: true)
}
