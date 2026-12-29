//
//  TrendingRepository.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

// TODO: (Metin) Accept language and page parameters once localization settings and pagination are added.
protocol TrendingRepository {
    func getTrendingThisWeek() async throws -> [TrendingContent]
}
