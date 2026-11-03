//
//  CastPersonDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

extension CastPersonDTO {
    func toDomain() -> CastPeople {
        CastPeople(
            id: self.id ?? -1,
            profileImageUrl: APIConfig.posterURL(path: self.profile_path),
            name: self.name ?? .hyphen,
            biography: self.biography ?? .hyphen,
            placeOfBirth: self.place_of_birth ?? .hyphen
        )
    }
}
