//
//  warioWareTemplate.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct rpsTemplate: View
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
    
    @State private var enemyChoice = Int.random(in: 1...5)
    @State private var currentChoice = 0
    
    @State var winRPS = 2
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    
    var body: some View
    {
            ZStack
            {
                // PUT YOUR CODE IN THIS AREA, DO NOT INTERFERE WITH THE TIMER
                if winRPS == 2
                {
                    
                    ZStack
                    {
                        LinearGradient(
                            colors: [Color("rockRed"), Color("rockRed"), Color("paperYellow"), Color("paperYellow"), Color("scissorPurple"), Color("scissorPurple"), Color("lizardGreen"), Color("lizardGreen"), Color("spockBlue"), Color("spockBlue")],
                            startPoint: .top,
                            endPoint: .bottom)
                        .ignoresSafeArea()
                        
                        VStack
                        {
                            Text("BEAT YOUR OPPONENT!!")
                                .font(.title.bold())
                                .padding(.top, 25)
                                .padding(.bottom, 50)
                            
                            Text("ENEMY CHOICE:")
                                .font(.callout.bold())
                                .padding(.bottom, 5)
                            
                            switch enemyChoice
                            {
                            case 1:
                                ZStack
                                {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 100))
                                        .foregroundStyle(Color("rockRed"))
                                    Image("rock")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width : 95, height : 95)
                                }
                                .padding(.bottom, 30)
                            case 2:
                                ZStack
                                {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 100))
                                        .foregroundStyle(Color("paperYellow"))
                                    Image("paper")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width : 95, height : 95)
                                }
                                .padding(.bottom, 30)
                            case 3:
                                ZStack
                                {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 100))
                                        .foregroundStyle(Color("scissorPurple"))
                                    Image("scissors")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width : 95, height : 95)
                                }
                                .padding(.bottom, 30)
                            case 4:
                                ZStack
                                {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 100))
                                        .foregroundStyle(Color("lizardGreen"))
                                    Image("lizard")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width : 95, height : 95)
                                }
                                .padding(.bottom, 30)
                            case 5:
                                ZStack
                                {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 100))
                                        .foregroundStyle(Color("spockBlue"))
                                    Image("spock")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width : 95, height : 95)
                                }
                                .padding(.bottom, 30)
                            default:
                                EmptyView()
                            }
                            
                            Image("rpslsGraphiceres")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 150, height: 150)
                            
                            
                            Text("YOUR CHOICE:")
                                .font(.callout.bold())
                                .padding(.bottom, 10)
                            
                            HStack
                            {
                                
                                VStack
                                {
                                    Button(action: {
                                        currentChoice = 1
                                        
                                        if enemyChoice == 3 || enemyChoice == 4
                                        {
                                            winRPS = 1
                                            
                                        }
                                        else if enemyChoice == 2 || enemyChoice == 5
                                        {
                                            winRPS = 0
                                        }
                                    })
                                    {
                                        VStack
                                        {
                                            ZStack
                                            {
                                                Image(systemName: "circle.fill")
                                                    .font(.system(size: 75))
                                                    .foregroundStyle(Color("rockRed"))
                                                Image("rock")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width : 70, height : 70)
                                            }
                                        }
                                    }
                                }
                                VStack
                                {
                                    Button(action: {
                                        currentChoice = 2
                                        
                                        if enemyChoice == 1 || enemyChoice == 5
                                        {
                                            winRPS = 1
                                        }
                                        else if enemyChoice == 3 || enemyChoice == 4
                                        {
                                            winRPS = 0
                                        }
                                    })
                                    {
                                        VStack
                                        {
                                            ZStack
                                            {
                                                Image(systemName: "circle.fill")
                                                    .font(.system(size: 75))
                                                    .foregroundStyle(Color("paperYellow"))
                                                Image("paper")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width : 70, height : 70)
                                            }
                                        }
                                    }
                                }
                                VStack
                                {
                                    Button(action: {
                                        currentChoice = 3
                                        
                                        if enemyChoice == 2 || enemyChoice == 4
                                        {
                                            winRPS = 1
                                        }
                                        else if enemyChoice == 1 || enemyChoice == 5
                                        {
                                            winRPS = 0
                                        }
                                    })
                                    {
                                        VStack
                                        {
                                            ZStack
                                            {
                                                Image(systemName: "circle.fill")
                                                    .font(.system(size: 75))
                                                    .foregroundStyle(Color("scissorPurple"))
                                                Image("scissors")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width : 70, height : 70)
                                            }
                                        }
                                    }
                                }
                            }
                            
                            HStack
                            {
                                VStack
                                {
                                    Button(action: {
                                        currentChoice = 4
                                        
                                        if enemyChoice == 2 || enemyChoice == 5
                                        {
                                            winRPS = 1
                                        }
                                        else if enemyChoice == 3 || enemyChoice == 1
                                        {
                                            winRPS = 0
                                        }
                                    })
                                    {
                                        VStack
                                        {
                                            ZStack
                                            {
                                                Image(systemName: "circle.fill")
                                                    .font(.system(size: 75))
                                                    .foregroundStyle(Color("lizardGreen"))
                                                Image("lizard")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width : 70, height : 70)
                                            }
                                        }
                                    }
                                }
                                VStack
                                {
                                    Button(action: {
                                        currentChoice = 5
                                        
                                        if enemyChoice == 1 || enemyChoice == 3
                                        {
                                            winRPS = 1
                                        }
                                        else if enemyChoice == 2 || enemyChoice == 4
                                        {
                                            winRPS = 0
                                        }
                                    })
                                    {
                                        VStack
                                        {
                                            ZStack
                                            {
                                                Image(systemName: "circle.fill")
                                                    .font(.system(size: 75))
                                                    .foregroundStyle(Color("spockBlue"))
                                                Image("spock")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width : 70, height : 70)
                                            }
                                        }
                                    }
                                }
                            }
                            
                            
                            Spacer()
                        }
                    }
                    
                    .onAppear
                    {
                        enemyChoice = Int.random(in: 1...5)
                    }
                }
                
                else if winRPS == 1
                {
                    ZStack
                    {
                        LinearGradient(
                            colors: [Color("rockRed"), Color("rockRed"), Color("paperYellow"), Color("paperYellow"), Color("scissorPurple"), Color("scissorPurple"), Color("lizardGreen"), Color("lizardGreen"), Color("spockBlue"), Color("spockBlue")],
                            startPoint: .top,
                            endPoint: .bottom)
                        .ignoresSafeArea()
                        
                        Text("YOU WON!!!!")
                            .bold()
                            .font(.title)
                            .foregroundStyle(Color("lizardGreen"))
                            .background(Color.black)
                    }
                }
                else if winRPS == 0
                {
                    ZStack
                    {
                        LinearGradient(
                            colors: [Color("rockRed"), Color("rockRed"), Color("paperYellow"), Color("paperYellow"), Color("scissorPurple"), Color("scissorPurple"), Color("lizardGreen"), Color("lizardGreen"), Color("spockBlue"), Color("spockBlue")],
                            startPoint: .top,
                            endPoint: .bottom)
                        .ignoresSafeArea()
                        
                        Text("YOU LOST")
                            .bold()
                            .font(.title)
                            .foregroundStyle(Color("rockRed"))
                            .background(Color.black)
                            
                    }
                    
                    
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
                                        if winRPS == 1
                                        {
                                            imageState = "warioWin"
                                        }
                                        else if winRPS == 0
                                        {
                                            imageState = "warioLoss"
                                        }
                                        
                                        winRPS = 2
                                        enemyChoice = Int.random(in: 1...5)
                                        gameChangeState = 0
                                        dismiss()
                                        
                                        print(imageState)
                                    }
                                }
                            }
                    }
                    // ADJUST DISTANCE BETWEEN THE TIMER AND NAME ----------
                    .padding(.bottom, 10)
                    
                    // PUT YOUR NAME HERE =========================
                    Text("Made By: Tovar")
                }
            }
        }
}

#Preview {
    ContentView()
}
