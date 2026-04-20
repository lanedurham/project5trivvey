//
//  QuestionView.swift
//  project5trivvey
//
//  Created by Lane Durham on 4/19/26.
//

import SwiftUI

struct QuestionView: View {
    @Binding var question: Question
    @State private var selectedAnswer: String? = nil
    @State private var isCorrect: Bool? = nil
    
    var body: some View {
        VStack {
            Text(question.question)
                .font(.title)
                .fontWeight(.bold)
                .padding(.vertical, 30)
            
            VStack {
                HStack {
                    answerButton(label: "A", text: question.A)
                    answerButton(label: "B", text: question.B)
                }
                
                HStack {
                    answerButton(label: "C", text: question.C)
                    answerButton(label: "D", text: question.D)
                }
            }
            
            if let isCorrect {
                Text(isCorrect ? "Correct!" : "Incorrect. Try again.")
                    .padding(.vertical, 20)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(isCorrect ? .green : .red)
            }
            
            Spacer()
        }
        .padding()
    }
    
    func answerButton(label: String, text: String) -> some View {
        Button {
            selectedAnswer = label
            isCorrect = (label == question.answer)
            
        } label: {
            Text("\(label): \(text)")
                .padding()
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .background(buttonColor(label))
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
    
    func buttonColor(_ label: String) -> Color {
        if label == selectedAnswer {
            return (label == question.answer) ? .green : .red
        }
        
        return .gray
    }
}

#Preview {
    @Previewable @State var sample = Question(
        question: "Sample Question",
        A: "Answer A",
        B: "Answer B",
        C: "Answer C",
        D: "Answer D",
        answer: "A"
    )
    
    NavigationStack {
        QuestionView(question: $sample)
    }
}
