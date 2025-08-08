//
//  FilmViewModel.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//


import Foundation
import SwiftUI

class FilmViewModel: ObservableObject {
    @Published var films: [Film] = [
        Film(title: "La Menace Fantôme"),
        Film(title: "L’Attaque des Clones"),
        Film(title: "La Revanche des Sith"),
        Film(title: "Un Nouvel Espoir"),
        Film(title: "L’Empire Contre-Attaque"),
        Film(title: "Le Retour du Jedi")
    ]
    
    func toggleFavorite(for film: Film) {
        if let index = films.firstIndex(where: { $0.id == film.id }) {
            films[index].isFavorite.toggle()
        }
    }

    var favoriteFilms: [Film] {
        films.filter { $0.isFavorite }
    }
}