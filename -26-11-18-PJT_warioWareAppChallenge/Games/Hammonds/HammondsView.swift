//
//  ContentView.swift
//  AppChallenge6
//
//  Created by PM Student F251-19 on 11/20/26.
//

import SwiftUI
import Foundation
import Combine
enum TargetType {
    case duck
    case target
    case outlaw

    var imageName: String {
        switch self {
        case .duck:
            return "duck"
        case .target:
            return "target"
        case .outlaw:
            return "outlaw"
        }
    }

    var points: Int {
        switch self {
        case .target:
            return 10
        case .duck:
            return 15
        case .outlaw:
            return 25
        }
    }
}

struct TargetObject: Identifiable {
    let id = UUID()
    let type: TargetType
    var x: CGFloat
    var y: CGFloat
}
struct HammondsView: View
{
    @State private var score = 0
    @State private var targets: [TargetObject] = []
    
    // CHANGE THIS VALUE TO CHANGE THE COUNTDOWN TIMER
    @State private var viewRemaining = 3.0
    
    // CHANGE THIS VALUE TO CHANGE THE PRE-COUNTDOWN TIMER
    @State private var secondsRemaining = 30.0
    
    @Environment(\.dismiss) private var dismiss
    @Binding var gameChangeState: Int
    @State private var isRunning = false
    @State private var timerText = ""
    
    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let timer2 = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    let timer3 = Timer.publish(every: 0.75, on: .main, in: .common ).autoconnect()
    
    @Binding var imageState: String
    @State private var hasFinished: Bool = false
    @State var win: Bool = false
    
    var body: some View
    {
        ZStack
        {
            
            
            
            GeometryReader { geo in
                
                ZStack {
                    
                    // Background
                    Image("background")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                    // Score
                    VStack {
                        HStack {
                            
                            Text("Score: \(score)")
                                .font(.title)
                                .bold()
                                .foregroundColor(.white)
                                .padding()
                                .background(.black.opacity(0.7))
                                .cornerRadius(10)
                            
                            Spacer()
                        }
                        
                        Spacer()
                    }
                    .padding()
                    
                    // Targets
                    ForEach(targets) { target in
                        
                        Image(target.type.imageName)
                            .resizable()
                            .interpolation(.none)
                            .scaledToFit()
                            .frame(width: 90, height: 90)
                            .position(
                                x: target.x,
                                y: target.y
                            )
                            .onTapGesture {
                                
                                score += target.type.points
                                
                                targets.removeAll {
                                    $0.id == target.id
                                }
                            }
                        
                    }
                }
                .onAppear {
                    
                    for _ in 0..<5 {
                        spawnTarget(
                            width: geo.size.width,
                            height: geo.size.height
                        )
                    }
                }
                .onReceive(timer3) { _ in
                    
                    spawnTarget(
                        width: geo.size.width,
                        height: geo.size.height
                    )
                }
            }
            
            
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
                                        
                                        if score >= 300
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
                Text("Made By: hammonds")
                    .foregroundStyle(Color.white)
            }
        }
    }
    
    func spawnTarget(
        width: CGFloat,
        height: CGFloat
    ) {
        
        let type = [
            TargetType.duck,
            TargetType.target,
            TargetType.outlaw
        ].randomElement()!
        
        let shelfPositions: [CGFloat] = [
            height * 0.32,
            height * 0.53,
            height * 0.74
        ]
        
        let targetObject = TargetObject(
            type: type,
            x: CGFloat.random(in: 100...(width - 100)),
            y: shelfPositions.randomElement()!
        )
        
        targets.append(targetObject)
    }
}

#Preview {
    ContentView()
}
