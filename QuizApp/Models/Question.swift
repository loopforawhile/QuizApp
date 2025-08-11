//
//  QuizModel.swift
//  QuizApp
//
//  Created by Mustafa Özkan on 24.07.2025.
//

import Foundation

struct Question: Identifiable, Codable{
    
    let id = UUID()
    let questionText: String
    let options: [String]
    let correctAnswerIndex: Int // We'll find the correct answer with index number.
    
    // We are clarifying the keys for match
    enum CodingKeys: String, CodingKey{
        case questionText, options, correctAnswerIndex
        
    }
}
