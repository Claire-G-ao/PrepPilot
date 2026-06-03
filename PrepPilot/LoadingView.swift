//
//  LoadingView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-06.
//

import SwiftUI

struct LoadingView: View {
    let progress: Double

    var percentageText: String {
        let percent = min(Int(progress * 100), 100)
        return "\(percent)%"
    }
    
    var body: some View {
        VStack (spacing: 20) {
            ZStack {
                Circle()
                    .fill(Color("Tertiary Color"))
                    .frame(width: 90, height: 90)
                
                ProgressView()
                    .controlSize(.large)
                    .tint(.gray)
                    .scaleEffect(1.2)
            }
            
            VStack(spacing: 12) {
                Text("Generating Your Meal Plan")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.black)
                
                Text("Finding recipes that match your pantry and preferences...")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            VStack(spacing: 16) {
                ProgressView(value: min(progress, 1.0), total: 1.0)
                    .tint(Color("Tertiary Color"))
                    .background(Color(.systemGray6))
                    .scaleEffect(x: 1, y: 3.0, anchor: .center)
                    .clipShape(Capsule())
                    .padding(.horizontal, 30)
                
                Text(percentageText)
                    .font(.body)
                    .monospacedDigit()
                    .foregroundColor(.secondary)
                    .bold()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        
    }
}
