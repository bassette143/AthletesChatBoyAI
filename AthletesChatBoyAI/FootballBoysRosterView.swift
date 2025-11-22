//
//  FootballBoysRosterView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct FootballBoysRosterView: View {

    struct Player: Identifiable {
        let id = UUID()
        let number: Int
        let name: String
        let position: String
        let grade: String
    }

    // sample players – replace with real data later
    let players: [Player] = [
        Player(number: 1,  name: "John Smith",      position: "QB", grade: "12"),
        Player(number: 5,  name: "Mike Johnson",    position: "RB", grade: "11"),
        Player(number: 10, name: "Chris Williams",  position: "WR", grade: "10"),
        Player(number: 22, name: "David Brown",     position: "LB", grade: "12")
    ]

    var body: some View {
        ZStack {
            GradientBackgroundView()

            VStack(alignment: .leading, spacing: 12) {
                Text("Football – Boys Roster")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 24)

                List {
                    ForEach(players) { player in
                        NavigationLink {
                            AthleteDashboardView(player: player.name)
                        } label: {
                            HStack {
                                Text("#\(player.number)")
                                    .fontWeight(.bold)
                                Text(player.name)
                                Spacer()
                                Text(player.position)
                                Text("Gr. \(player.grade)")
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.clear)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    NavigationStack {
        FootballBoysRosterView()
    }
}
