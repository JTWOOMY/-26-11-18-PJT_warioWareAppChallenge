//
//  warioWareTemplate.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct SouthView: View
{
    // CHANGE THIS VALUE TO CHANGE THE COUNTDOWN TIMER
    @State private var viewRemaining = 3.0
    
    // CHANGE THIS VALUE TO CHANGE THE PRE-COUNTDOWN TIMER
    @State private var secondsRemaining = 30.0
    
    @Environment(\.dismiss) private var dismiss
    @State private var isRunning = false
    @State private var timerText = ""

    @State private var pressCount = 0

    let images = ["MewingGamePhase0", "MewingGamePhase1", "MewingGamePhase2", "MewingGamePhase3", "MewingGamePhase4"]
    
    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    @State private var hasFinished: Bool = false
    @State var win: Bool = false
    
    var body: some View
    {
        ZStack
        {
            // PUT YOUR CODE IN THIS AREA, DO NOT INTERFERE WITH THE TIMER

                    VStack {
                        Image(images[min(pressCount / 20, images.count - 1)])
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)


                        Button("START MEWING!!!") {
                            pressCount += 1
                            print(pressCount)
                        }
                        .padding()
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
                                        
                                        if pressCount >= 80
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
                Text("Made By: Southerland")
            }
        }
    }

#Preview {
    ContentView()
}
