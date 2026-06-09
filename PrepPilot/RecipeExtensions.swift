//
//  RecipeExtensions.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-06-08.
//

import Foundation

extension Recipe {
    func matchPercentage(with pantryIngredients: [Ingredient]) -> Double {
        
        guard let extendedIngredients = self.extendedIngredients, !extendedIngredients.isEmpty else {
            return 0.0
        }
        
        let cleanedPantryNames = pantryIngredients.map {
            $0.name.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        }
        
        var matchCount = 0
        
        for ingredient in extendedIngredients {
            let recipeIngredientName = ingredient.name.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
            
            let isMatched = cleanedPantryNames.contains { pantryName in
                recipeIngredientName.contains(pantryName) || pantryName.contains(recipeIngredientName)
            }
            
            if isMatched {
                matchCount += 1
            }
        }
        
        return (Double(matchCount) / Double(extendedIngredients.count)) * 100
    }
}
