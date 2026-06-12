//
//  NomiApp.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import SwiftData
import SwiftUI

@main
struct NomiApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Transaccion.self)
    }
}
