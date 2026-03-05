//
//  CaritasP1App.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 13/10/25.
//

import SwiftUI

@main
struct CaritasP1App: App {
    @StateObject var usuarioVM = UsuariosViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(SupabaseManager.shared)
                .environmentObject(usuarioVM)
        }
    }
}
