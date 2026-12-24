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
    case library
    case undecided

//    var id: Self { self }

    var title: LocalizedStringKey {
        switch self {
        case .explore: "tab.explore"
        case .search: "tab.search"
        case .library: "tab.library"
        case .undecided: "tab.undecided"
        }
    }

    var icon: String {
        switch self {
        case .explore: "iconPlayRectangle"
        case .search: "iconMagnifyingglass"
        case .library: "iconHeart"
        case .undecided: "iconDice"
        }
    }

    var selectedIcon: String {
        switch self {
        case .explore: "iconPlayRectangleFill"
        case .search: "iconMagnifyingglassFill"
        case .library: "iconHeartFill"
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
    var libraryPath = NavigationPath()
    var undecidedPath = NavigationPath()

    var isTabBarHidden: Bool {
        switch selectedTab {
        case .explore: !homePath.isEmpty
        case .search: !searchPath.isEmpty
        case .library: !libraryPath.isEmpty
        case .undecided: !undecidedPath.isEmpty
        }
    }

    private func keyPath(for tab: MainTab) -> ReferenceWritableKeyPath<NavigationState, NavigationPath> {
        switch tab {
        case .explore: \.homePath
        case .search: \.searchPath
        case .library: \.libraryPath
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
