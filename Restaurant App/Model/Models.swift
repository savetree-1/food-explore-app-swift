//
//  Models.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//


import Foundation

struct Restaurant{
    var id: UUID
    var name: String
    var location: String
    var images: [String]
    var cuisine: [Cuisine]
    var dish: [Dish] = []
}

enum Cuisine: String, CaseIterable{
    case italian="Italian", french="French", thai="Thai", chinese="Chinese", north_indian="North Indian", south_indian="South I Indian"
    
    var imageName: String{
        switch self {
            case .italian: return "italian"
            case .french: return "french"
            case .thai: return "thai"
            case .chinese: return "chinese"
            case .north_indian: return "north_indian"
            case .south_indian: return "south_indian"
        }
    }
}

struct Dish{
    var id: UUID
    var name: String
    var description: String
    var price: Double
    var cuisine: Cuisine
    var imageName: String {
        let folded = name.folding(options: .diacriticInsensitive, locale: .current)
        var allowed = folded.lowercased()
        allowed = allowed.replacingOccurrences(of: " ", with: "_")
        allowed = allowed.replacingOccurrences(of: "-", with: "_")
        allowed = allowed.replacingOccurrences(of: "'", with: "")
        let filtered = allowed.unicodeScalars.filter { CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "_")).contains($0) }
        return String(String.UnicodeScalarView(filtered))
    }
}
