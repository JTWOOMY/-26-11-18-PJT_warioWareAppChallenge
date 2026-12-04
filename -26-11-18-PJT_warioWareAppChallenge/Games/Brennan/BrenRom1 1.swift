//
//  BrenRom1.swift
//  WarioWare
//
//  Created by PM Student F251-13 on 11/20/26.
//


import SwiftUI
import Foundation
import Combine

struct BrenRom1: View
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
    
    @State private var currentFrame: Int = 0
    @State var win = false
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    @State private var hasFinished: Bool = false
    
    var body: some View
    {
        ZStack
        {
            // PUT YOUR CODE IN THIS AREA, DO NOT INTERFERE WITH THE TIMER
            VStack {
                
                Image("CharacterRomance\(currentFrame)")
                    .position(x: 200, y: 280)
                
                if currentFrame == 0 {
                    
                    
                    // Option 2
                    Button("Your eyes are as beutifull as a rock") {
                        currentFrame = 2
                    }
                    .bold()
                    .padding()
                    .frame(maxWidth: 380)
                    .background(Color.pink)
                    .foregroundColor(Color.black)
                    .opacity(0.8)
                    .cornerRadius(12.0)
                    .position(x: 200, y: 280)
                    
                    // Option 5
                    Button("I hope you don't have a heart of gold") {
                        currentFrame = 2
                    }
                    .bold()
                    .padding()
                    .frame(maxWidth: 380)
                    .background(Color.pink)
                    .foregroundColor(Color.black)
                    .opacity(0.8)
                    .cornerRadius(12.0)
                    .position(x: 200, y: 330)
                    
                    // Option 4
                    Button("You look like a middle scooler drew you") {
                        currentFrame = 2
                    }
                    .bold()
                    .padding()
                    .frame(maxWidth: 380)
                    .background(Color.pink)
                    .foregroundColor(Color.black)
                    .opacity(0.8)
                    .cornerRadius(12.0)
                    .position(x: 200, y: 80)
                    
                    // Option 1
                    Button("You're smile lights up the cold winter.") {
                        currentFrame = 1
                        win = true
                    }
                    .bold()
                    .padding()
                    .frame(maxWidth: 380)
                    .background(Color.pink)
                    .foregroundColor(Color.black)
                    .opacity(0.8)
                    .cornerRadius(12.0)
                    .position(x: 200, y: 10)
                    
                    // Option 3
                    Button("You are as tolerable to look at as my cat") {
                        currentFrame = 2
                    }
                    .bold()
                    .padding()
                    .frame(maxWidth: 380)
                    .background(Color.pink)
                    .foregroundColor(Color.black)
                    .opacity(0.8)
                    .cornerRadius(12.0)
                    .position(x: 200, y: 0)
                  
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
                                    if !hasFinished
                                    {
                                        hasFinished = true
                                        
                                        if win == true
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
                // ADJUST DISTANCE BETWEEN THE TIMER AND NAME ----------
                    .padding(.bottom, 20)
                
                // PUT YOUR NAME HERE =========================
                Text("Made By: Brennan")
            }
        }
    }
}

#Preview {
    ContentView()
}
