import Foundation

struct InicioViewModel {
    private let transacciones: [Transaccion]

    init(transacciones: [Transaccion]) {
        self.transacciones = transacciones
    }

    var mesActual: [Transaccion] {
        let calendar = Calendar.current
        return transacciones.filter {
            calendar.isDate($0.fecha, equalTo: .now, toGranularity: .month)
        }
    }

    var totalIngresos: Double {
        mesActual.filter { $0.tipo == .ingreso }.reduce(0) { $0 + $1.monto }
    }

    var totalGastos: Double {
        mesActual.filter { $0.tipo == .gasto }.reduce(0) { $0 + $1.monto }
    }

    var balance: Double {
        totalIngresos - totalGastos
    }

    var gastosPorCategoria: [(categoria: Categoria, total: Double)] {
        let gastos = mesActual.filter { $0.tipo == .gasto }
        let agrupados = Dictionary(grouping: gastos, by: { $0.categoria })
        return agrupados.map { (categoria: $0.key, total: $0.value.reduce(0) { $0 + $1.monto }) }
            .sorted { $0.total > $1.total }
    }

    var ultimosMovimientos: [Transaccion] {
        Array(mesActual.sorted { $0.fecha > $1.fecha }.prefix(5))
    }
}
