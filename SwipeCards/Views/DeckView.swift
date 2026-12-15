import SwiftUI

// Pantalla principal: el mazo de tarjetas, los contadores y los botones.
struct DeckView: View {
    @State private var viewModel = DeckViewModel()

    var body: some View {
        VStack(spacing: 24) {
            header

            if viewModel.isFinished {
                FinishedView(known: viewModel.knownCount, review: viewModel.reviewCount) {
                    withAnimation(.spring(duration: 0.6, bounce: 0.3)) {
                        viewModel.restart()
                    }
                }
                .transition(.scale.combined(with: .opacity))
            } else {
                deck
                buttons
            }
            Spacer(minLength: 0)
        }
        .padding()
        // TODO 5 (parte b): vibración corta cuando cambia un contador (en un iPhone real)
        //   .sensoryFeedback(.success, trigger: viewModel.knownCount)
        //   .sensoryFeedback(.warning, trigger: viewModel.reviewCount)
    }

    private var header: some View {
        VStack(spacing: 12) {
            Text("Repaso iOS")
                .font(.largeTitle.bold())
            if !viewModel.isFinished {
                Text("Tarjeta \(viewModel.currentNumber) de \(viewModel.total)")
                    .foregroundStyle(.secondary)
            }
            HStack {
                ScoreBadge(title: "Repasar", value: viewModel.reviewCount, color: .orange)
                ScoreBadge(title: "La sé", value: viewModel.knownCount, color: .green)
            }
        }
    }

    // Se ven 3 tarjetas apiladas; solo la de arriba se puede tocar.
    private var deck: some View {
        let visible = Array(viewModel.cards.prefix(3).enumerated())
        return ZStack {
            ForEach(visible.reversed(), id: \.element.id) { index, card in
                SwipeableCardView(card: card) { direction in
                    swipe(direction)
                }
                // Las de atrás se ven un poco más pequeñas y más abajo
                .scaleEffect(1 - CGFloat(index) * 0.05)
                .offset(y: CGFloat(index) * 14)
                .allowsHitTesting(index == 0)
                .transition(.scale(scale: 0.8).combined(with: .opacity))
            }
        }
        .frame(height: 440)
    }

    private var buttons: some View {
        HStack(spacing: 48) {
            Button { swipe(.left) } label: {
                Image(systemName: "xmark")
                    .font(.title.bold())
                    .frame(width: 64, height: 64)
            }
            .buttonStyle(.bordered)
            .tint(.orange)
            .clipShape(.circle)
            .accessibilityLabel("Repasar")

            Button { swipe(.right) } label: {
                Image(systemName: "checkmark")
                    .font(.title.bold())
                    .frame(width: 64, height: 64)
            }
            .buttonStyle(.bordered)
            .tint(.green)
            .clipShape(.circle)
            .accessibilityLabel("La sé")
        }
    }

    // Saca la tarjeta con un resorte: las de atrás suben a su lugar
    private func swipe(_ direction: SwipeDirection) {
        withAnimation(.spring(duration: 0.4, bounce: 0.3)) {
            viewModel.swipe(direction)
        }
    }
}

#Preview {
    DeckView()
}
