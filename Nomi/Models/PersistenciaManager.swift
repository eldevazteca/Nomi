import Combine
import Foundation

class PersistenciaManager: ObservableObject {
    @Published var transacciones: [Transaccion] = []

    private var archivoURL: URL {
        let documentos = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentos.appendingPathComponent("transacciones.json")
    }

    init() {
        cargar()
    }

    func cargar() {
        guard let data = try? Data(contentsOf: archivoURL),
              let transacciones = try? JSONDecoder().decode([Transaccion].self, from: data)
        else { return }
        self.transacciones = transacciones
    }

    func guardar() {
        guard let data = try? JSONEncoder().encode(transacciones) else { return }
        try? data.write(to: archivoURL, options: .atomic)
    }

    func agregar(_ transaccion: Transaccion) {
        transacciones.append(transaccion)
        guardar()
    }

    func eliminar(_ transaccion: Transaccion) {
        transacciones.removeAll { $0.id == transaccion.id }
        guardar()
    }

    func eliminar(offsets: IndexSet, from array: [Transaccion]) {
        for index in offsets {
            let t = array[index]
            transacciones.removeAll { $0.id == t.id }
        }
        guardar()
    }
}
