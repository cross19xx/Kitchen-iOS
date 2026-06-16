//
//  Secrets.swift
//  FilmNest
//
//  Created by Kenneth Kwakye-Gyamfi on 16/06/2026.
//  An enum wrapper for storing the environment variables.
//  Recommended approach if we're not planning to pull keys from online.
//
import Foundation

public enum Secrets {
    enum Key: String {
        case tmdbApiKey  = "TMDB_API_KEY"
        case tmdbBaseUrl = "TMDB_BASE_URL"
        case tmdbImageUrl = "TMDB_BASE_IMAGE_URL"
    }
    
    static let tmdbApiKey = getGuardedValue(.tmdbApiKey)
    static let tmdbBaseUrl = getGuardedValue(.tmdbBaseUrl)
    static let tmdbImageUrl = getGuardedValue(.tmdbImageUrl)
    
    private static let infoDictionary: [String:Any] = {
        guard let dict = Bundle.main.infoDictionary else {
            fatalError(".plist file not found")
        }
        return dict
    }()
    
    private static func getGuardedValue(_ key: Key) -> String {
        let rawValue = key.rawValue
        guard let input = infoDictionary[rawValue] as? String else {
            fatalError("\(rawValue) was not found in the project's Info.plist definition")
        }
        return input
    }
}
