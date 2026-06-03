//
//  RecipeRecommendationView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-07.
//

import SwiftUI

struct RecipeRecommendationView: View {
    @ObservedObject var viewModel: RecipeViewModel
    var body: some View {
        Group {
            if viewModel.recipes.isEmpty {
                LoadingView(
                    progress: viewModel.currentProgress
                )
            } else {
                
            }
        }
    }
}




