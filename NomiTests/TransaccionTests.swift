import XCTest
import Foundation
@testable import Nomi

final class TransaccionTests: XCTestCase {

    func testInit_asignaValoresCorrectamente() {
        let fecha = Date.now
        let t = Transaccion(
            titulo: "Tacos",
            monto: 150.0,
            tipo: .gasto,
            categoria: .comida,
            fecha: fecha,
            nota: "Cena"
        )

        XCTAssertEqual(t.titulo, "Tacos")
        XCTAssertEqual(t.monto, 150.0)
        XCTAssertEqual(t.tipo, .gasto)
        XCTAssertEqual(t.categoria, .comida)
        XCTAssertEqual(t.fecha, fecha)
        XCTAssertEqual(t.nota, "Cena")
    }

    func testInit_conNotaDefault() {
        let t = Transaccion(
            titulo: "Salario",
            monto: 10000.0,
            tipo: .ingreso,
            categoria: .otros,
            fecha: .now
        )

        XCTAssertEqual(t.nota, "")
    }

    func testInit_generaUUID() {
        let t1 = Transaccion(titulo: "A", monto: 1, tipo: .ingreso, categoria: .otros, fecha: .now)
        let t2 = Transaccion(titulo: "B", monto: 2, tipo: .gasto, categoria: .comida, fecha: .now)

        XCTAssertNotEqual(t1.id, t2.id)
    }
}

final class TipoTransaccionTests: XCTestCase {

    func testAllCases_contieneIngresoYGasto() {
        XCTAssertEqual(TipoTransaccion.allCases.count, 2)
        XCTAssertTrue(TipoTransaccion.allCases.contains(.ingreso))
        XCTAssertTrue(TipoTransaccion.allCases.contains(.gasto))
    }

    func testRawValues_sonCorrectos() {
        XCTAssertEqual(TipoTransaccion.ingreso.rawValue, "Ingreso")
        XCTAssertEqual(TipoTransaccion.gasto.rawValue, "Gasto")
    }
}

final class CategoriaTests: XCTestCase {

    func testAllCases_contieneTodasLasCategorias() {
        XCTAssertEqual(Categoria.allCases.count, 5)
    }

    func testIconos_sonSFSymbols() {
        XCTAssertEqual(Categoria.comida.icono, "fork.knife")
        XCTAssertEqual(Categoria.transporte.icono, "car.fill")
        XCTAssertEqual(Categoria.entretenimiento.icono, "gamecontroller.fill")
        XCTAssertEqual(Categoria.salud.icono, "heart.fill")
        XCTAssertEqual(Categoria.otros.icono, "ellipsis.circle.fill")
    }
}
