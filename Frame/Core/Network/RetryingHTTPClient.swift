//
//  RetryingHTTPClient.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation
import os

/// Wraps another `HTTPClient` and retries idempotent (GET) requests that fail
/// with a transient error, using exponential backoff.
struct RetryingHTTPClient: HTTPClient {
    private let base: HTTPClient
    private let maxRetries: Int
    private let baseDelay: TimeInterval

    private static let retryableStatusCodes: Set<Int> = [429, 500, 502, 503, 504]
    private static let retryableURLErrors: Set<URLError.Code> = [
        .timedOut, .networkConnectionLost, .cannotConnectToHost, .dnsLookupFailed
    ]
    private static let maxRetryAfter: TimeInterval = 5

    init(base: HTTPClient, maxRetries: Int = 2, baseDelay: TimeInterval = 1) {
        self.base = base
        self.maxRetries = maxRetries
        self.baseDelay = baseDelay
    }

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        guard isRetryable(request) else {
            return try await base.data(for: request)
        }

        var attempt = 0
        while true {
            do {
                let (data, response) = try await base.data(for: request)
                guard attempt < maxRetries,
                      let http = response as? HTTPURLResponse,
                      Self.retryableStatusCodes.contains(http.statusCode)
                else {
                    return (data, response)
                }
                let wait = delay(attempt: attempt, response: http)
                logRetry(request, attempt: attempt, reason: "status \(http.statusCode)", delay: wait)
                try await sleep(for: wait)
            } catch let error as URLError where attempt < maxRetries
                        && Self.retryableURLErrors.contains(error.code) {
                let wait = delay(attempt: attempt, response: nil)
                logRetry(request, attempt: attempt, reason: "URLError \(error.code.rawValue)", delay: wait)
                try await sleep(for: wait)
            }
            attempt += 1
        }
    }

    private func logRetry(_ request: URLRequest, attempt: Int, reason: String, delay: TimeInterval) {
        AppLogger.network.info("🔁 retry \(attempt + 1)/\(maxRetries) \(request.url?.path ?? "?", privacy: .public) after \(reason, privacy: .public), waiting \(delay, privacy: .public)s")
    }

    private func isRetryable(_ request: URLRequest) -> Bool {
        (request.httpMethod ?? "GET") == "GET"
    }

    private func delay(attempt: Int, response: HTTPURLResponse?) -> TimeInterval {
        if let value = response?.value(forHTTPHeaderField: "Retry-After"),
           let seconds = TimeInterval(value) {
            return min(seconds, Self.maxRetryAfter)
        }
        return baseDelay * pow(2, Double(attempt))
    }

    /// Throws `CancellationError` if the task is cancelled while waiting.
    private func sleep(for seconds: TimeInterval) async throws {
        try await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
    }
}
