//
//  AddIngredientView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-06.
//

import SwiftUI
import SwiftData
struct AddIngredientView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var name: String = ""
    @State private var amount: Double = 0.0
    @State private var unit: String = ""
    @State private var category: String = ""
    @State private var date: Date = Date()
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Add Ingredient")
                .font(.largeTitle)
                .fontWeight(.bold)
        
            
            Text("Enter ingredient details manually")
                .foregroundStyle(.gray)
                .font(.body)
                .padding(.bottom)
            
            Text("Ingredient Name")
                .font(.title2)
                .fontWeight(.semibold)
            
            TextField("e.g., Fresh Basil", text: $name)
                .padding(12)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.yellow, lineWidth: 2)
                )
                .padding(.bottom)
            
            Text("Ingredient Category")
                .font(.title2)
                .fontWeight(.semibold)
            
            TextField("e.g., Fruit", text: $category)
                .padding(12)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.yellow, lineWidth: 2)
                )
                .padding(.bottom)
            
            HStack {
                VStack (alignment: .leading){
                    Text("Quantity")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    TextField("0", value: $amount, format: .number)
                        .keyboardType(.decimalPad)
                        .padding(12)
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.yellow, lineWidth: 2)
                        )
                        .padding(.trailing)
                }
                
                VStack (alignment: .leading){
                    Text("Unit")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    TextField("pcs", text: $unit)
                        .padding(12)
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.yellow, lineWidth: 2)
                        )
                        .padding(.trailing)
                }
                
            }
            .padding(.bottom)
            
            Text("Expiry Date")
                .font(.title2)
                .fontWeight(.semibold)
            
            HStack {
                DatePicker("", selection: $date, in: Date.now...Date.distantFuture, displayedComponents: .date)
                    .labelsHidden()
                Spacer()
            }
            
            Button {
                let newIngredient = Ingredient(
                    name: name,
                    amount: amount,
                    unit: unit,
                    expiryDate: date,
                    category: category
                )
                
                modelContext.insert(newIngredient)
                
                name = ""
                amount = 0.0
                unit = ""
                category = ""
                date = Date()
                
            } label: {
                Text("Add to Pantry")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(Color(red: 236/255, green: 206/255, blue: 134/255))
                    .clipShape(RoundedRectangle(cornerRadius: 25))
            }
            .padding()
            
            
            
            Spacer()
        }
        .padding()
    }
}


