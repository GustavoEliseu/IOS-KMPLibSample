//
//  PokeDexIosApp.swift
//  PokeDexIos
//
//  Created by Gustavo Amaral Eliseu on 19/04/26.
//

import SwiftUI
import KMPDexLib

@main
struct PokeDexIosApp: App {
    init() {
        KMPDexLibKt.startKMPDexLib()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
