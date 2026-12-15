import Foundation

// Términos del curso para repasar (sin internet: todo está en la app).
enum SampleCards {
    static let all: [StudyCard] = [
        StudyCard(term: "@State", definition: "Guarda un valor dentro de la vista. Cuando cambia, SwiftUI vuelve a dibujarla.", symbol: "square.and.pencil"),
        StudyCard(term: "@Observable", definition: "Convierte una clase en observable: las vistas que leen sus propiedades se actualizan solas.", symbol: "eye"),
        StudyCard(term: "MVVM", definition: "Model, View, ViewModel: la vista muestra, el ViewModel decide y el modelo guarda los datos.", symbol: "square.stack.3d.up"),
        StudyCard(term: "NavigationStack", definition: "Contenedor que permite ir de una pantalla a otra con NavigationLink.", symbol: "arrow.right.square"),
        StudyCard(term: "LazyVGrid", definition: "Cuadrícula vertical que crea las celdas solo cuando aparecen en pantalla.", symbol: "square.grid.2x2"),
        StudyCard(term: "async / await", definition: "Permite esperar una tarea lenta, como una descarga, sin congelar la interfaz.", symbol: "hourglass"),
        StudyCard(term: "Codable", definition: "Protocolo para convertir un struct en JSON y de vuelta.", symbol: "curlybraces"),
        StudyCard(term: "URLSession", definition: "Clase de Apple para hacer peticiones HTTP a una API.", symbol: "network"),
        StudyCard(term: "Firestore", definition: "Base de datos en la nube de Firebase que avisa los cambios en tiempo real.", symbol: "flame"),
        StudyCard(term: "withAnimation", definition: "Anima los cambios de estado que ocurren dentro de su bloque.", symbol: "sparkles")
    ]
}
