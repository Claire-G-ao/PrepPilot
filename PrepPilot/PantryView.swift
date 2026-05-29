//
//  PantryView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-05.
//
import Foundation
import SwiftData
import SwiftUI

struct PantryView: View {
    @Query(sort: \Ingredient.name) private var ingredients: [Ingredient]
    @Environment(\.modelContext) private var modelContext
    @State private var searchedIngredient: String = ""
    
    var groupedIngredients: [String: [Ingredient]] {
        Dictionary(grouping: ingredients) { $0.category ?? "Other" }
    }
    
    var filteredIngredients: [Ingredient] {
        if searchedIngredient.isEmpty {
            return ingredients
        } else {
            return ingredients.filter { ingredient in
                ingredient.name.lowercased().contains(searchedIngredient.lowercased())
            }
        }
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("My Pantry")
                        .font(.system(size: 34, weight: .bold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search ingredients...", text: $searchedIngredient)
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    List(filteredIngredients) { ingredient in
                        Text(ingredient.name)
                    }
                    
                    // Camera button
                    HStack {
                        Button {
                            
                        } label: {
                            HStack {
                                Image(systemName: "camera")
                                Text("Scan")
                                    .fontWeight(.semibold)
                            }
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.orange.opacity(0.5), lineWidth: 2)
                            )
                        }
                        .padding(.trailing, 1)
                        
                        
                        NavigationLink {
                            AddIngredientView()
                        } label: {
                            HStack {
                                Image(systemName: "keyboard")
                                Text("Add Manually")
                                    .fontWeight(.semibold)
                            }
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.orange.opacity(0.5), lineWidth: 2)
                            )
                        }
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 25) {
                        ForEach(groupedIngredients.keys.sorted(), id: \.self) { category in
                            VStack(alignment: .leading, spacing: 10) {
                                Text(category)
                                    .font(.title2)
                                    .bold()
                                    .padding(.horizontal)
                                
                                ForEach(groupedIngredients[category] ?? []) { ingredient in
                                    ingredientRow(ingredient)
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    

    @ViewBuilder
    func ingredientRow(_ ingredient: Ingredient) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(ingredient.name)
                    .font(.title3)
                    .fontWeight(.medium)
                
                HStack(spacing: 15) {
                    Label("\(ingredient.amount, specifier: "%.0f") \(ingredient.unit ?? "")", systemImage: "number")
                    if let date = ingredient.expiryDate {
                        Label(date.formatted(.dateTime.month().day()), systemImage: "calendar")
                    }
                }
                .font(.subheadline)
            }
            
            Spacer()
            
            Button {
                modelContext.delete(ingredient)
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color.yellow.opacity(0.2))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.orange.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

@Model
public class Ingredient: Identifiable {
    @Attribute(.unique) public let id = UUID()
    public var name: String
    public var amount: Double
    public var unit: String?
    public var expiryDate: Date?
    public var category: String?
    
    public init(name: String, amount: Double, unit: String? = nil, expiryDate: Date? = nil, category: String? = nil) {
        self.name = name
        self.amount = amount
        self.unit = unit
        self.expiryDate = expiryDate
        self.category = category
    }
}

#Preview {
    PantryView()
}


