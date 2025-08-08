//
//  PopulairesView.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//

import SwiftUI

struct PopulairesView: View {
    
    @ObservedObject var viewModel: FilmViewModel

    var body: some View {
        NavigationView {
            List {
                ForEach($viewModel.films) { $film in
                    NavigationLink(destination: FilmDetailView(film: $film)) {
                        HStack {
                            Text(film.title)
                            Spacer()
                            Button {
                                film.isFavorite.toggle()
                            } label: {
                                Image(systemName: film.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(film.isFavorite ? .red : .gray)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .accessibilityLabel(film.isFavorite ? "Retirer des favoris" : "Ajouter aux favoris")
                        }
                    }
                }
            }
            .navigationTitle("Populaires")
        }
    }
}

#Preview {
    PopulairesView(viewModel: FilmViewModel())
}
