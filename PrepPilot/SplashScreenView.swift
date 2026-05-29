//
//  SplashScreenView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-04-13.
//

import SwiftUI

struct SplashScreenView: View {
    @Binding var hasStarted: Bool
    
    var body: some View {

            ZStack {
                // 1. Background
                Color("Primary Color")
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    // 2. Logo Section
                    ZStack {
                        Circle()
                            .fill(Color("Tertiary Color"))
                            .frame(width: 160, height: 160)
                            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 4)
                        
                        Image(systemName: "cooktop.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.white)
                    }
                    .padding(.bottom, 24)
                    
                    // 3. Text Section
                    Text("Prep Pilot")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.black)
                    
                    Text("Your smart cooking companion")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black.opacity(0.8))
                    
                    Spacer()
                    
                    // 4. Get Started Button
                    Button {
                        hasStarted = true
                    } label: {
                        Text("Get Started")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color("Tertiary Color"))
                            .cornerRadius(15)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 50)
                }
            }
        
    }
}


