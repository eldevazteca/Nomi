import Foundation

@Observable
class AgregarViewModel {
    var titulo = ""
    var monto = ""
    var tipo: TipoTransaccion = .gasto
    var categoria: Categoria = .otros
    var fecha = Date.now
    var nota = ""
    var mostrarConfirmacion = false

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
