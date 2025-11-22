//
//  CommuityDonationsView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

import SwiftUI

struct CommunityDonationsView: View {
    @State private var amountText: String = ""

    var body: some View {
        GradientBackgroundView()
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Community & Donations")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 16)

                    // Donation card
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Support Our Athletics")
                            .font(.headline)

                        TextField("$ Amount", text: $amountText)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white.opacity(0.15))
                            .cornerRadius(12)

                        HStack(spacing: 12) {
                            DonationQuickButton(label: "$50", amount: "50", text: $amountText)
                            DonationQuickButton(label: "$100", amount: "100", text: $amountText)
                            DonationQuickButton(label: "$250", amount: "250", text: $amountText)
                        }

                        Button {
                            // handle donate
                        } label: {
                            Text("Donate")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(18)
                        }

                        Text("All donations go directly to the official athletics account.")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                        Text("Secured payment processing")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.ultraThinMaterial)
                    .cornerRadius(22)

                    // Photos / Events / Schedule with grid
                    SegmentedCommunityPhotosView()

                    Spacer(minLength: 24)
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
        }
    }


struct DonationQuickButton: View {
    let label: String
    let amount: String
    @Binding var text: String

    var body: some View {
        Button {
            text = amount
        } label: {
            Text(label)
                .fontWeight(.semibold)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.2))
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
}
