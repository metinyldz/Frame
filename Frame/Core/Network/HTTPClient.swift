//
//  HTTPClient.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

/// Thin abstraction over the transport so `NetworkManager` can be tested with a
/// mock and wrapped with cross-cutting behavior (retry, logging) later.
protocol HTTPClient {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: HTTPClient {}
