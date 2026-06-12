//
//  HistorialView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftUI

struct HistorialView: View {
    @EnvironmentObject private var persistencia: PersistenciaManager

    private var transaccionesOrdenadas: [Transaccion] {
        persistencia.transacciones.sorted { $0.fecha > $1.fecha }
    }

    var body: some View {
        NavigationStack {
            Group {
                if persistencia.transacciones.isEmpty {
                    if #available(iOS 17, *) {
                        ContentUnavailableView(
                            "Sin transacciones",
                            systemImage: "tray.fill",
                            description: Text("Agrega tu primer ingreso o gasto")
                        )
                    } else {
                        VStack(spacing: 12) {
                            Image(systemName: "tray.fill")
                                .font(.system(size: 48))
                                .foregroundStyle(.secondary)
                            Text("Sin transacciones")
                                .font(.title2)
                                .foregroundStyle(.primary)
                            Text("Agrega tu primer ingreso o gasto")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                } else {
                    List {
                        ForEach(transaccionesOrdenadas) { transaccion in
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
        persistencia.eliminar(offsets: offsets, from: transaccionesOrdenadas)
    }
}
