//
//  SportRowView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct SportRowView: View {
    let sportName: String
    let levelText: String
    
    var body: some View {
        HStack {
            Text(sportName)
                .font(.body)
            Spacer()
            Text(levelText)
                .font(.subheadline)
                .foregroundColor(.blue)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.9))
        .overlay(
            Rectangle()
                .frame(height: 0.5)
                .foregroundColor(Color.gray.opacity(0.3)),
            alignment: .bottom
        )
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    SportRowView(sportName: "Football (Boys)", levelText: "Boys")
        .padding()
}
