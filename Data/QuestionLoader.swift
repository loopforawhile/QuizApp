//
//  QuestionLoader.swift
//  QuizApp
//
//  Created by Mustafa Özkan on 11.08.2025.
//

import Foundation

enum QuestionLoader{
    static func loadFromBundle(filename: String = "questions") -> [Question]{
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("X \(filename).json not found in bundle")
            return []
        }
        do{
            let data = try Data(contentsOf: url)
            
            let decoder = JSONDecoder()
            let questions = try decoder.decode([Question].self, from: data)
            return questions
        } catch {
            print("X  Failed to decode \(filename).json: \(error)")
            return []
            
        }
    }
}
