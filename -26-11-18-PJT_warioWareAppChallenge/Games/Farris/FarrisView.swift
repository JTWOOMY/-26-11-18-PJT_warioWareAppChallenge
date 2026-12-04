//
//  warioWareTemplate.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct FarrisView: View
{
    // CHANGE THIS VALUE TO CHANGE THE COUNTDOWN TIMER
    @State private var viewRemaining = 3.0
    
    // CHANGE THIS VALUE TO CHANGE THE PRE-COUNTDOWN TIMER
    @State private var secondsRemaining = 5.0
    
    @Environment(\.dismiss) private var dismiss
    @State private var isRunning = false
    @State private var timerText = ""
    
    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    
    @State private var board: [String] = Array(repeating: "", count: 9)
    @State private var isXTurn: Bool = true
    @State private var gameOver: Bool = false
    @State private var winner: String? = nil
    @State private var hasFinished: Bool = false
    
    let winningCombination: [[Int]] = [
        [0, 1, 2], [3, 4, 5], [6, 7, 8],
        [0, 3, 6], [1, 4, 7], [2, 5, 8],
        [0, 4, 8], [2, 4, 6]
    ]
    
    var body: some View
    {
        ZStack
        {
            // PUT YOUR CODE IN THIS AREA, DO NOT INTERFERE WITH THE TIMER
            VStack {
                
                Text("Tik Tak Go")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding()
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10) {
                                ForEach(0..<9) { index in
                                    Button(action: { tapSquare(at: index) }) {
                                        Text(board[index])
                                            .font(.system(size: 50, weight: .bold))
                                            .frame(width: 80, height: 80)
                                            .background(Color.blue.opacity(0.3))
                                            .cornerRadius(10)
                        }
                    }
                }
                .padding()
                
                if gameOver {
                    Text(winner == nil ? "Its a Draw!" : "\(winner!) Wins!")
                        .font(.title)
                        .foregroundColor(.red)
                        .padding()
                }
            }
            .alert(isPresented: $gameOver) {
                Alert(title: Text("Game Over"), message: Text(winner == nil ? "Its a Draw!" :"\(winner!) Wins!"), dismissButton: .default(Text("OK")))
            }
            
            
            // -----------------------------------------------------------
            VStack
            {
                Spacer()
                HStack
                {
                    ZStack
                    {
                        Rectangle()
                            .frame(width: CGFloat(310), height: 25)
                            .foregroundColor(Color.black)
                        Rectangle()
                            .frame(width: CGFloat((viewRemaining * 100)), height: 15)
                            .foregroundColor(Color.red)
                    }
                    
                    Text("\(Int(viewRemaining))")
                        .font(.largeTitle)
                        .onReceive(timer) { _ in
                            if secondsRemaining > 0
                            {
                                secondsRemaining -= 0.1
                            }
                            if secondsRemaining <= 0
                            {
                                if viewRemaining > 0
                                {
                                    viewRemaining -= 0.1
                                }
                                else
                                {
                                    if !hasFinished
                                    {
                                        hasFinished = true
                                        
                                        if winner == "X" || winner == "O"
                                        {
                                            imageState = "warioWin"
                                        }
                                        else
                                        {
                                            imageState = "warioLoss"
                                        }
                                    }
                                    resetGame()
                                    gameChangeState = 0
                                    
                                    dismiss()
                                }
                            }
                        }
                }
                // ADJUST DISTANCE BETWEEN THE TIMER AND NAME ----------
                    .padding(.bottom, 20)
                
                // PUT YOUR NAME HERE =========================
                Text("Made By: Farris")
            }
        }
    }
    
    func tapSquare(at index: Int) {
        guard board[index] == "", !gameOver else {return}
        board[index] = isXTurn ? "X" : "O"
        isXTurn.toggle()
        checkWinner()
    }
    
    func checkWinner() {
        for combination in winningCombination {
            let symbols = combination.map {board[$0] }
            if symbols.allSatisfy({ $0 == "X"}) {
                winner = "X"
                gameOver = true
                return
            } else if symbols.allSatisfy({ $0 == "O"}) {
                winner = "O"
                gameOver = true
                return
            }
        }
        if !board.contains("") {
            gameOver = true
        }
    }
    
    func resetGame() {
        board = Array(repeating: "", count: 9)
        isXTurn = true
        winner = nil
        gameOver = false
    }
    
}

#Preview {
    ContentView()
}
