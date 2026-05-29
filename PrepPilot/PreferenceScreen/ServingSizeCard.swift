//
//  ServingSizeCard.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-01.
//

import SwiftUI

struct ServingSizeCard: View {
    @State private var servingSize: Double = 0
    @State private var isEditing = false
    var body: some View {
        VStack (alignment: .leading) {
            Text("Serving Size")
                .font(.title)
                .bold()
            
            VStack {
                HStack {
                    Image(systemName: "person.fill")
                    Text("Number of Servings")
                    Spacer()
                    
                    Text("\(servingSize, specifier: "%.0f")")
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
                Slider (value: $servingSize,
                        in: 0...10,
                        step: 1
                ) {
                    Text("Time")
                } onEditingChanged: { editing in
                    isEditing = editing
                }
                .tint(.yellow)

                HStack {
                    Text("0")
                    Spacer()
                    Text("10")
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

#Preview {
    ServingSizeCard()
}
