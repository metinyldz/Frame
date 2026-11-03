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
                Tab(MainTab.home.title, image: MainTab.home.icon, value: MainTab.home) {
                    NavigationStack(path: $navigationState.homePath) {
                        HomeView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }

                Tab(MainTab.search.title, image: MainTab.search.icon, value: MainTab.search) {
                    NavigationStack(path: $navigationState.searchPath) {
                        SearchView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }

                Tab(MainTab.library.title, image: MainTab.library.icon, value: MainTab.library) {
                    NavigationStack(path: $navigationState.libraryPath) {
                        FavoritesView()
                            .navigationDestination(for: Route.self) { route in
                                factory.make(route: route)
                            }
                    }
                }
            }
            .tabBarFade(isHidden: navigationState.isTabBarHidden)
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
