//
//  HistorialView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftData
import SwiftUI

struct HistorialView: View {
    @Query(sort: \Transaccion.fecha, order: .reverse) private var transacciones: [Transaccion]
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        NavigationStack {
            Group {
                if transacciones.isEmpty {
                    ContentUnavailableView(
                        "Sin transacciones",
                        systemImage: "tray.fill",
                        description: Text("Agrega tu primer ingreso o gasto")
                    )
                } else {
                    List {
                        ForEach(transacciones) { transaccion in
                            FilaTransaccionView(transaccion: transaccion)
                        }
                        .onDelete(perform: eliminar)
                    }
                }
            }
            .navigationTitle("Historial")
            .toolbar {
                EditButton()
            }
        }
    }

    private func eliminar(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(transacciones[index])
        }
    }
}
