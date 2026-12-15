import SwiftUI

// Pantalla final: un trofeo que "late" sin parar con PhaseAnimator.
struct FinishedView: View {
    let known: Int
    let review: Int
    let onRestart: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 90))
                .foregroundStyle(.yellow)
                // TODO 4: haz que el trofeo "lata" sin parar con PhaseAnimator
                //   .phaseAnimator([false, true]) { content, phase in
                //       content
                //           .scaleEffect(phase ? 1.15 : 1)
                //           .rotationEffect(.degrees(phase ? 8 : -8))
                //   } animation: { _ in
                //       .spring(duration: 0.6, bounce: 0.5)
                //   }
            Text("¡Terminaste el mazo!")
                .font(.title.bold())
            Text("Sabes \(known) y vas a repasar \(review).")
                .foregroundStyle(.secondary)
            Button("Repasar de nuevo", systemImage: "arrow.counterclockwise", action: onRestart)
                .buttonStyle(.borderedProminent)
        }
        .padding(32)
    }
}

#Preview {
    FinishedView(known: 7, review: 3) {}
}
