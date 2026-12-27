//
//  UndecidedSelectionModels.swift
//  Frame
//
//  Created by Metin Yıldız on 27.12.2026.
//

import SwiftUI

enum UndecidedContentType: String, CaseIterable, Identifiable {
    case movie
    case series

    var id: Self { self }

    var title: LocalizedStringKey {
        switch self {
        case .movie: "undecided.contentType.movie"
        case .series: "undecided.contentType.series"
        }
    }
}

enum UndecidedMood: String, CaseIterable, Identifiable {
    case excitement
    case relaxed
    case mystery
    case fun

    var id: Self { self }

    var title: LocalizedStringKey {
        switch self {
        case .excitement: "undecided.mood.excitement.title"
        case .relaxed: "undecided.mood.relaxed.title"
        case .mystery: "undecided.mood.mystery.title"
        case .fun: "undecided.mood.fun.title"
        }
    }

    var subtitle: LocalizedStringKey {
        switch self {
        case .excitement: "undecided.mood.excitement.subtitle"
        case .relaxed: "undecided.mood.relaxed.subtitle"
        case .mystery: "undecided.mood.mystery.subtitle"
        case .fun: "undecided.mood.fun.subtitle"
        }
    }

    var icon: Image {
        switch self {
        case .excitement: AppIcon.icons.bolt
        case .relaxed: AppIcon.icons.cup
        case .mystery: AppIcon.icons.moon
        case .fun: AppIcon.icons.faceSmiling
        }
    }
}
