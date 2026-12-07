//
//  MainTabView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct MainTabView: View {
    @Environment(NavigationState.self) private var navigationState
    private let factory = Factory()

    var body: some View {
        if #available(iOS 18.0, *) {
            @Bindable var navigationState = navigationState
            TabView(selection: $navigationState.selectedTab) {
                Tab(
                    MainTab.explore.title,
                    image: MainTab.explore.icon(isSelected: navigationState.selectedTab == .explore),
                    value: MainTab.explore
                ) {
                    NavigationStack(path: $navigationState.homePath) {
                        ExploreView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }

                Tab(
                    MainTab.search.title,
                    image: MainTab.search.icon(isSelected: navigationState.selectedTab == .search),
                    value: MainTab.search
                ) {
                    NavigationStack(path: $navigationState.searchPath) {
                        SearchView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }

                Tab(
                    MainTab.library.title,
                    image: MainTab.library.icon(isSelected: navigationState.selectedTab == .library),
                    value: MainTab.library
                ) {
                    NavigationStack(path: $navigationState.libraryPath) {
                        LibraryView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }

                Tab(
                    MainTab.undecided.title,
                    image: MainTab.undecided.icon(isSelected: navigationState.selectedTab == .undecided),
                    value: MainTab.undecided
                ) {
                    NavigationStack(path: $navigationState.undecidedPath) {
                        UndecidedView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }
            }
            .tabBarFade(isHidden: navigationState.isTabBarHidden)
            .tint(AppColor.accent.accentInk)
        } else {
            // Fallback on earlier versions
            Color.red
        }
    }
}

#Preview {
    MainTabView()
        .environment(NavigationState())
        .preferredColorScheme(.dark)
}
