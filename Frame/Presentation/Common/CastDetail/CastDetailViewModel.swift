//
//  CastDetailViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class CastDetailViewModel {
    private(set) var person: CastDetailUIModel
    private(set) var isBiographyExpanded: Bool = false

    init(personId: Int = 0, personName: String? = nil) {
        self.person = Self.makeMockPerson(id: personId, name: personName)
    }

    func toggleBiography() {
        isBiographyExpanded.toggle()
    }

    private static func makeMockPerson(
        id: Int,
        name: String?
    ) -> CastDetailUIModel {
        let trimmedName = name?.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedName = (trimmedName?.isEmpty == false ? trimmedName : nil) ?? "Deniz Arslan"
        let biographyTR: String
        if resolvedName == "Deniz Arslan" {
            biographyTR = "Deniz Arslan İzmir'de doğdu, tiyatro eğitimini Ankara'da tamamladı. Sahnede başlayan kariyerini kısa filmlerle sürdürdü ve Kum Saati'ndeki Mira rolüyle geniş kitlelere ulaştı. Bağımsız sinema ve bilim kurgu yapımlarındaki performanslarıyla birçok ulusal festivalde ödül kazandı."
        } else {
            biographyTR = "\(resolvedName) İzmir'de doğdu, tiyatro eğitimini Ankara'da tamamladı. Sahnede başlayan kariyerini kısa filmlerle sürdürdü ve Kum Saati'ndeki rolüyle geniş kitlelere ulaştı. Bağımsız sinema ve bilim kurgu yapımlarındaki performanslarıyla birçok ulusal festivalde ödül kazandı."
        }

        return CastDetailUIModel(
            id: id,
            name: resolvedName,
            knownForDepartment: "Acting",
            birthdayISO: "1991-03-14",
            placeOfBirth: "İzmir, Türkiye",
            profileImageURL: nil,
            biographyTR: biographyTR,
            biographyEN: "\(resolvedName) was born in Izmir and studied theater in Ankara, gaining wide recognition through acclaimed roles in independent and sci-fi cinema.",
            knownForItems: [
                ContentListItem(id: 0, rate: "8,4", title: "Kum Saati", year: "2026"),
                ContentListItem(id: 1, rate: "8,0", title: "Yörünge", year: "2026"),
                ContentListItem(id: 2, rate: "8,1", title: "Derin Mavi", year: "2025"),
                ContentListItem(id: 3, rate: "7,6", title: "Sisli Orman", year: "2024"),
                ContentListItem(id: 4, rate: "7,8", title: "Ada", year: "2024"),
                ContentListItem(id: 5, rate: "8,2", title: "Sonbahar Mektupları", year: "2026")
            ]
        )
    }
}
