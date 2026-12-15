import Foundation
import Observation

// ViewModel del mazo (MVVM): decide qué tarjeta sigue y lleva la cuenta.
// Las animaciones NO van aquí: son trabajo de las vistas.
@Observable
final class DeckViewModel {
    private(set) var cards: [StudyCard]
    private(set) var knownCount = 0      // tarjetas que ya sé (→)
    private(set) var reviewCount = 0     // tarjetas para repasar (←)

    private let allCards: [StudyCard]

    init(cards: [StudyCard] = SampleCards.all) {
        self.allCards = cards
        self.cards = cards
    }

    var total: Int { allCards.count }
    var isFinished: Bool { cards.isEmpty }
    var currentNumber: Int { min(total - cards.count + 1, total) }

    // Saca la tarjeta de arriba y suma en su contador.
    func swipe(_ direction: SwipeDirection) {
        guard !cards.isEmpty else { return }
        cards.removeFirst()
        switch direction {
        case .right: knownCount += 1
        case .left: reviewCount += 1
        }
    }

    // Vuelve a empezar con el mazo completo.
    func restart() {
        cards = allCards
        knownCount = 0
        reviewCount = 0
    }
}
