//
//  FavorisView.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//
import SwiftUI

struct FavorisView: View {
    
    @ObservedObject var viewModel: FilmViewModel

    var body: some View {
        NavigationView {
            if viewModel.favoriteFilms.isEmpty {
                VStack(spacing: 12) {
                    Text("Aucun favori.")
                        .font(.title3)
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemGroupedBackground))
            } else {
                List {
                    ForEach($viewModel.films.indices, id: \.self) { index in
                        if viewModel.films[index].isFavorite {
                            NavigationLink(destination: FilmDetailView(film: $viewModel.films[index])) {
                                HStack {
                                    Text(viewModel.films[index].title)
                                    Spacer()
                                    Button {
                                        viewModel.films[index].isFavorite.toggle()
                                    } label: {
                                        Image(systemName: "heart.fill")
                                            .foregroundColor(.red)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Favoris")
    }
}


#Preview {
    let vm = FilmViewModel()
    vm.films[1].isFavorite = true
    vm.films[4].isFavorite = true
    return FavorisView(viewModel: vm)
}
