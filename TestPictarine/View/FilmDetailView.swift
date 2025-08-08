//
//  FilmDetailView.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//

import SwiftUI

struct FilmDetailView: View {
    
    @Binding var film: Film

    var body: some View {
        VStack(spacing: 20) {
            Text(film.title)
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)

            Button {
                film.isFavorite.toggle()
            } label: {
                Image(systemName: film.isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 50))
                    .foregroundColor(film.isFavorite ? .red : .gray)
            }

            Spacer()
            
        }
        .padding()
        .navigationTitle("Détail")
    }
}
