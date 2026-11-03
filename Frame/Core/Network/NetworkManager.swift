//
//  NetworkManager.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation
import os

enum NetworkError: Error, LocalizedError {
    case badURL
    case noConnection
    case unauthorized
    case cancelled
    case requestFailed(statusCode: Int)
    case decodingFailed(Error)
    case transportFailed(Error)
    case unknown

    var errorDescription: String? {
        switch self {
        case .badURL:
            return String(
                localized: "error.network.badURL",
                defaultValue: "The request URL was invalid.",
                comment: "Network error: the request URL could not be built."
            )
        case .noConnection:
            return String(
                localized: "error.network.noConnection",
                defaultValue: "You appear to be offline. Please check your connection.",
                comment: "Network error: the device is offline or the connection timed out."
            )
        case .unauthorized:
            return String(
                localized: "error.network.unauthorized",
                defaultValue: "Authorization failed. Please check your API key.",
                comment: "Network error: HTTP 401, the API key was rejected."
            )
        case .cancelled:
            return String(
                localized: "error.network.cancelled",
                defaultValue: "The request was cancelled.",
                comment: "Network error: the request was cancelled."
            )
        case .requestFailed(let statusCode):
            return String(
                localized: "error.network.requestFailed",
                defaultValue: "The server returned an error (status \(statusCode)).",
                comment: "Network error: the server returned a non-success HTTP status code. The number is the status code."
            )
        case .decodingFailed:
            return String(
                localized: "error.network.decodingFailed",
                defaultValue: "We couldn't read the server's response.",
                comment: "Network error: the server response could not be parsed."
            )
        case .transportFailed:
            return String(
                localized: "error.network.transportFailed",
                defaultValue: "A network error occurred. Please check your connection.",
                comment: "Network error: a generic transport failure."
            )
        case .unknown:
            return String(
                localized: "error.network.unknown",
                defaultValue: "An unknown error occurred.",
                comment: "Network error: unknown failure."
            )
        }
    }
}

protocol NetworkServicing {
    func fetch<T: Decodable>(_ endpoint: Endpoint, expecting: T.Type) async throws -> T
}

final class NetworkManager: NetworkServicing {
    private let client: HTTPClient
    private let decoder: JSONDecoder

    init(
        client: HTTPClient = URLSession.shared,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.client = client
        self.decoder = decoder
    }

    func fetch<T: Decodable>(_ endpoint: Endpoint, expecting: T.Type) async throws -> T {
        let request = try endpoint.makeRequest()
        let data = try await fetchData(for: request)
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            AppLogger.network.error("❌ decoding \(String(describing: T.self), privacy: .public) failed: \(String(describing: error), privacy: .public)")
            throw NetworkError.decodingFailed(error)
        }
    }

    private func fetchData(for request: URLRequest) async throws -> Data {
        let label = "\(request.httpMethod ?? "GET") \(request.url?.path ?? "?")"
        let start = ContinuousClock.now
        AppLogger.network.debug("➡ \(label, privacy: .public)")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await client.data(for: request)
        } catch is CancellationError {
            AppLogger.network.info("🚫 \(label, privacy: .public) cancelled")
            throw NetworkError.cancelled
        } catch let urlError as URLError {
            let error = Self.map(urlError)
            if case .cancelled = error {
                AppLogger.network.info("🚫 \(label, privacy: .public) cancelled")
            } else {
                AppLogger.network.error("❌ \(label, privacy: .public) \(urlError.code.rawValue, privacy: .public) \(urlError.localizedDescription, privacy: .public)")
            }
            throw error
        } catch {
            AppLogger.network.error("❌ \(label, privacy: .public) \(error.localizedDescription, privacy: .public)")
            throw NetworkError.transportFailed(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            AppLogger.network.error("❌ \(label, privacy: .public) response is not HTTP")
            throw NetworkError.unknown
        }

        let status = httpResponse.statusCode
        let elapsed = start.duration(to: .now).formatted(.units(allowed: [.milliseconds], width: .narrow))

        if status == 401 {
            AppLogger.network.error("❌ \(label, privacy: .public) 401 unauthorized (\(elapsed, privacy: .public))")
            throw NetworkError.unauthorized
        }

        guard (200..<300).contains(status) else {
            AppLogger.network.error("❌ \(label, privacy: .public) \(status, privacy: .public) (\(elapsed, privacy: .public))")
            throw NetworkError.requestFailed(statusCode: status)
        }

        AppLogger.network.debug("✅ \(label, privacy: .public) \(status, privacy: .public) (\(elapsed, privacy: .public))")
        return data
    }

    private static func map(_ error: URLError) -> NetworkError {
        switch error.code {
        case .notConnectedToInternet, .timedOut, .networkConnectionLost:
            return .noConnection
        case .cancelled:
            return .cancelled
        default:
            return .transportFailed(error)
        }
    }
}
