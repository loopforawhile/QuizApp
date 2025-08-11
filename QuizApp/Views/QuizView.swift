//
//  ContentView.swift
//  QuizApp
//
//  Created by Mustafa Özkan on 24.07.2025.
//

import SwiftUI

struct QuizView: View {
    
    @StateObject private var viewModel = QuizViewModel()
    
    var body: some View {
        if viewModel.showResults {
            Text("Quiz Completed!")
                .font(.largeTitle).bold()
            Text("Your Score : \(viewModel.score) / \(viewModel.questions.count)")
                .font(.title2)
            Button("Restart") {
                viewModel.restartQuiz()
            }
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .clipShape(.ellipse)
        }
        else{
            let currentQuestion = viewModel.questions[viewModel.currentQuestionIndex]
            VStack(spacing:20){
                VStack(spacing:8){
                    Text("Question \(viewModel.currentQuestionIndex + 1) of \(viewModel.totalQuestions)")
                        .font(.headline)
                    
                    ProgressView(value: viewModel.progressValue, total: 1)
                        .animation(.easeInOut(duration: 0.25), value: viewModel.answerSelected)
                        .animation(.easeInOut(duration: 0.25), value: viewModel.currentQuestionIndex)
                }
                Text("Question \(viewModel.currentQuestionIndex + 1)")
                    .font(.headline)
                Text(currentQuestion.questionText)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                ForEach(0..<currentQuestion.options.count, id: \.self){ index in
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.25)){
                            viewModel.selectedAnswer(at: index)
                        }
                    }, label: {
                        Text(currentQuestion.options[index])
                            .padding()
                            .frame(width: 100,height: 100)
                            .background(.blue)
                            .foregroundStyle(.white)
                            .clipShape(Circle())
                    })
                    .disabled(viewModel.answerSelected)
                }
                
                if viewModel.answerSelected {
                    
                    Text(viewModel.isAnswerCorrect ? "Correct answer !" : "Ooops, correct answer is \(viewModel.correctAnswerText)")
                        .font(.headline)
                        .foregroundStyle(viewModel.isAnswerCorrect ? .green : .red)
                        .padding(.top,4)
                    
                    Button("Next") {
                        viewModel.nextQuestion()
                    }
                    .padding(.top)
                    
                    
                }
            }
            .animation(.easeInOut(duration: 0.25), value: viewModel.answerSelected) // When answerSelected change, animation will start.
            .padding()
            
        }
        
    }
    private func buttonColor(for index: Int) -> Color {
        guard viewModel.answerSelected else {return .blue}
        return index == viewModel.questions[viewModel.currentQuestionIndex].correctAnswerIndex ? .green : .red
    }
}

#Preview {
    QuizView()
}
