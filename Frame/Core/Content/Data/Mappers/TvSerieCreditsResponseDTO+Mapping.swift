//
//  TvSerieCreditsResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension TvSerieCastDTO {
    func toDomain() -> TvSerieCast {
        TvSerieCast(
            id: id ?? .zero,
            name: name ?? .hyphen,
            profileImageUrl: APIConfig.posterURL(path: profile_path)
        )
    }
}

extension TvSerieCreditsResponseDTO {
    func toDomain() -> [TvSerieCast] {
        (cast ?? []).map { $0.toDomain() }
    }
}
