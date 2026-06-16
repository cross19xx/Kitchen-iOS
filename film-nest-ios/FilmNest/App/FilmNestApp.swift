//
//  FilmNestApp.swift
//  FilmNest
//
//  Created by Kenneth Kwakye-Gyamfi on 16/06/2026.
//

import SwiftUI

@main
struct FilmNestApp: App {
    
    @State private var container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(container)
                .environment(container.router)
        }
    }
}
