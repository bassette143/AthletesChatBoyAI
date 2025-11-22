//
//  AddAthleteFormView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//
import SwiftUI

struct AddAthleteFormView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var studentID = ""
    @State private var grade = ""
    @State private var sport = ""
    @State private var position = ""

    var body: some View {
        ZStack {
            GradientBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    Text("Add Athlete")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 24)

                    Group {
                        field("First Name", text: $firstName)
                        field("Last Name", text: $lastName)
                        field("Student ID", text: $studentID)
                        field("Grade", text: $grade)
                        field("Sport", text: $sport)
                        field("Position", text: $position)
                    }

                    Button {
                        // save logic goes here later
                    } label: {
                        Text("Save Athlete")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(18)
                    }
                    .padding(.top, 8)

                    Spacer()
                }
                .padding(.horizontal)
            }
        }
    }

    private func field(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.white)
            TextField(title, text: text)
                .textFieldStyle(.roundedBorder)
        }
    }
}

#Preview {
    NavigationStack {
        AddAthleteFormView()
    }
}
