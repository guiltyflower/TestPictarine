//
//  FilmViewModel.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//


import Foundation
import SwiftUI

class FilmViewModel: ObservableObject {
    
    //maj ui
    @Published var films: [Film] = []
    
    init() {
        Task {
            await fetchPopularFilms()
        }
    }
    
    func fetchPopularFilms() async {
        guard var components = URLComponents(string: "https://api.themoviedb.org/3/movie/popular") else {
            print("URL non valido")
            return
        }

        components.queryItems = [
            URLQueryItem(name: "language", value: "en-US"),
            URLQueryItem(name: "page", value: "1")
        ]

        guard let url = components.url else {
            print("URL con query non valido")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 10
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjMWU0YjMyYWIzN2U1MDg2ZmU1YzA5NTIxYzBlNjdhNyIsInN1YiI6IjU2NTYzOTFlOTI1MTQxMDllODAwMDMyZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.CnjFlQK6eKafVglC_aN3jx98dn9TD_SulgMz86RGohw", forHTTPHeaderField: "Authorization")

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decoded = try JSONDecoder().decode(TMDBResponse.self, from: data)
            
            // Aggiorna su main thread
            await MainActor.run {
                self.films = decoded.results
            }
        } catch {
            print("Errore durante la fetch dei film: \(error)")
        }
    }
    
    func toggleFavorite(for film: Film) {
        if let index = films.firstIndex(where: { $0.id == film.id }) {
            films[index].isFavorite.toggle()
        }
    }

    var favoriteFilms: [Film] {
        films.filter { $0.isFavorite }
    }
}
