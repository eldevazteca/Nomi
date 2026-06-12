//
//  FilaTransaccionView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftUI

struct FilaTransaccionView: View {
    let transaccion: Transaccion

    var body: some View {
        HStack {
            // Ícono categoría
            Image(systemName: transaccion.categoria.icono)
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(transaccion.tipo == .ingreso ? Color.green : Color.red)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Info
            VStack(alignment: .leading, spacing: 2) {
                Text(transaccion.titulo)
                    .font(.body)
                    .fontWeight(.medium)
                Text(transaccion.categoria.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Monto y fecha
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(transaccion.tipo == .ingreso ? "+" : "-")$\(transaccion.monto, specifier: "%.2f")")
                    .fontWeight(.semibold)
                    .foregroundStyle(transaccion.tipo == .ingreso ? .green : .red)
                Text(transaccion.fecha, format: .dateTime.day().month())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
