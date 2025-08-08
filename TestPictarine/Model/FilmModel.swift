//
//  MovieModel.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//

import Foundation

struct Film: Identifiable {
    let id = UUID()
    let title: String
    var isFavorite: Bool = false
}
