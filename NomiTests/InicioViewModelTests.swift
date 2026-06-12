import XCTest
import Foundation
@testable import Nomi

final class InicioViewModelTests: XCTestCase {

    private func makeTransaccion(titulo: String, monto: Double, tipo: TipoTransaccion, categoria: Categoria, fecha: Date = .now) -> Transaccion {
        Transaccion(titulo: titulo, monto: monto, tipo: tipo, categoria: categoria, fecha: fecha)
    }

    func testBalance_conIngresosYGastos() {
        let hoy = Date.now
        let t = [
            makeTransaccion(titulo: "Sueldo", monto: 5000, tipo: .ingreso, categoria: .otros, fecha: hoy),
            makeTransaccion(titulo: "Comida", monto: 200, tipo: .gasto, categoria: .comida, fecha: hoy),
            makeTransaccion(titulo: "Uber", monto: 150, tipo: .gasto, categoria: .transporte, fecha: hoy),
        ]
        let vm = InicioViewModel(transacciones: t)

        XCTAssertEqual(vm.totalIngresos, 5000)
        XCTAssertEqual(vm.totalGastos, 350)
        XCTAssertEqual(vm.balance, 4650)
    }

    func testBalance_sinTransacciones_esCero() {
        let vm = InicioViewModel(transacciones: [])
        XCTAssertEqual(vm.totalIngresos, 0)
        XCTAssertEqual(vm.totalGastos, 0)
        XCTAssertEqual(vm.balance, 0)
    }

    func testGastosPorCategoria_agrupaCorrectamente() {
        let hoy = Date.now
        let t = [
            makeTransaccion(titulo: "Tacos", monto: 100, tipo: .gasto, categoria: .comida, fecha: hoy),
            makeTransaccion(titulo: "Cine", monto: 80, tipo: .gasto, categoria: .entretenimiento, fecha: hoy),
            makeTransaccion(titulo: "Tortas", monto: 60, tipo: .gasto, categoria: .comida, fecha: hoy),
        ]
        let vm = InicioViewModel(transacciones: t)

        XCTAssertEqual(vm.gastosPorCategoria.count, 2)
        let comida = vm.gastosPorCategoria.first { $0.categoria == .comida }
        XCTAssertEqual(comida?.total, 160)
    }

    func testGastosPorCategoria_ignoraIngresos() {
        let hoy = Date.now
        let t = [
            makeTransaccion(titulo: "Sueldo", monto: 5000, tipo: .ingreso, categoria: .otros, fecha: hoy),
            makeTransaccion(titulo: "Cena", monto: 300, tipo: .gasto, categoria: .comida, fecha: hoy),
        ]
        let vm = InicioViewModel(transacciones: t)

        XCTAssertEqual(vm.gastosPorCategoria.count, 1)
    }

    func testMesActual_filtraSoloEsteMes() {
        let esteMes = Date.now
        let mesPasado = Calendar.current.date(byAdding: .month, value: -1, to: Date.now)!
        let t = [
            makeTransaccion(titulo: "Hoy", monto: 100, tipo: .gasto, categoria: .comida, fecha: esteMes),
            makeTransaccion(titulo: "Pasado", monto: 200, tipo: .gasto, categoria: .comida, fecha: mesPasado),
        ]
        let vm = InicioViewModel(transacciones: t)

        XCTAssertEqual(vm.mesActual.count, 1)
        XCTAssertEqual(vm.mesActual.first?.titulo, "Hoy")
    }

    func testUltimosMovimientos_limitaACinco() {
        let hoy = Date.now
        let t = (1...10).map { i in
            makeTransaccion(titulo: "#\(i)", monto: Double(i), tipo: .gasto, categoria: .comida, fecha: hoy)
        }
        let vm = InicioViewModel(transacciones: t)

        XCTAssertLessThanOrEqual(vm.ultimosMovimientos.count, 5)
    }

    func testGastosPorCategoria_ordenadosDeMayorAMenor() {
        let hoy = Date.now
        let t = [
            makeTransaccion(titulo: "Small", monto: 50, tipo: .gasto, categoria: .comida, fecha: hoy),
            makeTransaccion(titulo: "Big", monto: 500, tipo: .gasto, categoria: .transporte, fecha: hoy),
        ]
        let vm = InicioViewModel(transacciones: t)

        let sorted = vm.gastosPorCategoria
        XCTAssertGreaterThanOrEqual(sorted[0].total, sorted[sorted.count - 1].total)
    }
}
