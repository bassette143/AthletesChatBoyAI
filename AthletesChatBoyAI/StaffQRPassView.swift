//
//  StaffQRPassView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

import SwiftUI

struct StaffQRPassView: View {
    var body: some View {
        GradientBackgroundView()
            VStack(spacing: 24) {
                Text("Staff QR Pass")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 24)

                Text("Show this code at the gate for entry.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))

                // QR placeholder
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)
                    .frame(width: 220, height: 220)
                    .overlay(
                        Image(systemName: "qrcode")
                            .resizable()
                            .scaledToFit()
                            .padding(32)
                            .foregroundColor(.black)
                    )

                VStack(alignment: .leading, spacing: 4) {
                    InfoRow(label: "Game", value: "Panthers vs Lions")
                    InfoRow(label: "Date", value: "September 15")
                    InfoRow(label: "Role", value: "Alicia Nelson – Security")
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 32)

                Spacer()

                VStack(spacing: 12) {
                    Button {
                        // save to photos
                    } label: {
                        Text("Save to Photos")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }

                    Button {
                        // share pass
                    } label: {
                        Text("Share Pass")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.9))
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 24)
            }
        }
    }


struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text("\(label):")
                .fontWeight(.semibold)
            Spacer()
            Text(value)
        }
        .font(.subheadline)
    }
}
