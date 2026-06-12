//
//  AgregarView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftData
import SwiftUI

struct AgregarView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = AgregarViewModel()

    var body: some View {
        NavigationStack {
            Form {
                Section("Tipo") {
                    Picker("Tipo", selection: $viewModel.tipo) {
                        ForEach(TipoTransaccion.allCases, id: \.self) { t in
                            Text(t.rawValue).tag(t)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Datos") {
                    TextField("Titulo ej. Tacos", text: $viewModel.titulo)
                    TextField("Monto", text: $viewModel.monto)
                        .keyboardType(.decimalPad)
                }

                Section("Categoria") {
                    Picker("Categoria", selection: $viewModel.categoria) {
                        ForEach(Categoria.allCases, id: \.self) { cat in
                            Label(cat.rawValue, systemImage: cat.icono).tag(cat)
                        }
                    }
                }

                Section("Detalle") {
                    DatePicker("Fecha", selection: $viewModel.fecha, displayedComponents: .date)
                    TextField("Nota (opcional)", text: $viewModel.nota)
                }

                Section {
                    Button("Guardar") {
                        guardar()
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(viewModel.montoValido ? .blue : .gray)
                    .disabled(!viewModel.montoValido)
                }
            }
            .navigationTitle("Nueva Transaccion")
            .alert("¡Guardado Correctamente!", isPresented: $viewModel.mostrarConfirmacion) {
                Button("OK") { viewModel.limpiar() }
            }
        }
    }

    private func guardar() {
        guard let transaccion = viewModel.crearTransaccion() else { return }
        modelContext.insert(transaccion)
        viewModel.mostrarConfirmacion = true
    }
}

#Preview {
    AgregarView()
        .modelContainer(for: Transaccion.self, inMemory: true)
}
