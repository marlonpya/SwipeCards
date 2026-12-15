# SwipeCards · Tarjetas de repaso

**DAM II · Clase 11 · Animaciones e interacciones físicas en SwiftUI** — rama **`clase11`** (clase terminada)

Esta rama tiene los 5 TODOs resueltos. El punto de partida está en [`clase11-init`](https://github.com/marlonpya/SwipeCards/tree/clase11-init) (rama por defecto).

## Reto para casa

1. Agrega un botón **Deshacer** que regrese la última tarjeta al mazo (pista: guarda las tarjetas quitadas en el ViewModel).
2. Haz que la tarjeta "tiemble" si la sueltas casi al límite, con `KeyframeAnimator`.

La vibración de `.sensoryFeedback` solo se siente en un iPhone real; en el simulador no hace nada.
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
