//
//  ContentRequestDefaults.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

/// Request parameters that are currently fixed for every content request.
enum ContentRequestDefaults {
    // TODO: (Metin) Remove this constant once language selection is added; pass the selected language from Settings to repositories as a parameter.
    static let language = "en-US"

    // TODO: (Metin) Remove this constant once pagination is added; pass the page number from ViewModels through UseCases to Repositories.
    static let firstPage = 1

    // TODO: (Metin) Remove this constant once region selection is added; pass the region as a parameter.
    static let region = "TR"
}
