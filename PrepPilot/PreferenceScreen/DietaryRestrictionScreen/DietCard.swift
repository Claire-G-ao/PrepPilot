//
//  DietCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-05.
//

import SwiftUI

struct DietCard: View {
    @Binding var selectedDiet: Set<String>

    let columns = [GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12)]

    let dietPreferences: [PreferenceItem] = [
        PreferenceItem(id: "vegan", imageName: "leaf.fill", title: "Vegan"),
        PreferenceItem(id: "vegetarian", imageName: "carrot.fill", title: "Vegetarian"),
        PreferenceItem(id: "lacto-vegetarian", imageName: "drop.fill", title: "Lacto-Vegetarian"),
        PreferenceItem(id: "ovo-vegetarian", imageName: "circle.inset.filled", title: "Ovo-Vegetarian"),
        PreferenceItem(id: "ketogenic", imageName: "bolt.fill", title: "Keto"),
        PreferenceItem(id: "paleo", imageName: "fossil.shell.fill", title: "Paleo"),
        PreferenceItem(id: "primal", imageName: "hand.raised.fill", title: "Primal"),
        PreferenceItem(id: "low-fodmap", imageName: "heart.text.square.fill", title: "Low FODMAP"),
        PreferenceItem(id: "pescetarian", imageName: "fish.fill", title: "Pescetarian")
    ]
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Diet Preferences")
                .font(.title2)
                .padding(.bottom)
            
            LazyVGrid (columns: columns, spacing: 20) {
                ForEach(dietPreferences) {item in
                    preferenceButton(item: item)
                }
            }
        }
        .padding()
        

    }
    
    func preferenceButton(item: PreferenceItem) -> some View {
        let isSelected = selectedDiet.contains(item.id)
        
        return Button(action: {
            if isSelected {
                selectedDiet.remove(item.id)
            } else {
                selectedDiet.insert(item.id)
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
