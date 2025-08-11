//
//  QuizViewModel.swift
//  QuizApp
//
//  Created by Mustafa Özkan on 24.07.2025.
//

import Foundation

class QuizViewModel:ObservableObject{
    
    @Published var questions: [Question] = []
    
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var showResults = false
    @Published var answerSelected: Bool = false
    @Published var isAnswerCorrect:Bool = false
    
    var totalQuestions: Int { questions.count }
    
    
                                    //With this init we can load the questions from JSON.
    init(){
        let loaded = QuestionLoader.loadFromBundle(filename: "questions")
        
        if loaded.isEmpty{
            self.questions = [
                Question(questionText: "What is 5 + 3?", options: ["5", "8", "9", "7"], correctAnswerIndex: 1),
                Question(questionText: "What color is the sky on a clear day?", options: ["Blue", "Red", "Green", "Yellow"], correctAnswerIndex: 0),
                Question(questionText: "How many legs does a spider have?", options: ["6", "8", "10", "12"], correctAnswerIndex: 1)
            ]
        } else {
            self.questions = loaded
        }
    }
    
    
    
    var progressValue: Double{
        //Double(currentQuestionIndex) / Double(max( totalQuestions,1))   //At least 1
        
        let answerBump = answerSelected ? 1 : 0
        let done = currentQuestionIndex + answerBump
        return Double(done) / Double(max(totalQuestions , 1))
        // With this way we can see the progress on the bar when we select the answer. The other way was we had to press next to see the progress.
        
    }
    
                        // We can access the question easily with this.
    var currentQuestion:Question{
        questions[min(currentQuestionIndex, max(questions.count - 1 , 0))]
    }
    
    var correctAnswerText:String{
        let q = currentQuestion
        return q.options[q.correctAnswerIndex]
    }
    
    func selectedAnswer(at index: Int){
        guard !answerSelected else{return}
        answerSelected = true
        isAnswerCorrect = index == questions[currentQuestionIndex].correctAnswerIndex
        if isAnswerCorrect{
            score += 1
        }
        
    }
    
    func nextQuestion(){
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
            answerSelected = false
            
        } else{
            showResults = true
        }
    }
    
    func restartQuiz(){
        currentQuestionIndex = 0
        score = 0
        showResults = false
        answerSelected = false
    }
    
    
}
