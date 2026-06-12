
//
//  InicioView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import Charts
import SwiftUI

struct InicioView: View {
    @EnvironmentObject private var persistencia: PersistenciaManager

    private var viewModel: InicioViewModel {
        InicioViewModel(transacciones: persistencia.transacciones)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    VStack(spacing: 4) {
                        Text("Balance del mes")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("$\(viewModel.balance, specifier: "%.2f")")
                            .font(.system(size: 44, weight: .bold))
                            .foregroundStyle(viewModel.balance >= 0 ? .green : .red)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    HStack(spacing: 12) {
                        TarjetaResumenView(
                            titulo: "Ingresos",
                            monto: viewModel.totalIngresos,
                            icono: "arrow.down.circle.fill",
                            color: .green
                        )
                        TarjetaResumenView(
                            titulo: "Gastos",
                            monto: viewModel.totalGastos,
                            icono: "arrow.up.circle.fill",
                            color: .red
                        )
                    }

                    if !viewModel.gastosPorCategoria.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Gastos por categoría")
                                .font(.headline)
                                .padding(.horizontal, 4)

                            Chart(viewModel.gastosPorCategoria, id: \.categoria) { item in
                                if #available(iOS 17, *) {
                                    SectorMark(
                                        angle: .value("Total", item.total),
                                        innerRadius: .ratio(0.55),
                                        angularInset: 2
                                    )
                                    .foregroundStyle(by: .value("Categoría", item.categoria.rawValue))
                                    .cornerRadius(4)
                                } else {
                                    BarMark(
                                        x: .value("Total", item.total),
                                        y: .value("Categoría", item.categoria.rawValue)
                                    )
                                    .foregroundStyle(by: .value("Categoría", item.categoria.rawValue))
                                    .cornerRadius(4)
                                }
                            }
                            .frame(height: 220)
                            .chartLegend(position: .bottom, alignment: .center)
                        }
                        .padding()
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                    if !viewModel.mesActual.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Últimos movimientos")
                                .font(.headline)
                                .padding(.horizontal, 4)

                            ForEach(viewModel.ultimosMovimientos) { transaccion in
                                FilaTransaccionView(transaccion: transaccion)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(.ultraThinMaterial)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("¡Bienvenido a Nomi!")
        }
    }
}
