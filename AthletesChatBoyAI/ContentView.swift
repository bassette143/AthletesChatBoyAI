//
//  ContentView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct ContentView: View {
    @State private var message = ""
    @State private var response = ""
    let openAI = OpenAIService()

    var body: some View {
        VStack(spacing: 20) {

            Text("AthletesChatBoy AI")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Ask something…", text: $message)
                .textFieldStyle(.roundedBorder)
                .padding()

            Button("Send") {
                Task {
                    response = try await openAI.sendMessage(message)
                }
            }
            .padding()
            .buttonStyle(.borderedProminent)

            ScrollView {
                Text(response)
                    .padding()
            }

            Spacer()
        }
        .padding()
    }
}
