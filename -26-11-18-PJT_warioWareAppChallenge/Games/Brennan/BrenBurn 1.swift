//
//  BrenBurn.swift
//  WarioWare
//
//  Created by PM Student F251-13 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct BrenBurn: View {
        // CHANGE THIS VALUE TO CHANGE THE COUNTDOWN TIMER
        @State private var viewRemaining = 3.0
        
        // CHANGE THIS VALUE TO CHANGE THE PRE-COUNTDOWN TIMER
        @State private var secondsRemaining = 3.0
        
        @Environment(\.dismiss) private var dismiss
        @State private var isRunning = false
        @State private var timerText = ""
    
    @State private var currentFrame: Int = 0
        
        let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
        let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    
    
   @State var win = false
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    
    @State private var hasFinished: Bool = false
    
        var body: some View {
            ZStack {
                    
                (Color("BurnColor"))
                    .ignoresSafeArea(edges: .all)
                VStack(spacing: 30) {
                        
                    Image("plent\(currentFrame)")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 400, height: 400)
                        .position(x: 200, y: 380)
                        
                    if currentFrame == 0 {
                            
                        Button("BURN") {
                            currentFrame = 1
                            win = true
                            
                        }
                        .font(.title2)
                        .foregroundColor(.black)
                        .bold()
                        .padding(25)
                        .frame(maxWidth: 120)
                        .foregroundColor(Color.black)
                        .cornerRadius(300)
                        .position(x: 200, y: 200)
                            
                    }
                }

                
                
// -----------------------------------------------------------
                VStack{
                    Spacer()
                HStack{
                    ZStack{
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
