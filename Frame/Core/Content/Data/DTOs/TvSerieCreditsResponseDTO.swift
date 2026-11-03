//
//  TvSerieCreditsResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct TvSerieCreditsResponseDTO: Codable, Hashable {
    var cast: [TvSerieCastDTO]?
    var crew: [TvSerieCrewDTO]?
    var id: Int?
}

struct TvSerieCastDTO: Codable, Hashable {
    var adult: Bool?
    var gender: Int?
    var id: Int?
    var known_for_department: String?
    var name: String?
    var original_name: String?
    var popularity: Double?
    var profile_path: String?
    var character: String?
    var credit_id: String?
    var order: Int?
}


struct TvSerieCrewDTO: Codable, Hashable {
    var adult: Bool?
    var gender: Int?
    var id: Int?
    var known_for_department: String?
    var name: String?
    var original_name: String?
    var popularity: Double?
    var profile_path: String?
    var credit_id: String?
    var department: String?
    var job: String?
}
