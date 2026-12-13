//
//  CastDetailModel.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import Foundation

struct CastDetailUIModel: Hashable {
    let id: Int
    let name: String
    let knownForDepartment: String?
    let birthdayISO: String?
    let placeOfBirth: String?
    let profileImageURL: URL?
    let biographyTR: String?
    let biographyEN: String?
    let knownForItems: [ContentListItem]

    var resolvedBiography: String {
        if let biographyTR,
           !biographyTR.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return biographyTR
        }
        return biographyEN ?? ""
    }

    func formattedBirthDateWithAge(
        locale: Locale,
        referenceDate: Date = .now
    ) -> String? {
        guard let birthdayISO,
              !birthdayISO.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return nil
        }

        let parser = DateFormatter()
        parser.calendar = Calendar(identifier: .gregorian)
        parser.locale = Locale(identifier: "en_US_POSIX")
        parser.timeZone = TimeZone(secondsFromGMT: 0)
        parser.dateFormat = "yyyy-MM-dd"

        guard let birthDate = parser.date(from: birthdayISO) else {
            return birthdayISO
        }

        let displayFormatter = DateFormatter()
        displayFormatter.calendar = Calendar(identifier: .gregorian)
        displayFormatter.locale = locale
        displayFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        displayFormatter.dateFormat = DateFormatter.dateFormat(
            fromTemplate: "dMMMMuuuu",
            options: 0,
            locale: locale
        )

        let formattedDate = displayFormatter.string(from: birthDate)
        let calendar = Calendar(identifier: .gregorian)
        if let age = calendar.dateComponents([.year], from: birthDate, to: referenceDate).year,
           age >= 0 {
            return "\(formattedDate) (\(age))"
        }
        return formattedDate
    }
}
