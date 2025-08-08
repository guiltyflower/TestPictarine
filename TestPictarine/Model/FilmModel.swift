//
//  MovieModel.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//

import Foundation

struct Film: Identifiable, Codable {
    let id: Int
    let title: String
    let posterPath: String?
    var isFavorite: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case posterPath = "poster_path"
    }
}
