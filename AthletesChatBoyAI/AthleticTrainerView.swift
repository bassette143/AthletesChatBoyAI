//
//  AthleticTrainerView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

// AthleticTrainerView.swift
import SwiftUI

struct AthleticTrainerView: View {
    var body: some View {
        NavigationStack {
            GradientBackgroundView()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        // Title
                        Text("Athletic Trainer")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                            .padding(.top, 40)

                        // Attach medical forms card
                        AttachCardView(
                            title: "Attach medical / physical forms here",
                            systemImage: "folder.badge.plus"
                        )

                        // Dashboard tiles (tasks)
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Tasks")
                                .font(.title2.bold())
                                .foregroundStyle(.white)

                            DashboardTileView(title: "Add Athlete") {
                                // navigate to add-athlete form
                            }
                            NavigationLink {
                                TrainerAddAthleteView()
                            } label: {
                                DashboardTileView(title: "Add Athlete")
                            }

                            DashboardTileView(title: "Injury Reports") { }
                            DashboardTileView(title: "Cleared Athletes") { }
                            DashboardTileView(title: "Concussion / ImPACT List") { }
                        }

                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }
            }
        }
    }


// Simple card for “attach documents” area
struct AttachCardView: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: systemImage)
                .font(.system(size: 32))
                .foregroundStyle(.blue)

            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.leading)

            Spacer()
        }
        .padding()
        .background(.ultraThickMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 4, y: 2)
    }
}

// Reusable tile button
struct DashboardTileView: View {
    let title: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(.ultraThickMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(radius: 3, y: 2)
        }
        .buttonStyle(.plain)
    }
}

#Preview("Athletic Trainer Main", traits: .sizeThatFitsLayout) {
    AthleticTrainerView()
}
