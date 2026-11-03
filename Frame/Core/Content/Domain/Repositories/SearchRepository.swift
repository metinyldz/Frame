//
//  SearchRepository.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

//TODO: (Metin) Dil ve pagination eklenince buradaki fonksiyonlar language ve page parametresi alacak (detay fonksiyonları sadece language).
protocol SearchRepository {
    func getSearchMultiContent(query: String) async throws -> [SearchMultiContent]
}
