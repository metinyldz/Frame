//
//  MovieRepository.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

//TODO: (Metin) Dil ve pagination eklenince buradaki fonksiyonlar language ve page parametresi alacak (detay fonksiyonları sadece language).
protocol MovieRepository {
    func getTopRatedMovies() async throws -> [Movie]
    func getPopularMovies() async throws -> [Movie]
    func getNowPlayingMovies() async throws -> [Movie]
    func getMovieDetail(id: Int) async throws -> MovieDetail
}
