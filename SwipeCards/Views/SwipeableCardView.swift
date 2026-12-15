import SwiftUI

// Envuelve a CardView y le da "física": se voltea, se arrastra,
// vuelve a su sitio con un resorte o sale volando.
struct SwipeableCardView: View {
    let card: StudyCard
    let onSwipe: (SwipeDirection) -> Void

    @State private var isFlipped = false
    @State private var offset: CGSize = .zero   // cuánto la arrastró el dedo

    // Si se suelta más lejos que esto, la tarjeta sale del mazo
    private let threshold: CGFloat = 120

    var body: some View {
        CardView(card: card, isFlipped: isFlipped)
            .overlay(alignment: .topLeading) { label("LA SÉ", color: .green, visible: offset.width > 40) }
            .overlay(alignment: .topTrailing) { label("REPASAR", color: .orange, visible: offset.width < -40) }
            .offset(offset)
            // Se inclina según el arrastre, como una carta en la mano
            .rotationEffect(.degrees(offset.width / 20))
            .onTapGesture {
                // TODO 1 (parte a): voltea con un resorte
                //   withAnimation(.spring(duration: 0.5, bounce: 0.3)) { isFlipped.toggle() }
                isFlipped.toggle()
            }
            .gesture(drag)
    }

    private var drag: some Gesture {
        DragGesture()
            .onChanged { value in
                // TODO 2: haz que la tarjeta siga al dedo
                //   offset = value.translation
            }
            .onEnded { value in
                // TODO 3: al soltar
                //   - Si abs(value.translation.width) > threshold:
                //       direction = .right si fue a la derecha, si no .left
                //       withAnimation(.easeIn(duration: 0.25)) { offset.width = ±600 }
                //       completion: { onSwipe(direction) }
                //   - Si no: vuelve al centro con un resorte
                //       withAnimation(.spring(response: 0.4, dampingFraction: 0.5)) { offset = .zero }
                offset = .zero
            }
    }

    private func label(_ text: String, color: Color, visible: Bool) -> some View {
        Text(text)
            .font(.headline.weight(.heavy))
            .foregroundStyle(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(color, lineWidth: 3))
            .padding(20)
            .opacity(visible ? 1 : 0)
    }
}

#Preview {
    SwipeableCardView(card: SampleCards.all[1]) { direction in
        print("Deslizó:", direction)
    }
}
