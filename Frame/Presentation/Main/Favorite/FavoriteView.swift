//
//  FavoriteView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct FavoriteView: View {
    var body: some View {
        VStack {
            Text("tab.favorites")
        }
        .navigationTitle("favorites.title")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        FavoriteView()
    }
}
