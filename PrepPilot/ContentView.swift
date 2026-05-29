//
//  ContentView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-03-18.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @State private var hasStarted = false

    var body: some View {
        Group {
            if hasStarted {
                MainTabView()
            } else {
                SplashScreenView(hasStarted: $hasStarted)
            }
        }
    }

}

#Preview {
    ContentView()
}
