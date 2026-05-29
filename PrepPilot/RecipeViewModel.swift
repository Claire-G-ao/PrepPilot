//
//  RecipeViewModel.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-11.
//

import Foundation
internal import Combine

class RecipeViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var isLoading = false

    func fetchRecipes(cuisine: String, diet: String, intolerance: String, ingredients: String, time: String) {
        self.isLoading = true
        
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.spoonacular.com"
        components.path = "/recipes/complexSearch"
        
        components.queryItems = [
            URLQueryItem(name: "apiKey", value: "4b6462ecf1fe49a688b05735b6aa2a42"),
            URLQueryItem(name: "cuisine", value: cuisine),
            URLQueryItem(name: "diet", value: diet),
            URLQueryItem(name: "intolerances", value: intolerance),
            URLQueryItem(name: "includeIngredients", value: ingredients),
            URLQueryItem(name: "maxReadyTime", value: time),
            URLQueryItem(name: "addRecipeInformation", value: "true"),
            URLQueryItem(name: "instructionsRequired", value: "true"),
            URLQueryItem(name: "number", value: "5")
        ]
        
        guard let url = components.url else { return }
        
        print(url)
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decodedResponse = try JSONDecoder().decode(RecipeResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.recipes = decodedResponse.results
                        self.isLoading = false
                    }
                } catch {
                    print("Decoding error: \(error)")
                    DispatchQueue.main.async { self.isLoading = false }
                }
            }
        }.resume()
    }
}
