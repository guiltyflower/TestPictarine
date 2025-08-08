//
//  ContentView.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//

import SwiftUI


struct ContentView: View {
    
    @StateObject private var viewModel = FilmViewModel()
    
    var body: some View {
        TabView {
            PopulairesView(viewModel: viewModel)
                .tabItem {
                    Label("Populaires", systemImage: "list.bullet")
                }

            FavorisView(viewModel: viewModel)
                .tabItem {
                    Label("Favoris", systemImage: "heart")
                }
        }
    }
}

#Preview {
    ContentView()
}
