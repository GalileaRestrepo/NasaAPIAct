//
//  Photo.swift
//  NasaAPIAct
//
//  Created by AGRM  on 20/08/25.
//

import Foundation

struct Photo : Identifiable, Codable, Hashable{
    var id = UUID()
    var title : String
    var explanation : String
    var url : String? // ? indicates the variable is optional and can be empty
    
    enum CodingKeys : String, CodingKey {
        case title
        case explanation
        case url
    }
}
