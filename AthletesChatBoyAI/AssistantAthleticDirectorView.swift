//
//  AssistantAthleticDirectorView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

import SwiftUI

struct AssistantAthleticDirectorView: View {
    var body: some View {
        GradientBackgroundView()
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        Text("Assistant Athletic Director")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.top, 16)

                        // Bus Requests
                        Button {
                            // show bus requests
                        } label: {
                            HStack {
                                Image(systemName: "bus")
                                Text("Bus Requests")
                                    .fontWeight(.semibold)
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(
                                LinearGradient(
                                    colors: [Color.orange.opacity(0.9),
                                             Color.pink.opacity(0.7)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(18)
                        }

                        // Order Bus
                        Button {
                            // order bus action
                        } label: {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                Text("Order Bus")
                                    .fontWeight(.semibold)
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(
                                LinearGradient(
                                    colors: [Color.blue.opacity(0.9),
                                             Color.purple.opacity(0.8)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(18)
                        }

                        // Link to Staff QR Pass
                        NavigationLink {
                            StaffQRPassView()
                        } label: {
                            HStack {
                                Image(systemName: "qrcode")
                                Text("Generate Staff QR Pass")
                                    .fontWeight(.semibold)
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.white.opacity(0.2))
                            .foregroundColor(.white)
                            .cornerRadius(18)
                        }

                        // Community photos
                        Text("Community")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.top, 8)

                        SegmentedCommunityPhotosView()
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 24)
                }
            }
        }
    }


// Simple placeholder grid like the prototype
struct SegmentedCommunityPhotosView: View {
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 24) {
                Text("Photos").fontWeight(.bold)
                Text("Events")
                Text("Schedule")
                Spacer()
            }
            .foregroundColor(.white)

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<4) { _ in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.3))
                        .frame(height: 110)
                        .overlay(
                            Image(systemName: "photo")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                        )
                }
            }
        }
    }
}
