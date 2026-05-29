//
//  CookingTimeCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-01.
//

import SwiftUI

struct CookingTimeCard: View {
    @Binding var cookingTime: Double
    @State private var isEditing = false
    var body: some View {
        VStack (alignment: .leading) {
            Text("Cooking Time")
                .font(.title)
                .bold()
            
            VStack {
                HStack {
                    Image(systemName: "person.fill")
                    Text("Maximum Time")
                    Spacer()
                    
                    Text("\(cookingTime, specifier: "%.0f") min")
                        .padding(.vertical, 1)
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color("Primary Color"))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color("Tertiary Color"), lineWidth: 1)
                        )
                    
                }
                Slider (value: $cookingTime,
                        in: 0...120,
                        step: 1
                ) {
                    Text("Time")
                } onEditingChanged: { editing in
                    isEditing = editing
                }
                .tint(.yellow)

                HStack {
                    Text("0 min")
                    Spacer()
                    Text("120 min")
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1) 
            )
            
        }
        .padding(.horizontal)
    }
}

