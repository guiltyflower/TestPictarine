//
//  TMDBResponse.swift
//  TestPictarine
//
//  Created by Giovanni Fioretto on 08/08/25.
//


import Foundation

struct TMDBResponse: Codable {
    let results: [Film]
    //j'ai seulement le film, pas le pages..
}
