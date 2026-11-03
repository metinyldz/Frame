//
//  AppLogger.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation
import os

enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "Frame"

    /// Network requests, responses and retries. Never log full URLs: they contain the `api_key`.
    static let network = Logger(subsystem: subsystem, category: "network")
}
