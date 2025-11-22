//
//  GradientBackgroundView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct GradientBackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color.orange,          // top
                Color(red: 0.0, green: 0.25, blue: 0.7)  // deep blue bottom
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
