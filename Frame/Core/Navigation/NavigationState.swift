//
//  NavigationState.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

enum MainTab { //: CaseIterable, Identifiable
    case explore
    case search
    case favorites
    case undecided

//    var id: Self { self }

    var title: LocalizedStringKey {
        switch self {
        case .explore: "tab.explore"
        case .search: "tab.search"
        case .favorites: "tab.favorites"
        case .undecided: "tab.undecided"
        }
    }

    var icon: String {
        switch self {
        case .explore: "iconPlayRectangle"
        case .search: "iconMagnifyingglass"
        case .favorites: "iconHeart"
        case .undecided: "iconDice"
        }
    }

    var selectedIcon: String {
        switch self {
        case .explore: "iconPlayRectangleFill"
        case .search: "iconMagnifyingglassFill"
        case .favorites: "iconHeartFill"
        case .undecided: "iconDiceFill"
        }
    }

    func icon(isSelected: Bool) -> String {
        isSelected ? selectedIcon : icon
    }
}

@MainActor
@Observable
class NavigationState {
    var selectedTab: MainTab = .explore
    
    var homePath = NavigationPath()
    var searchPath = NavigationPath()
    var favoritesPath = NavigationPath()
    var undecidedPath = NavigationPath()

    var isTabBarHidden: Bool {
        switch selectedTab {
        case .explore: !homePath.isEmpty
        case .search: !searchPath.isEmpty
        case .favorites: !favoritesPath.isEmpty
        case .undecided: !undecidedPath.isEmpty
        }
    }

    private func keyPath(for tab: MainTab) -> ReferenceWritableKeyPath<NavigationState, NavigationPath> {
        switch tab {
        case .explore: \.homePath
        case .search: \.searchPath
        case .favorites: \.favoritesPath
        case .undecided: \.undecidedPath
        }
    }

    func navigate(tab: MainTab, to route: Route) {
        self[keyPath: keyPath(for: tab)].append(route)
    }

    func navigate(to route: Route) {
        navigate(tab: selectedTab, to: route)
    }

    func pop(tab: MainTab) {
        let path = keyPath(for: tab)
        guard !self[keyPath: path].isEmpty else { return }
        self[keyPath: path].removeLast()
    }

    func popToRoot(tab: MainTab) {
        self[keyPath: keyPath(for: tab)] = NavigationPath()
    }
}
