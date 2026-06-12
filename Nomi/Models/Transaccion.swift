//
//  Transaccion.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import Foundation

enum TipoTransaccion: String, Codable, CaseIterable {
    case ingreso = "Ingreso"
    case gasto = "Gasto"
}

enum Categoria: String, Codable, CaseIterable {
    case comida = "Comida"
    case transporte = "Transporte"
    case entretenimiento = "Entretenimiento"
    case salud = "Salud"
    case otros = "Otros"

    var icono: String {
        switch self {
        case .comida: return "fork.knife"
        case .transporte: return "car.fill"
        case .entretenimiento: return "gamecontroller.fill"
        case .salud: return "heart.fill"
        case .otros: return "ellipsis.circle.fill"
        }
    }
}

final class Transaccion: Codable, Identifiable {
    let id: UUID
    var titulo: String
    var monto: Double
    var tipo: TipoTransaccion
    var categoria: Categoria
    var fecha: Date
    var nota: String

    init(
        titulo: String,
        monto: Double,
        tipo: TipoTransaccion,
        categoria: Categoria,
        fecha: Date,
        nota: String = ""
    ) {
        id = UUID()
        self.titulo = titulo
        self.monto = monto
        self.tipo = tipo
        self.categoria = categoria
        self.fecha = fecha
        self.nota = nota
    }
}
