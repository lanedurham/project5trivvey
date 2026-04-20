//
//  ContentView.swift
//  project5trivvey
//
//  Created by Lane Durham on 4/19/26.
//

import SwiftUI

struct ContentView: View {
    // store questions
    @State private var questions: [Question] = []
    
    var body: some View {
        NavigationStack {
            List {
                // Add NavigationLink to QuestionView for each question
                ForEach($questions) { $question in
                    NavigationLink {
                        QuestionView(question: $question)
                    } label: {
                        Text(question.question)
                            .lineLimit(1)
                    }
                }
            }
            // Add navigationTitle
            .navigationTitle("Questions")
            // Add shuffle button in toolbar
            .toolbar {
                Button {
                    questions.shuffle()
                } label: {
                    Image(systemName: "shuffle")
                }
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            // decode the questions
            let decoded = try! JSONDecoder().decode([Question].self, from: data)
            questions = decoded
        }
    }
}

#Preview {
    ContentView()
}
