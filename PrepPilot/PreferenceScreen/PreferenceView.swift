//
//  PreferenceView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-04-10.
//

import SwiftUI

struct PreferenceView: View {
    @State private var cookingTime: Double = 0
    @State private var selectedCuisine: Set<String> = []
    @State private var selectedDiet: Set<String> = []
    @State private var selectedIntolerance: Set<String> = []
    
    var body: some View {
        NavigationStack {
            ScrollView {
                HeaderView(selectedDiet: $selectedDiet, selectedIntolerance: $selectedIntolerance)
                CuisineTypeCard(selectedCuisine: $selectedCuisine)
                    .padding(.vertical)
                CookingTimeCard(cookingTime: $cookingTime)
                    .padding(.bottom)
                ServingSizeCard()
                    .padding(.bottom)
            }
            GenerateRecipeCard(selectedCuisine: $selectedCuisine, selectedDiet: $selectedDiet, selectedIntolerance: $selectedIntolerance, cookingTime: $cookingTime)
        }
    }
}

struct HeaderView: View {
    @Binding var selectedDiet: Set<String>
    @Binding var selectedIntolerance: Set<String>
    
    var body: some View {

        VStack (alignment: .leading){
            HStack {
                Text("Cooking Preferences")
                    .font(.title)
                    .fontWeight(.semibold)
              
                Spacer()
                
                NavigationLink {
                    DietaryRestrictionView(selectedDiet: $selectedDiet, selectedIntolerance: $selectedIntolerance)
                } label: {
                    Text("Dietary")
                        .underline()
                        .foregroundStyle(Color.gray)
                }
            }
            
            Text("Customize your cooking experience")
                .font(.caption)
                .foregroundStyle(Color.gray)
                .padding(.vertical, 0.5)
        }
        .padding(.horizontal)
    }

}
    
#Preview {
    PreferenceView()
}

