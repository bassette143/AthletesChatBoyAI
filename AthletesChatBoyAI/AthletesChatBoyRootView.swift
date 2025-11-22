//
//  AthletesChatBoyRootView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct AthletesChatBoyRootView: View {
    var body: some View {
        TabView {
            // Your existing view
            AthleticDirectorView()
                .tabItem {
                    Label("AD", systemImage: "person.crop.square")
                }

            BusinessManagerView()
                .tabItem {
                    Label("Business", systemImage: "creditcard")
                }

            AssistantAthleticDirectorView()
                .tabItem {
                    Label("Assistant AD", systemImage: "bus")
                }

            CommunityDonationsView()
                .tabItem {
                    Label("Community", systemImage: "person.3.sequence")
                }
        }
    }
}
