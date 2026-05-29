//
//  IntoleranceCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-05.
//

import SwiftUI

struct IntoleranceCard: View {
    @Binding var selectedIntolerance: Set<String>

    let columns = [GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12),
                       GridItem(.flexible(), spacing: 12)]

    let intolerance: [PreferenceItem] = [
        PreferenceItem(id: "dairy", imageName: "drop.fill", title: "Dairy"),
        PreferenceItem(id: "egg", imageName: "circle.inset.filled", title: "Egg"),
        PreferenceItem(id: "gluten", imageName: "bag.fill", title: "Gluten"),
        PreferenceItem(id: "grain", imageName: "leaf.fill", title: "Grain"),
        PreferenceItem(id: "peanut", imageName: "circle.grid.2x1.fill", title: "Peanut"),
        PreferenceItem(id: "seafood", imageName: "fish.fill", title: "Seafood"),
        PreferenceItem(id: "shellfish", imageName: "hare.fill", title: "Shellfish"),
        PreferenceItem(id: "soy", imageName: "tag.fill", title: "Soy"),
        PreferenceItem(id: "tree nut", imageName: "circle.grid.hex.fill", title: "Tree Nut")
    ]
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Intolerance / Allergy")
                .font(.title2)
                .padding()
            
            LazyVGrid (columns: columns, spacing: 20) {
                ForEach(intolerance) {item in
                    preferenceButton(item: item)
                }
            }
            
        }
        .padding()
        

    }
    
    func preferenceButton(item: PreferenceItem) -> some View {
        let isSelected = selectedIntolerance.contains(item.id)
        
        return Button(action: {
            if isSelected {
                selectedIntolerance.remove(item.id)
            } else {
                selectedIntolerance.insert(item.id)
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
