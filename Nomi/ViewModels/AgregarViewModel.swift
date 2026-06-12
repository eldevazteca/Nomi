import Combine
import Foundation

class AgregarViewModel: ObservableObject {
    @Published var titulo = ""
    @Published var monto = ""
    @Published var tipo: TipoTransaccion = .gasto
    @Published var categoria: Categoria = .otros
    @Published var fecha = Date.now
    @Published var nota = ""
    @Published var mostrarConfirmacion = false

    var montoValido: Bool {
        !titulo.isEmpty && Double(monto) != nil
    }

    func crearTransaccion() -> Transaccion? {
        guard let montoDouble = Double(monto) else { return nil }

        return Transaccion(
            titulo: titulo,
            monto: montoDouble,
            tipo: tipo,
            categoria: categoria,
            fecha: fecha,
            nota: nota
        )
    }

    func limpiar() {
        titulo = ""
        monto = ""
        tipo = .gasto
        categoria = .otros
        fecha = .now
        nota = ""
        mostrarConfirmacion = false
    }
}
