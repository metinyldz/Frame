//
//  MovieDetailDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

// MARK: - Welcome
struct MovieDetailDTO: Codable {
    var adult: Bool?
    var backdrop_path: String?
    var belongs_to_collection: BelongsToCollection?
    var budget: Int?
    var genres: [GenreResult]?
    var homepage: String?
    var id: Int?
    var imdb_id, original_language, original_title, overview: String?
    var popularity: Double?
    var poster_path: String?
    var production_companies: [ProductionCompany]?
    var production_countries: [ProductionCountry]?
    var release_date: String?
    var revenue, runtime: Int?
    var spoken_languages: [SpokenLanguage]?
    var status, tagline, title: String?
    var video: Bool?
    var vote_average: Double?
    var vote_count: Int?
}

// MARK: - BelongsToCollection
struct BelongsToCollection: Codable {
    let id: Int?
    let name, poster_path, backdrop_path: String?
}

struct GenreResult: Codable {
    var id: Int?
    var name: String?
}

struct ProductionCompany: Codable {
    let id: Int?
    let logo_path, name, origin_country: String?
}

struct ProductionCountry: Codable {
    let iso_3166_1, name: String?
}

struct SpokenLanguage: Codable {
    let english_name, iso_639_1, name: String?
}
