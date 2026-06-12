//
//  ContentView.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            InicioView()
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }

            AgregarView()
                .tabItem {
                    Label("Agregar", systemImage: "plus.circle.fill")
                }

            HistorialView()
                .tabItem {
                    Label("Historial", systemImage: "list.bullet.rectangle.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
