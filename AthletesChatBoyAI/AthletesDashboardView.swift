//
//  AthletesDashboardView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

import SwiftUI

struct AthleteDashboardView: View {
    let player: String

    var body: some View {
        ZStack {
            GradientBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    Text("Athlete Dashboard")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 24)

                    Text(player)
                        .font(.headline)
                        .foregroundColor(.white)

                    // Example cards – match your PDF layout as needed
                    Group {
                        dashboardCard(title: "Physical", detail: "Uploaded / Approved")
                        dashboardCard(title: "EKG", detail: "On File")
                        dashboardCard(title: "Baseline Concussion Test", detail: "Completed")
                        dashboardCard(title: "Insurance", detail: "Current")
                    }

                    NavigationLink {
                        AddAthleteFormView()
                    } label: {
                        Text("Edit / Add Athlete Information")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(18)
                    }
                    .padding(.top, 8)

                    Spacer()
                }
                .padding(.horizontal)
            }
        }
    }

    // small helper view
    private func dashboardCard(title: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline)
            Text(detail)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.9))
        .cornerRadius(16)
    }
}

#Preview {
    NavigationStack {
        AthleteDashboardView(player: "John Smith")
    }
}
