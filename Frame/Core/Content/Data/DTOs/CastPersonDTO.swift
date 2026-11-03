//
//  CastPersonDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct CastPersonDTO: Codable, Equatable, Hashable {
    var birthday: String?
    var known_for_department: String?
    var deathday: String?
    var id: Int?
    var name: String?
    var also_known_as: [String]?
    var gender: Int?
    var biography: String?
    var popularity: Double?
    var place_of_birth: String?
    var profile_path: String?
    var adult: Bool?
    var imdb_id: String?
    var homepage: String?
}
