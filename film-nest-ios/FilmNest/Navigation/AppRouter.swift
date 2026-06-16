//
//  AppRouter.swift
//  FilmNest
//
//  Created by Kenneth Kwakye-Gyamfi on 16/06/2026.
//
import Observation

@MainActor
@Observable
final class AppRouter {
    var path: [AppRoute] = []
    
    func push(_ route: AppRoute) { path.append(route) }
    
    func pop() {
        if !path.isEmpty { path.removeLast() }
    }
    
    func popToRoot() { path.removeAll() }
}
