//
//  ContentRequestDefaults.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

/// Request parameters that are currently fixed for every content request.
enum ContentRequestDefaults {
    //TODO: (Metin) Dil desteği eklenince bu sabit kaldırılacak; dil Settings'te seçilip repository'lere parametre olarak geçirilecek.
    static let language = "en-US"

    //TODO: (Metin) Pagination eklenince bu sabit kaldırılacak; sayfa numarası ViewModel'den UseCase ve Repository'ye parametre olarak geçirilecek.
    static let firstPage = 1
}
