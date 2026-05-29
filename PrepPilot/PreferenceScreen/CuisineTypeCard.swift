//
//  CuisineTypeCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-01.
//

import SwiftUI

struct CuisineTypeCard: View {
    @Binding var selectedCuisine: Set<String>

    let columns = [GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12)]

    let cuisineTypes: [PreferenceItem] = [
        PreferenceItem(id: "italian", imageName: "fork.knife", title: "Italian"),
        PreferenceItem(id: "mexican", imageName: "flame.fill", title: "Mexican"),
        PreferenceItem(id: "chinese", imageName: "cup.and.saucer.fill", title: "Chinese"),
        PreferenceItem(id: "indian", imageName: "camera.macro", title: "Indian"),
        PreferenceItem(id: "american", imageName: "takeoutbag.and.cup.and.straw.fill", title: "American"),
        PreferenceItem(id: "japanese", imageName: "fish.fill", title: "Japanese"),
        PreferenceItem(id: "mediterranean", imageName: "sun.max.fill", title: "Mediterranean"),
        PreferenceItem(id: "french", imageName: "wineglass.fill", title: "French"),
        PreferenceItem(id: "thai", imageName: "leaf.fill", title: "Thai")
    ]
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Cuisine Types")
                .font(.title2)
            
            LazyVGrid (columns: columns, spacing: 20) {
                ForEach(cuisineTypes) {item in
                    preferenceButton(item: item)
                }
            }
        }
        .padding(.horizontal)
        

    }
    
    func preferenceButton(item: PreferenceItem) -> some View {
        let isSelected = selectedCuisine.contains(item.id)
        
        return Button(action: {
            if isSelected {
                selectedCuisine.remove(item.id)
            } else {
                selectedCuisine.insert(item.id)
            }
        }) {
            VStack {
                Image(systemName: item.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25, height: 25)
                    .padding(15)
                    .background(
                        Circle()
                            .fill(Color("Primary Color"))
                    )
                
                Text(item.title)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .background(isSelected ? Color("Tertiary Color") : Color.white)
            .cornerRadius(12) 
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color("Tertiary Color") : Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}


