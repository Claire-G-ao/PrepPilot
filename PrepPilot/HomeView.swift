//
//  HomeView.swift
//  PrepPilot
//
//  Created by Claire Gao on 2026-04-13.
//

import SwiftUI
import WebKit

struct YouTubeView: UIViewRepresentable {
    let videoID: String

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        guard let demoURL = URL(string: "https://www.youtube.com/embed/\(videoID)?autoplay=0&rel=0") else { return }
        uiView.scrollView.isScrollEnabled = false
        uiView.load(URLRequest(url: demoURL))
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack (spacing: 40) {
                    HeaderSection()
                    BasicsSection()
                    DailyInspirationSection()
                }
            }
            
        }
    }
}

struct HeaderSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Hey")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Ready to cook something delicious?")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .frame(width: 50, height: 50)
                
            }
            .padding(.horizontal, 30)
            .padding(.bottom, 10)

            VStack(spacing: 20) {
                HStack(spacing: 15) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 50, height: 50)
                        .overlay(Text("🍳"))
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Start Cooking")
                            .font(.headline)
                            .fontWeight(.bold)
                        Text("Get Your Personalized Meal Plan")
                            .font(.caption)
                    }
                    Spacer()
                }
                .padding(.horizontal, 30)
                .padding(.top, 20)

                NavigationLink {
                    PreferenceView()
                } label: {
                    Text("Create Meal Plan")
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.white)
                        .cornerRadius(15)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .background(Color("Tertiary Color"))
            .cornerRadius(25)
            .padding(.horizontal, 30)
        }
    }
}

struct BasicsSection: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Master the Basics")
                .font(.title2.bold())
                .padding(.horizontal, 30)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    VideoCard(title: "Knife Skills", youtubeID: "G-Fg7l7G1zw")
                    VideoCard(title: "Perfect Poached Egg", youtubeID: "n5uB0PvQLlo")
                }
                .padding(.horizontal, 30)
            }
        }
    }
}

struct VideoCard: View {
    let title: String
    let youtubeID: String
    
    var body: some View {
        Link(destination: URL(string: "https://www.youtube.com/watch?v=\(youtubeID)")!) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack {
                    AsyncImage(url: URL(string: "https://img.youtube.com/vi/\(youtubeID)/hqdefault.jpg")) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray
                    }
                    .frame(width: 200, height: 120)
                    
                    
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 40))
                        .foregroundColor(.white.opacity(0.9))
                        .shadow(radius: 5)
                }
                .frame(width: 200, height: 120)
                .clipped()
                
                Text(title)
                    .padding()
                    .font(.headline)
                    .foregroundColor(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
    }
}

struct DailyInspirationSection: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Daily Inspiration")
                .font(.title2.bold())
            VStack (spacing: 20) {
                RecipeCard(title: "Spicy Thai Chicken")
                RecipeCard(title: "Dumpling")
            }
        }
        .padding(.horizontal, 30)
            
    }
}

struct RecipeCard: View {
    let title: String
    var body: some View {
        VStack(spacing: 0) {
            // Main Image
            Image(title)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 250)
                .clipped()
            
            HStack {
                Text(title)
                    .font(.headline)
                
                Spacer()
                
                NavigationLink {
                    NutritionView()
                } label: {
                    Text("Quick View")
                        .font(.subheadline.bold())
                        .foregroundStyle(Color.black)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 30)
                        .background(Color("Tertiary Color"))
                        .cornerRadius(25)
                }
            }
            .padding()
        }
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    HomeView()
}
