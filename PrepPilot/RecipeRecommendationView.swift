//
//  RecipeRecommendationView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-07.
//

import SwiftUI
import Foundation
import SwiftData

struct RecipeRecommendationView: View {
    @ObservedObject var viewModel: RecipeViewModel
    @Query(sort: \Ingredient.name) private var pantryIngredients: [Ingredient]
    
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.recipes.isEmpty {
                    LoadingView(
                        progress: viewModel.currentProgress
                    )
                } else {
                    List(viewModel.recipes) {recipe in
                        let score = recipe.matchPercentage(with: pantryIngredients)
                        ZStack {
                            NavigationLink(destination: RecipeView(recipeId: recipe.id, recipeTitle: recipe.title, recipeImage: recipe.image)) {
                                EmptyView()
                            }
                            .opacity(0)
                            RecipeRecCardView(recipe: recipe, matchScore: score)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .padding(.vertical, 4)
                    }
                    .listStyle(.plain)
                    
                }
            }
        }
    }
}






