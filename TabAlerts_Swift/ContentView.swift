//
//  ContentView.swift
//  TabAlerts_Swift
//
//  Created by Youstina Botros on 2025-10-26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }

            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "star") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
        // Uncomment to turn tabs into swipeable pages like in your slide
        // .tabViewStyle(.page)
    }
}
