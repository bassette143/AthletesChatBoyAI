//
//  TrainerAddAthleteView.swift
//  AthletesChatBoyAI
//
//  Created by Griselda Bassette on 11/22/25.
//

// TrainerAddAthleteView.swift
import SwiftUI

struct TrainerAddAthleteView: View {
    @State private var athleteName: String = ""
    @State private var studentID: String = ""
    @State private var grade: String = ""
    @State private var sport: String = ""
    @State private var level: String = ""          // Varsity / JV / Freshman
    @State private var clearedForPlay: Bool = false
    @State private var notes: String = ""

    var body: some View {
        GradientBackgroundView()
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Title
                    Text("Add Athlete")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)
                        .padding(.top, 40)

                    // White card that matches the prototype style
                    VStack(alignment: .leading, spacing: 16) {

                        Group {
                            LabeledTextField(label: "Athlete Name", text: $athleteName, placeholder: "First Last")
                            LabeledTextField(label: "Student ID", text: $studentID, placeholder: "ID number")
                            LabeledTextField(label: "Grade", text: $grade, placeholder: "9, 10, 11, 12")
                            LabeledTextField(label: "Sport", text: $sport, placeholder: "Football, Volleyball...")
                            LabeledTextField(label: "Level", text: $level, placeholder: "Varsity, JV, Freshman")
                        }

                        Toggle("Cleared for Play", isOn: $clearedForPlay)
                            .toggleStyle(.switch)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notes")
                                .font(.subheadline.bold())
                                .foregroundStyle(.secondary)

                            TextEditor(text: $notes)
                                .frame(minHeight: 80)
                                .padding(8)
                                .background(Color(.systemGray6))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    .padding()
                    .background(.ultraThickMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(radius: 6, y: 3)

                    // Save button
                    Button {
                        // Save logic later
                    } label: {
                        Text("Save Athlete")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }

                    Spacer(minLength: 30)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
    }


// Small helper for text fields inside card
struct LabeledTextField: View {
    let label: String
    @Binding var text: String
    let placeholder: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.subheadline.bold())
                .foregroundStyle(.secondary)

            TextField(placeholder, text: $text)
                .textFieldStyle(.roundedBorder)
        }
    }
}

#Preview("Trainer Add Athlete", traits: .sizeThatFitsLayout) {
    TrainerAddAthleteView()
}
