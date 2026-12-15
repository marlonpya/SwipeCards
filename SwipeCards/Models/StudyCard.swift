import Foundation

// Una tarjeta de repaso: adelante el término, atrás la definición.
struct StudyCard: Identifiable, Equatable {
    let id = UUID()
    let term: String
    let definition: String
    let symbol: String      // nombre de un SF Symbol
}

// Hacia dónde se desliza la tarjeta.
enum SwipeDirection {
    case left       // ✗ repasar
    case right      // ✓ la sé
}
