//
//  RecipeRecCardView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-06-08.
//

import SwiftUI

struct RecipeRecCardView: View {
    let recipe: Recipe
    let matchScore: Double
    
    var matchColor: Color {
        if matchScore >= 75 {
            return .green
        } else if matchScore >= 40 {
            return .yellow
        } else {
            return .red
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 16) {

                AsyncImage(url: URL(string: recipe.image)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure(_), .empty:
                        ZStack {
                            Color(.systemGray5)
                            Image(systemName: "fork.knife")
                                .foregroundColor(.gray)
                        }
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(width: 80, height: 80)
                .cornerRadius(12)
                .clipped()
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(recipe.title)
                        .font(.headline)
                        .foregroundColor(.black)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.caption)
                        Text("\(recipe.readyInMinutes ?? 0) min")
                            .font(.caption)
                    }
                    .foregroundColor(.gray)
                    
                    // Progress Bar & Percentage
                    HStack(spacing: 8) {
                        // Custom Progress Bar
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                Capsule()
                                    .fill(Color(.systemGray5))
                                    .frame(height: 6)
                                
                                Capsule()
                                    .fill(matchColor)
                                    .frame(width: geometry.size.width * CGFloat(matchScore) / 100.0, height: 6)
                            }
                        }
                        .frame(height: 6)
                        
                        HStack(spacing: 2) {
                            Image(systemName: "chart.line.uptrend.xyaxis")
                                .font(.caption2)
                            Text("\(matchScore, specifier: "%.0f")%")
                                .font(.caption)
                                .bold()
                        }
                        .foregroundColor(matchColor)
                    }
                }
            }
        
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.systemGray5), lineWidth: 1)
        )
        .padding(.horizontal, 4)
    }
}

#Preview {
    let sampleRecipe = Recipe(
        id: 12345,
        title: "Crispy Garlic Parmesan Tacos",
        image: "",
        readyInMinutes: 25,
        servings: 2,
        extendedIngredients: [
            RecipeIngredient(id: 1, original: "1 lb Beef", name: "beef"),
            RecipeIngredient(id: 2, original: "1 cup Cheese", name: "cheese")
        ],
        analyzedInstructions: []
    )
    
    RecipeRecCardView(recipe: sampleRecipe, matchScore: 45)
        .padding()
        
}
