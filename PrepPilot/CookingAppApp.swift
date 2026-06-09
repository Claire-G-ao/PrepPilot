//
//  CookingAppApp.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-03-18.
//

import SwiftUI
import SwiftData
import Foundation

@main
struct CookingAppApp: App {    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Ingredient.self)
    }
}
