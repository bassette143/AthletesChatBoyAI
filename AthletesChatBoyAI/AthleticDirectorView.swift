//
//  AthleticDirectorView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct AthleticDirectorView: View {
    
    // Sports list shown on the prototype
    let sports: [(name: String, level: String)] = [
        ("Cross Country", "Boys & Girls"),
        ("Volleyball", "Girls"),
        ("Football (Boys)", "Boys"),
        ("Wrestling", "Girls"),
        ("Basketball", "Boys & Girls"),
        ("Soccer", "Boys & Girls"),
        ("Baseball", "Girls"),
        ("Softball", "Girls"),
        ("Track & Field", "Girls"),
        ("Tennis", "Girls"),
        ("Flag Football", "Girls")
    ]
    
    var body: some View {
        ZStack {
            // Background gradient similar to your prototype
            LinearGradient(
                colors: [Color.orange, Color.blue],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                // Title
                Text("Welcome\nAthletic Director")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                // Attach documents card
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.95))
                    .frame(height: 120)
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "folder.badge.plus")
                                .font(.system(size: 32))
                                .foregroundColor(.blue)
                            Text("Please attach documents here")
                                .font(.headline)
                                .foregroundColor(.gray)
                        }
                    )
                
                // Sports header
                Text("Sports")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                
                // Sports list
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(sports, id: \.name) { sport in
                            // Only Football (Boys) navigates to roster for now
                            if sport.name == "Football (Boys)" {
                                NavigationLink {
                                    FootballBoysRosterView()
                                } label: {
                                    SportRowView(
                                        sportName: sport.name,
                                        levelText: sport.level
                                    )
                                }
                            } else {
                                SportRowView(
                                    sportName: sport.name,
                                    levelText: sport.level
                                )
                            }
                        }
                    }
                    .background(Color.white.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AthleticDirectorView()
    }
}
