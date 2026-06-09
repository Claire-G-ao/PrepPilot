//
//  GenerateRecipeCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-01.
//

import SwiftUI
import SwiftData

struct GenerateRecipeCard: View {
    @Binding var selectedCuisine: Set<String>
    @Binding var selectedDiet: Set<String>
    @Binding var selectedIntolerance: Set<String>
    @Binding var cookingTime: Double
    
    @Query private var ingredients: [Ingredient]
    
    @StateObject var viewModel = RecipeViewModel()
    @State private var showResults = false
    
    var body: some View {
        Button {
            let cuisineParam = selectedCuisine.joined(separator: ",")
            let cuisineDiet = selectedDiet.joined(separator: ",")
            let cuisineIntolerance = selectedIntolerance.joined(separator: ",")
            let pantryItems = ingredients.map { $0.name }.joined(separator: ",")
            let timeString = String(format: "%.0f", cookingTime)
            
            viewModel.fetchRecipes(
                cuisine: cuisineParam,
                diet: cuisineDiet,
                intolerance: cuisineIntolerance,
                ingredients: pantryItems,
                time: timeString,
                pantry: ingredients
                
            )
            
            showResults = true
                
        } label: {
            Text("Generate Recipe Plan")
                .font(.body)
                .bold()
                .foregroundColor(.white)
                .padding()
                .background(Color("Secondary Color"))
                .cornerRadius(115)
                .frame(width: 300, height: 50)
        }
        .navigationDestination(isPresented: $showResults) {
            RecipeRecommendationView(viewModel: viewModel)
        }
    }
}

