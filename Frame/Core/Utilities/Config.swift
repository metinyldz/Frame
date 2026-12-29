//
//  Config.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct APIConfig {
    static let apiKey: String = {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "TMDB_API_KEY") as? String, !key.isEmpty else {
            fatalError("TMDB_API_KEY not found in Info.plist. Make sure Config.xcconfig is set and contains a valid TMDB_API_KEY.")
        }
        return key
    }()

    static let imageBaseURL: String = {
        guard let url = Bundle.main.object(forInfoDictionaryKey: "TMDB_IMAGE_BASE_URL") as? String, !url.isEmpty else {
            fatalError("TMDB_IMAGE_BASE_URL not found in Info.plist. Make sure Config.xcconfig is set and contains a valid TMDB_IMAGE_BASE_URL.")
        }
        return url
    }()

    static func posterURL(path: String?) -> String {
        guard let path else { return "" }
        return imageBaseURL + path
    }

    static func posterImageURL(path: String?) -> URL? {
        guard let path, !path.isEmpty else { return nil }
        return URL(string: posterURL(path: path))
    }
}
