//
//  Endpoint.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

protocol Endpoint {
    var baseURL: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem] { get }
    var headers: [String: String] { get }
    var body: Data? { get }
    var timeoutInterval: TimeInterval { get }
}

extension Endpoint {
    var baseURL: String { "https://api.themoviedb.org/3" }
    var method: HTTPMethod { .get }
    var queryItems: [URLQueryItem] { [] }
    var headers: [String: String] { [:] }
    var body: Data? { nil }
    var timeoutInterval: TimeInterval { 30 }

    /// Builds a `URLRequest` from the endpoint, percent-encoding query items via `URLComponents`.
    /// The API key is appended here so individual endpoints never have to repeat it.
    func makeRequest() throws -> URLRequest {
        var components = URLComponents(string: baseURL + path)
        components?.queryItems = queryItems + [URLQueryItem(name: "api_key", value: APIConfig.apiKey)]

        guard let url = components?.url else {
            throw NetworkError.badURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.timeoutInterval = timeoutInterval
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        return request
    }
}
