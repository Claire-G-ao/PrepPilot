//
//  MainTabView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-05-05.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: TabItem = .home
    
    var body: some View {
        VStack(spacing: 0) {
            // Main Content Area
            ZStack {
                switch selectedTab {
                case .home:
                    HomeView()
                case .pantry:
                    PantryView()
                case .analysis:
                    AnalysisView() 
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        
    }
}

enum TabItem: String, CaseIterable {
    case home = "Home"
    case pantry = "Pantry"
    case analysis = "Analysis"
    
    var icon: String {
        switch self {
        case .home: return "house"
        case .pantry: return "basket"
        case .analysis: return "chart.bar"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabItem
    
    var body: some View {
        VStack(spacing: 0) {
            Divider()
            
            HStack {
                ForEach(TabItem.allCases, id: \.self) { tab in
                    Spacer()
                    
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: tab.icon)
                                .font(.system(size: 24))
                                .frame(width: 80, height: 36)
                                .padding(.top, 3)
    
                            
                            Text(tab.rawValue)
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.bottom, 4)
                        }
                        
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(selectedTab == tab ? Color("Secondary Color") : Color.clear)
                        )
                        .foregroundStyle(selectedTab == tab ? Color.black : Color.secondary)
                    }
                    
                    Spacer()
                }
            }
        
            
            .background(Color.white)
            .offset(y: 20)
            .ignoresSafeArea(edges: .bottom)
        }
    }
}
#Preview {
    MainTabView()
}
