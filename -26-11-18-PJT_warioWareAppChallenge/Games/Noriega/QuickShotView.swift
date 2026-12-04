//
//  warioWareTemplate.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine

struct QuickShotView: View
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
    
    //--------
    @State private var a: Double = 0
    @State private var b: Double = 0
    @State private var c: Double = 0
    @State private var selection: Int = 1
    
    @State var win: Bool = false
    
    let timerA = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()
    let timerB = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()
    let timerC = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()
    //--------
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    
    var body: some View
    {
        ZStack
        {
            
            // --------------
            ZStack {
                if win == false
                {
                    
                    Color.black.edgesIgnoringSafeArea(.all)
                    
                    VStack {
                    Spacer()
                    HStack(spacing: 30) {
                        Image("2")
                            .resizable()
                            .frame(width: 90, height: 90)
                            .rotationEffect(Angle(degrees: a))
                            .onReceive(timerA) { _ in
                                a += 1
                                if a >= 360 {
                                    a = 0
                                }
                            }
                        
                        Image("4")
                            .resizable()
                            .frame(width: 90, height: 90)
                            .rotationEffect(Angle(degrees: b))
                            .onReceive(timerB) { _ in
                                b += 2.5
                                if b >= 360 {
                                    b = 0
                                }
                            }
                        
                        Image("8")
                            .resizable()
                            .frame(width: 90, height: 90)
                            .rotationEffect(Angle(degrees: c))
                            .onReceive(timerC) { _ in
                                c += 4
                                if c >= 360 {
                                    c = 0
                                }
                            }
                        
                    }
                    Spacer()
                }
                
                VStack {
                    HStack {
                        Spacer()
                        Text("Quick")
                            .padding(.trailing, 0)
                            .font(Font.system(.title3, design: .rounded, weight: .bold))
                            .foregroundStyle(Color.green.opacity(0.8))
                        Text("shot")
                            .padding(.leading, -8)
                            .padding(.trailing, 10)
                            .font(Font.system(.title3, design: .rounded, weight: .bold))
                            .foregroundStyle(Color.red.opacity(0.7))
                        Spacer()
                    }
                    Text("Tap to hit!!!")
                        .font(Font.system(.title2, design: .rounded, weight: .bold))
                        .foregroundStyle(Color.white.opacity(0.7))
                        .padding(10)
                    Spacer()
                }
                
                VStack {
                    Spacer()
                    Spacer()
                    Spacer()
                    HStack {
                        Spacer()
                        Text("^")
                            .font(Font.system(.title, design: .rounded, weight: .bold))
                            .foregroundStyle(Color.white.opacity(0.7))
                            .padding(.trailing, selection == 1 ? 240 : 0)
                            .padding(.leading, selection == 3 ? 240 : 0)
                        Spacer()
                    }
                    Spacer()
                    Spacer()
                }
                
                Rectangle()
                    .foregroundStyle(Color.clear)
                    .ignoresSafeArea()
                    .contentShape(Rectangle())
                    .onTapGesture {
                        if selection == 1 {
                            imageState = "warioLoss"
                            if (90...270).contains(a) {
                                selection = 2
                                imageState = "warioLoss"
                            }
                        } else if selection == 2 {
                            if (90...180).contains(b) {
                                selection = 3
                                imageState = "warioLoss"
                            } else {
                                selection = 1
                                imageState = "warioLoss"
                            }
                        } else if selection == 3 {
                            if (135...180).contains(c) {
                                win = true
                                imageState = "warioWin"
                            } else {
                                selection = 1
                                imageState = "warioLoss"
                            }
                        }
                    }
            }
                else
                {
                    Color.black.edgesIgnoringSafeArea(.all)
                    HStack
                    {
                        Text("You ")
                            .padding(.trailing, 0)
                            .font(Font.system(.title3, design: .rounded, weight: .bold))
                            .foregroundStyle(Color.green.opacity(0.8))
                        Text("won!!")
                            .padding(.leading, -8)
                            .padding(.trailing, 10)
                            .font(Font.system(.title3, design: .rounded, weight: .bold))
                            .foregroundStyle(Color.red.opacity(0.7))
                    }
                }
            }
            // --------------
            
            VStack
            {
                Spacer()
                HStack
                {
                    Spacer()
                    ZStack
                    {
                        Rectangle()
                            .frame(width: CGFloat(310), height: 25)
                            .foregroundColor(Color.white)
                        Rectangle()
                            .frame(width: CGFloat((viewRemaining * 100)), height: 15)
                            .foregroundColor(Color.red)
                    }
                    Spacer()
                    Text("\(Int(viewRemaining))")
                        .font(.largeTitle)
                        .foregroundColor(Color.red)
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
                                    gameChangeState = 0
                                    dismiss()
                                }
                            }
                        }
                    Spacer()
                }
                // ADJUST DISTANCE BETWEEN THE TIMER AND NAME ----------
                    .padding(.bottom, 20)
                
                // PUT YOUR NAME HERE =========================
                Text("Made By: M. Noriega")
                    .padding(10)
                    .font(Font.system(.title3, design: .rounded, weight: .bold))
                    .foregroundStyle(Color.gray.opacity(0.5))
            }
        }
    }
}

#Preview {
    ContentView()
}
