import XCTest
import Foundation
@testable import Nomi

final class AgregarViewModelTests: XCTestCase {

    func testMontoValido_conDatosCorrectos() {
        let vm = AgregarViewModel()
        vm.titulo = "Tacos"
        vm.monto = "150"

        XCTAssertTrue(vm.montoValido)
    }

    func testMontoValido_sinTitulo_esInvalido() {
        let vm = AgregarViewModel()
        vm.titulo = ""
        vm.monto = "150"

        XCTAssertFalse(vm.montoValido)
    }

    func testMontoValido_sinMonto_esInvalido() {
        let vm = AgregarViewModel()
        vm.titulo = "Tacos"
        vm.monto = ""

        XCTAssertFalse(vm.montoValido)
    }

    func testMontoValido_montoNoNumerico_esInvalido() {
        let vm = AgregarViewModel()
        vm.titulo = "Tacos"
        vm.monto = "abc"

        XCTAssertFalse(vm.montoValido)
    }

    func testCrearTransaccion_retornaTransaccion() throws {
        let vm = AgregarViewModel()
        vm.titulo = "Salario"
        vm.monto = "10000"
        vm.tipo = .ingreso
        vm.categoria = .otros

        let t = try XCTUnwrap(vm.crearTransaccion())

        XCTAssertEqual(t.titulo, "Salario")
        XCTAssertEqual(t.monto, 10000)
        XCTAssertEqual(t.tipo, .ingreso)
    }

    func testCrearTransaccion_conMontoInvalido_retornaNil() {
        let vm = AgregarViewModel()
        vm.titulo = "Test"
        vm.monto = "no-un-numero"

        XCTAssertNil(vm.crearTransaccion())
    }

    func testLimpiar_reseteaTodo() {
        let vm = AgregarViewModel()
        vm.titulo = "Tacos"
        vm.monto = "150"
        vm.tipo = .gasto
        vm.categoria = .comida
        vm.nota = "Cena"
        vm.mostrarConfirmacion = true

        vm.limpiar()

        XCTAssertEqual(vm.titulo, "")
        XCTAssertEqual(vm.monto, "")
        XCTAssertEqual(vm.tipo, .gasto)
        XCTAssertEqual(vm.categoria, .otros)
        XCTAssertEqual(vm.nota, "")
        XCTAssertFalse(vm.mostrarConfirmacion)
    }

    func testValoresIniciales_sonCorrectos() {
        let vm = AgregarViewModel()

        XCTAssertEqual(vm.titulo, "")
        XCTAssertEqual(vm.monto, "")
        XCTAssertEqual(vm.tipo, .gasto)
        XCTAssertEqual(vm.categoria, .otros)
        XCTAssertEqual(vm.nota, "")
        XCTAssertFalse(vm.mostrarConfirmacion)
    }
}
