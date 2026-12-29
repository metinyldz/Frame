//
//  PopularPerson.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

struct PopularPerson: Identifiable, Hashable {
    let id: Int
    let name: String
    let profilePath: String?
    let knownForDepartment: String?
    let knownForTitles: [String]
}
