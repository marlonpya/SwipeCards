import SwiftUI

// Contador con número animado: los dígitos "ruedan" al cambiar.
struct ScoreBadge: View {
    let title: String
    let value: Int
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(.title.bold().monospacedDigit())
                .foregroundStyle(color)
                .contentTransition(.numericText(value: Double(value)))
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(minWidth: 80)
    }
}

#Preview {
    ScoreBadge(title: "La sé", value: 3, color: .green)
}
