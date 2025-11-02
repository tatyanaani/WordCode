//
//  CodingView.swift
//  WordCode
//
//  Created by Tatyana on 02/11/2025.
//

import SwiftUI

struct CodingView: View {
    
    @State var textEditorText: String = ""
    @State var wordIsCoded: Bool = false
    @State var showAlert: Bool = false
    @State var alertTitle: String = ""
    
    var body: some View {
        ZStack{
            LinearGradient(
                gradient: Gradient(colors: [Color(#colorLiteral(red: 0.9764705896, green: 0.850980401, blue: 0.5490196347, alpha: 1)), Color(#colorLiteral(red: 0.721568644, green: 0.8862745166, blue: 0.5921568871, alpha: 1))]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing)
            VStack(spacing: 30) {
                TextEditor(text: $textEditorText)
                    .frame(width: 300,height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: .gray.opacity(0.5), radius: 10, x: 5, y: 5)
                HStack(spacing: 30) {
                    Button {
                        if !wordIsCoded {
                            codeWord()
                        } else {
                            showAlert.toggle()
                        }
                    } label: {
                        Text("Code".uppercased())
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(Color(#colorLiteral(red: 0.9607843161, green: 0.7058823705, blue: 0.200000003, alpha: 1)))
                            .padding(10)
                            .background(wordIsCoded ? .red : .white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .shadow(color: .gray.opacity(0.5), radius: 10, x: 5, y: 5)
                    }
                    
                    Button {
                        if wordIsCoded {
                            deCodeWord()
                        }else{
                            showAlert.toggle()
                        }
                        
                    } label: {
                        Text("Decode".uppercased())
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(Color(#colorLiteral(red: 0.3411764801, green: 0.6235294342, blue: 0.1686274558, alpha: 1)))
                            .padding(10)
                            .background(wordIsCoded ? .white : .red)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .shadow(color: .gray.opacity(0.5), radius: 10, x: 5, y: 5)
                    }
                }
                
            }
        }
        .ignoresSafeArea(.all)
        .alert(isPresented: $showAlert) {
          getAlert()
        }
       
    }
    
    func codeWord() {
        let inputWord = textEditorText
        let normLetters = "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqGrRsStTuUvVwWxXyYzZ"
        let codedLetters = "zZaAyYxXwWvVuUtTsSrRqQpPoOnNmMlLkKjJiIhHgGfFeEdDcCbBaA"
        var codedWord = ""
        
        for letter in inputWord {
            let indexNorm = normLetters.firstIndex(of: letter)
            if indexNorm != nil {
                let codedLetter = codedLetters[indexNorm!]
                codedWord.append(codedLetter)
            } else {
                codedWord.append(letter)
            }
        }
            
        textEditorText = codedWord
        wordIsCoded.toggle()
        
    }
    
    func deCodeWord() {
        let inputWord = textEditorText
        let normLetters = "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqGrRsStTuUvVwWxXyYzZ"
        let codedLetters = "zZaAyYxXwWvVuUtTsSrRqQpPoOnNmMlLkKjJiIhHgGfFeEdDcCbBaA"
        var normWord = ""
        
        for letter in inputWord {
            let indexCoded = codedLetters.firstIndex(of: letter)
            if indexCoded != nil {
                let normLetter = normLetters[indexCoded!]
                normWord.append(normLetter)
            } else {
                normWord.append(letter)
            }
        }
            
        textEditorText = normWord
        wordIsCoded.toggle()
    }
    
    func getAlert() -> Alert {
        
        if wordIsCoded {
            alertTitle = "Word is coded!"
        } else {
            alertTitle = "Word is decoded!"
        }
        
        return Alert(title: Text(alertTitle))
    }
}

#Preview {
    CodingView()
}
