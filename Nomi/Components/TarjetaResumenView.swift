//
//  TarjetaResumenView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftUI

struct TarjetaResumenView: View {
    let titulo: String
    let monto: Double
    let icono: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icono)
                .font(.title2)
                .foregroundStyle(color)
            Text(titulo)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("$\(monto, specifier: "%.2f")")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
