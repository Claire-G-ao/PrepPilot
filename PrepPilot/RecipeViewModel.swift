//
//  RecipeViewModel.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-11.
//

import SwiftUI
import Foundation
internal import Combine

class RecipeViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var isLoading = false
    @Published var currentProgress: Double = 0.0
    
    private var progressTimer: AnyCancellable?

    func fetchRecipes(cuisine: String, diet: String, intolerance: String, ingredients: String, time: String) {
        self.isLoading = true
        
        let apiKey = Bundle.main.infoDictionary?["API_KEY"] as? String ?? "Key Not Found"
        
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.spoonacular.com"
        components.path = "/recipes/complexSearch"
        
        components.queryItems = [
            URLQueryItem(name: "apiKey", value: apiKey),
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
    
    private func startSimulatedProgress() {
        progressTimer?.cancel()
        
        progressTimer = Timer.publish(every: 0.05, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
            guard let self = self else { return }
            
            if self.currentProgress < 0.92 {
                withAnimation(.linear(duration: 0.05)) {
                    self.currentProgress += 0.015
                }
            }
        }
    }
    private func stopProgress(complete: Bool) {
            progressTimer?.cancel()
            
            if complete {
                withAnimation(.easeOut(duration: 0.2)) {
                    self.currentProgress = 1.0
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.isLoading = false
                }
            } else {
                self.isLoading = false
                self.currentProgress = 0.0
            }
        }
}
