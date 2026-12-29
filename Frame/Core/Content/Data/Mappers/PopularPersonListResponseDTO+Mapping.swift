//
//  PopularPersonListResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

extension PopularPersonDTO {
    func toDomain() -> PopularPerson {
        let titles = (known_for ?? []).compactMap { item -> String? in
            guard let rawTitle = (item.title ?? item.name)?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !rawTitle.isEmpty else {
                return nil
            }
            return rawTitle
        }

        return PopularPerson(
            id: id,
            name: name ?? "",
            profilePath: profile_path,
            knownForDepartment: known_for_department,
            knownForTitles: titles
        )
    }
}

extension PopularPersonListResponseDTO {
    func toDomain() -> [PopularPerson] {
        (results ?? []).map { $0.toDomain() }
    }
}
