//
//  warioWareTemplate.swift
//  App Challange
//
//  Created by PM Student F251-20 on 12/2/26.
//



import SwiftUI
import Foundation
import Combine

struct tes: View {

    @State private var viewRemaining = 3.0
    @State private var secondsRemaining = 30.0
    @Environment(\.dismiss) private var dismiss
    @State private var isRunning = false
    @State private var timerText = ""

    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    @State private var foods = [
        "🍕", "🍔", "🍟", "🌮",
        "🍕", "🍔", "🍟", "🌮"
    ]

    @State private var flippedCards: [Int] = []
    @State private var matchedCards: [Int] = []
    @State private var score = 0
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    @State private var hasFinished: Bool = false
    @State var win: Bool = false

    var body: some View {

        ZStack {

            VStack {

                Text("Food Match")
                    .font(.largeTitle)
                    .bold()

                Text("Match the foods!")
                    .padding(.bottom)

                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ]) {

                    ForEach(foods.indices, id: \.self) { index in

                        Button {
                            flipCard(index)
                        } label: {

                            Text(
                                flippedCards.contains(index) ||
                                matchedCards.contains(index)
                                ? foods[index] : "❓"
                            )
                            .font(.largeTitle)
                            .frame(maxWidth: .infinity)
                            .frame(height: 100)
                            .background(Color.orange.opacity(0.3))
                            .cornerRadius(8)
                        }
                        .buttonStyle(.plain)
                        .disabled(
                            matchedCards.contains(index) ||
                            flippedCards.contains(index) ||
                            flippedCards.count == 2
                        )
                    }
                }

                Text("Score: \(score)")
                    .font(.title2)
                    .padding()
                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding()

            // DO NOT INTERFERE WITH THE TIMER

            VStack {

                Spacer()

                HStack {

                    ZStack {

                        Rectangle()
                            .frame(width: 310, height: 25)
                            .foregroundColor(Color.black)

                        Rectangle()
                            .frame(width: CGFloat(viewRemaining * 100), height: 15)
                            .foregroundColor(Color.red)
                    }

                    Text("\(Int(viewRemaining))")
                        .font(.largeTitle)
                        .onReceive(timer) { _ in

                            if secondsRemaining > 0 {
                                secondsRemaining -= 0.1
                            }

                            if secondsRemaining <= 0 {

                                if viewRemaining > 0 {
                                    viewRemaining -= 0.1
                                } else
                                {
                                    if !hasFinished
                                    {
                                        hasFinished = true
                                        
                                        if score >= 4
                                        {
                                            imageState = "warioWin"
                                        }
                                        else
                                        {
                                            imageState = "warioLoss"
                                        }
                                    }
                                    gameChangeState = 0
                                    dismiss()
                                }
                            }
                        }
                }

                .padding(.bottom, 20)

                Text("Made By: Snow")
            }
        }
    }

    // FLIP CARD

    func flipCard(_ index: Int) {

        if flippedCards.count == 2 {
            return
        }

        flippedCards.append(index)

        if flippedCards.count == 2 {

            let first = flippedCards[0]
            let second = flippedCards[1]

            if foods[first] == foods[second] {

                matchedCards.append(first)
                matchedCards.append(second)

                score += 1
                flippedCards = []

            } else {

                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    flippedCards = []
                }
            }
        }
    }

    // NEW GAME

    func newGame() {

        foods.shuffle()
        flippedCards = []
        matchedCards = []
        score = 0
    }
}

#Preview {
    ContentView()
}


