//
//  BusinessManagerView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

import SwiftUI

struct BusinessManagerView: View {
    var body: some View {
        GradientBackgroundView()
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Title
                    Text("Business Manager")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 16)

                    // Attach insurance card
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 12) {
                            Image(systemName: "paperclip")
                                .font(.title2)
                            Text("Attach insurance for all athletes here")
                                .font(.subheadline)
                                .multilineTextAlignment(.leading)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.ultraThinMaterial)
                    .cornerRadius(18)

                    // Paid Insurance
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Paid Insurance")
                            .font(.headline)
                        ForEach(sampleInsurance, id: \.name) { item in
                            HStack {
                                Text(item.name)
                                Spacer()
                                Text(item.date)
                            }
                            .font(.subheadline)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(18)

                    // Budget
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Budget")
                            .font(.headline)
                        Text("$45,000.00")
                            .font(.title3)
                            .fontWeight(.bold)
                        HStack {
                            Text("Equipment")
                            Spacer()
                            Text("$5,000")
                        }
                        HStack {
                            Text("Title I")
                            Spacer()
                            Text("$5,000")
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(18)

                    // Expenses
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Expenses")
                            .font(.headline)

                        ForEach(sampleExpenses, id: \.label) { item in
                            HStack {
                                Text(item.label)
                                Spacer()
                                Text(item.amount)
                                    .foregroundColor(item.isPositive ? .green : .white)
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(18)

                    Spacer(minLength: 16)
                }
                .foregroundColor(.white)
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
        }
    }


// Simple sample data
struct InsuranceItem {
    let name: String
    let date: String
}

let sampleInsurance: [InsuranceItem] = [
    .init(name: "John Martinez",   date: "Sep 2, 2023"),
    .init(name: "Ariana Cruz",     date: "Oct 10, 2023"),
    .init(name: "Jeremiah Allen",  date: "Jan 12, 2024"),
    .init(name: "Mariah Delgado",  date: "Mar 18, 2024"),
    .init(name: "Marcus Reed",     date: "May 4, 2024")
]

struct ExpenseItem {
    let label: String
    let amount: String
    let isPositive: Bool
}

let sampleExpenses: [ExpenseItem] = [
    .init(label: "Security",       amount: "$2,000", isPositive: false),
    .init(label: "Ticket Taker",   amount: "$5,000", isPositive: false),
    .init(label: "Referees",       amount: "$3,000", isPositive: false),
    .init(label: "Transportation", amount: "$2,00",  isPositive: true) // green in PDF
]
