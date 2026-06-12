//
//  NomiApp.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftUI

@main
struct NomiApp: App {
    @StateObject private var persistencia = PersistenciaManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(persistencia)
        }
    }
}
