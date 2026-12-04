//
//  warioWareTemplate.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct gameChanger: View
{
    // CHANGE THIS VALUE TO CHANGE THE COUNTDOWN TIMER
    @State private var viewRemaining = 3.0
    
    // CHANGE THIS VALUE TO CHANGE THE PRE-COUNTDOWN TIMER
    @State private var secondsRemaining = 5.0
    
    @State private var isRunning = false
    @State private var timerText = ""
    
    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    
    @State var randomGameChange: Int = Int.random(in: 1...10)
    
    @State var imageState = ""
    @State var gameChangeState = 0
    @State var gameChangeScore = 0
    @State var gameChangeLife = 4
    
    var body: some View
    {
        ZStack
        {
            // PUT YOUR CODE IN THIS AREA, DO NOT INTERFERE WITH THE TIMER
            
            
            
            // -----------------------------------------------------------
            if gameChangeLife > 0
            {
                if gameChangeState == 0
            {
                
                VStack
                {
                    if imageState == ""
                    {
                        Text("BEGIN THE GAMES!!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                            .onReceive(timer) { _ in
                                if secondsRemaining > 0
                                {
                                    secondsRemaining -= 0.1
                                }
                                else if secondsRemaining <= 0
                                {
                                    if viewRemaining > 0
                                    {
                                        viewRemaining -= 0.1
                                    }
                                    else
                                    {
                                        gameChangeState = 1
                                        
                                        viewRemaining = 5.0
                                        secondsRemaining = 1.0
                                    }
                                }
                            }
                    }
                    else if imageState != ""
                    {
                        Text("\(gameChangeScore)")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                        HStack
                        {
                            ForEach (0..<Int(gameChangeLife))
                            {
                                index in
                                
                                Circle()
                                    .frame(width: 20, height: 20)
                                    .foregroundColor(.red)
                            }
                        }
                        
                        Image("\(imageState)")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 450, height: 450)
                            .onReceive(timer) { _ in
                                if secondsRemaining > 0
                                {
                                    secondsRemaining -= 0.1
                                }
                                else if secondsRemaining <= 0
                                {
                                    if viewRemaining > 0
                                    {
                                        viewRemaining -= 0.1
                                    }
                                    else
                                    {
                                        gameChangeState = 1
                                        
                                        viewRemaining = 5.0
                                        secondsRemaining = 1.0
                                        randomGameChange = Int.random(in: 1...10)
                                    }
                                }
                            }
                    }
                }
            }
            else if gameChangeState == 1
            {
                ZStack
                {
                    
                    
                    VStack
                    {
                        Text("\(gameChangeScore)")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                        HStack
                        {
                            ForEach (0..<Int(gameChangeLife))
                            {
                                index in
                                
                                Circle()
                                    .frame(width: 20, height: 20)
                                    .foregroundColor(.red)
                            }
                        }
                        
                        Image("\(imageState)")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 450, height: 450)
                            .onReceive(timer)
                        {
                            _ in
                            if secondsRemaining > 0
                            {
                                secondsRemaining -= 0.2
                            }
                            else if secondsRemaining <= 0
                            {
                                if imageState == "warioWin" || imageState == "warioLoss" || imageState == ""
                                {
                                    if imageState == "warioWin"
                                    {
                                        gameChangeScore += 1
                                    }
                                    else if imageState == "warioLoss"
                                    {
                                        gameChangeLife -= 1
                                    }
                                    
                                    imageState = "warioBefore1"
                                }
                                
                                if imageState == "warioBefore1"
                                {
                                    imageState = "warioBefore2"
                                }
                                else if imageState == "warioBefore2"
                                {
                                    imageState = "warioBefore1"
                                }
                                
                                secondsRemaining = 1.0
                            }
                            
                            if viewRemaining > 0
                            {
                                viewRemaining -= 0.1
                            }
                            else
                            {
                                gameChangeState = 2
                                viewRemaining = 5.0
                            }
                        }
                    }
                    
                    switch randomGameChange
                    {
                    case 1:
                        Text("KILL!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 2:
                        Text("FLIRT!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 3:
                        Text("TAKE AIM!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 4:
                        Text("GO!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 5:
                        Text("FIND!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 6:
                        Text("SHOOT!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 7:
                        Text("PIN!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 8:
                        Text("MATCH!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 9:
                        Text("MEW!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    case 10:
                        Text("RPSLS!")
                            .font(Font.system(size: 50, weight: .bold, design: .rounded))
                    default:
                        EmptyView()
                    }
                    
                }
            }
            else if gameChangeState == 2
            {
                switch randomGameChange
                {
                case 1:
                    BrenBurn(imageState: $imageState, gameChangeState: $gameChangeState)
                case 2:
                    BrenRom1(imageState: $imageState, gameChangeState: $gameChangeState)
                case 3:
                    CarrView(imageState: $imageState, gameChangeState: $gameChangeState)
                case 4:
                    FarrisView(imageState: $imageState, gameChangeState: $gameChangeState)
                case 5:
                    FihGame(imageState: $imageState, gameChangeState: $gameChangeState)
                case 6:
                    HammondsView(gameChangeState: $gameChangeState, imageState: $imageState)
                case 7:
                    QuickShotView(imageState: $imageState, gameChangeState: $gameChangeState)
                case 8:
                    tes(imageState: $imageState, gameChangeState: $gameChangeState)
                case 9:
                    SouthView(imageState: $imageState, gameChangeState: $gameChangeState)
                case 10:
                    rpsTemplate(imageState: $imageState, gameChangeState: $gameChangeState)
                default:
                    EmptyView()
                }
            }
        }
            else
            {
                VStack
                {
                    Text("YOU LOSE")
                        .font(Font.system(size: 50, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.red)
                    
                    Text("Your score: \(gameChangeScore)")
                        .font(Font.system(size: 25, weight: .bold, design: .rounded))
                        .padding(.bottom, 100)
                    
                    Button("Try again?")
                    {
                        gameChangeScore = 0
                        gameChangeLife = 4
                        imageState = ""
                    }
                }
            }
        }
    }
}

#Preview {
    gameChanger()
}
