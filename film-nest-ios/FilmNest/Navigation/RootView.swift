//
//  RootView.swift
//  FilmNest
//
//  Created by Kenneth Kwakye-Gyamfi on 16/06/2026.
//

import SwiftUI

struct RootView: View {
    @Environment(AppContainer.self) private var container
    @Environment(AppRouter.self) private var router
    
    var body: some View {
        @Bindable var router = router
        
        NavigationStack(path: $router.path) {
            HomeView()
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .settings:
                        SettingsView()
                    }
                }
        }
    }
}
