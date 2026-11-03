//
//  TVSerieDetailDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct TVSerieDetailDTO: Codable {
    var backdrop_path: String?
    var created_by: [CreatedBy]?
    var episode_run_time: [Int]?
    var first_air_date: String?
    var genres: [GenreResult]?
    var homepage: String?
    var id: Int?
    var in_production: Bool?
    var languages: [String]?
    var last_air_date: String?
    var last_episode_to_air: LastEpisodeToAir?
    var name: String?
    var networks: [TVNetworkDTO]?
    var number_of_episodes, number_of_seasons: Int?
    var origin_country: [String]?
    var original_language, original_name, overview: String?
    var popularity: Double?
    var poster_path: String?
    var production_companies: [TVNetworkDTO]?
    var production_countries: [ProductionCountry]?
    var seasons: [TVSeasonDTO]?
    var spoken_languages: [SpokenLanguage]?
    var status, tagline, type: String?
    var vote_average: Double?
    var vote_count: Int?
}

struct CreatedBy: Codable {
    var id: Int?
    var credit_id, name: String?
    var gender: Int?
    var profile_path: String?
}

struct LastEpisodeToAir: Codable {
    var air_date: String?
    var episode_number, id: Int?
    var name, overview, production_code: String?
    var season_number: Int?
    var still_path: String?
    var vote_average: Double?
    var vote_count: Int?
}

struct TVNetworkDTO: Codable {
    var name: String?
    var id: Int?
    var logo_path, origin_country: String?
}

struct TVSeasonDTO: Codable {
    var air_date: String?
    var episode_count, id: Int?
    var name, overview, poster_path: String?
    var season_number: Int?
}
