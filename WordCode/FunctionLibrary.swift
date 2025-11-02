//
//  FunctionLibrary.swift
//  WordCode
//
//  Created by Tatyana on 02/11/2025.
//

import Foundation
import SwiftUI

class FunctionLibrary: ObservableObject {
    
    let normLetters = "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqGrRsStTuUvVwWxXyYzZ"
    let codedLetters = "zZaAyYxXwWvVuUtTsSrRqQpPoOnNmMlLkKjJiIhHgGfFeEdDcCbBaA"
    
    
    func codeWord2(wordToCode: String) -> String {
        
        var codedWord2 = ""
        
        for letter in wordToCode {
            let indexNorm = normLetters.firstIndex(of: letter)
            if indexNorm != nil {
                let codedLetter = codedLetters[indexNorm!]
                codedWord2.append(codedLetter)
            } else {
                codedWord2.append(letter)
            }
        }
        return codedWord2
    }
    

    
    
    func deCodeWord2(wordToDeCode: String) -> String {
        
        var normWord2 = ""
        
        for letter in wordToDeCode {
            let indexCoded = codedLetters.firstIndex(of: letter)
            if indexCoded != nil {
                let normLetter = normLetters[indexCoded!]
                normWord2.append(normLetter)
            } else {
                normWord2.append(letter)
            }
        }
        return normWord2
    }
    
    
    
    func getAlert(alertTitle: String) -> Alert {
        return Alert(title: Text(alertTitle))
    }
    
    
}
