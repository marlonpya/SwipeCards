# SwipeCards · Tarjetas de repaso

**DAM II · Clase 11 · Animaciones e interacciones físicas en SwiftUI** — rama **`clase11-init`** (punto de partida)

La app ya funciona con los botones ✗ y ✓, pero las tarjetas no tienen "física": no giran, no se arrastran y nada rebota. En clase completamos **5 TODOs**. La solución está en la rama [`clase11`](https://github.com/marlonpya/SwipeCards/tree/clase11).

## Los 5 TODOs

Busca `TODO` en Xcode (**⌘⇧F**):

| # | Archivo | Qué hacer |
|---|---|---|
| 1 | `SwipeableCardView` y `CardView` | Voltear con `withAnimation(.spring)` y `rotation3DEffect` |
| 2 | `SwipeableCardView` | `DragGesture`: la tarjeta sigue al dedo |
| 3 | `SwipeableCardView` | Al soltar: sale volando o vuelve con resorte |
| 4 | `FinishedView` | Trofeo que late con `phaseAnimator` |
| 5 | `ScoreBadge` y `DeckView` | Números que ruedan y `.sensoryFeedback` |

Usa el **Canvas** (⌥⌘↩) con los `#Preview` de cada vista para ver las animaciones sin ejecutar toda la app.
## Antes de la clase

1. Clona el repositorio:
   ```bash
   git clone https://github.com/marlonpya/SwipeCards.git
   ```
2. Abre `SwipeCards.xcodeproj` en Xcode 16 o superior.
3. Compila con **⌘B** y ejecuta en un simulador iPhone con **⌘R**.

No usa paquetes externos ni internet: funciona aunque se corte la conexión en el aula. Con tu cuenta Apple gratuita basta.

## Qué es la app

**Tarjetas de repaso** con los términos del curso. Tocas una tarjeta y se voltea para ver la definición. La arrastras a la derecha si **la sabes** y a la izquierda si la tienes que **repasar**. Si la sueltas antes de tiempo, vuelve a su sitio con un resorte. Al terminar el mazo aparece un trofeo animado.

## Del sílabo a SwiftUI

El Tema 11 del sílabo es **UIKit Dynamics** (física en la interfaz). En SwiftUI logramos lo mismo con animaciones de resorte y gestos:

| UIKit Dynamics | SwiftUI (esta clase) |
|---|---|
| `UISnapBehavior` (ir a un punto con rebote) | `withAnimation(.spring(...))` |
| `UIAttachmentBehavior` (arrastrar con el dedo) | `DragGesture` + `.offset` |
| `UIPushBehavior` (lanzar un elemento) | `withAnimation { offset } completion: { }` |
| Animación que se repite | `PhaseAnimator` |
| Respuesta táctil | `.sensoryFeedback` |

## Estructura (MVVM)

```
SwipeCards/
├─ Models/StudyCard.swift        tarjeta + dirección del gesto
├─ Data/SampleCards.swift        10 términos del curso
├─ ViewModels/DeckViewModel.swift  qué tarjeta sigue y los contadores
└─ Views/
   ├─ DeckView.swift             pantalla principal: mazo, contadores, botones
   ├─ SwipeableCardView.swift    voltear y arrastrar (la "física")
   ├─ CardView.swift             la tarjeta con su frente y reverso
   ├─ ScoreBadge.swift           contador con número animado
   └─ FinishedView.swift         trofeo final
```

El ViewModel no sabe nada de animaciones: solo cambia datos. Las vistas deciden **cómo** se animan esos cambios.
