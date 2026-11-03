//
//  TVSeriesRepository.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

//TODO: (Metin) Dil ve pagination eklenince buradaki fonksiyonlar language ve page parametresi alacak (detay fonksiyonları sadece language).
protocol TVSeriesRepository {
    func getTvTopRated() async throws -> [TVSeries]
    func getTvSeries() async throws -> [TVSeries]
    func getTvSerieDetail(id: Int) async throws -> TVSerieDetail
    func getTvSerieCredit(id: Int) async throws -> [TvSerieCast]
    func getCastPeople(id: Int) async throws -> CastPeople
}
