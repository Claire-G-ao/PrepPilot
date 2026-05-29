//
//  Recipe.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-11.
//

import Foundation

struct RecipeIngredient: Codable, Identifiable {
    let id: Int
    let original: String
    let name: String
}

struct Step: Codable, Identifiable {
    var id: Int { number }
    let number: Int
    let step: String
}

struct InstructionSection: Codable {
    let steps: [Step]
}

struct Recipe: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
    let readyInMinutes: Int?
    let servings: Int?
    
    let extendedIngredients: [RecipeIngredient]?
    let analyzedInstructions: [InstructionSection]?
}
struct RecipeResponse: Codable {
    let results: [Recipe]
    let offset: Int
    let number: Int
    let totalResults: Int
}

struct DetailedRecipe: Codable {
    let id: Int
    let title: String
    let analyzedInstructions: [InstructionSection]
}
