//
//  ContentView.swift
//  GarielGlare
//
//  Created by PM Student F251-05 on 11/18/26.
//

import SwiftUI
import Foundation
import Combine
struct GameObject: Identifiable {
    let id = UUID()
    let fih: String
    var position: CGPoint
}


struct FihGame: View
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
    
    @State private var win: Bool = false
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    
    @State private var objects: [GameObject] = []
    @State private var target: GameObject?
    
    @State private var hasFinished: Bool = false
    private let objectCount = 30
    
    
    var body: some View
    {
        ZStack
        {
            //\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
            GeometryReader { geometry in
                ZStack {
                    Color.teal.opacity(0.25).ignoresSafeArea()
                    ForEach(objects) { object in
                        Image(object.fih)
                            .resizable()
                            .frame(width: 50, height: 50)
                            .position(object.position)
                            .onTapGesture {
                                handleTap(object)
                            }
                    }
                    VStack {
                        HStack {
                            if let target {
                                Text("Find:")
                                    .font(.largeTitle)
                                    .bold()
                                Image(target.fih)
                                    .resizable()
                                    .frame(width: 100, height: 100)
                            }
                            Spacer()
                            Button("Game") {
                                startGame(in: geometry.size)
                            }
                        }
                    }
                    Spacer()
                    if win {
                        Text("Found!")
                            .font(.largeTitle)
                            .bold()
                    }
                }
                .onAppear {
                    startGame(in: geometry.size)
                }
            }
            // \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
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
                    .padding(.bottom, 10)
                
                // PUT YOUR NAME HERE =========================
                Text("Made By: Evan")
                    .foregroundStyle(.indigo.opacity(0.3))
            }
        }
    }
    
    private func startGame(in size: CGSize) {
        win = false
        let possibleFihs = [
            "Fih-1.png", "Fih-3.png", "Fih-4.png", "Fih-5.png"
        ]
        var genObjects: [GameObject] = []
        var usedPositions: [CGPoint] = []
        let targetImage = possibleFihs.randomElement()!
        let targetPosition = genPosition(in: size, existingPositions: usedPositions, minimumDistance: 60)
        usedPositions.append(targetPosition)
        genObjects.append(GameObject(fih: targetImage, position: targetPosition))
        for _ in 1..<objectCount {
            let distractorImages = possibleFihs.filter {
                $0 != targetImage
            }
            let randomFih = distractorImages.randomElement()!
            let position = genPosition(in: size, existingPositions: usedPositions, minimumDistance: 60)
            usedPositions.append(position)
            genObjects.append(GameObject(fih: randomFih, position: position))
        }
        objects = genObjects
        target = genObjects.first(where: { $0.fih == targetImage })
    }
    private func handleTap(_ object: GameObject) {
        guard let target else { return }
        if object.id == target.id {
            win = true
        }
    }
    private func genPosition(in size: CGSize, existingPositions: [CGPoint], minimumDistance: CGFloat = 80) -> CGPoint {
        var attempts = 0
        while attempts < 100 {
            let point = CGPoint(
                x: CGFloat.random(in: 50...(size.width - 50)),
                y: CGFloat.random(in: 120...(size.height - 80))
            )
            let tooClose = existingPositions.contains {
                existing in
                let dx = existing.x - point.x
                let dy = existing.y - point.y
                return sqrt(dx * dx + dy * dy) < minimumDistance
            }
            if !tooClose {
                return point
            }
            attempts += 1
        }
        return CGPoint(
            x: CGFloat.random(in: 50...(size.width - 50)),
            y: CGFloat.random(in: 120...(size.height - 80))
        )
    }
    
}

#Preview {
    ContentView()
}

//win = false
//    let possibleFihs = [
//        "Fih-1.png", "Fih-3.png", "Fih-4.png", "Fih-5.png"
//    ]
//    let targetImage = possibleFihs.randomElement()!
//    var genObjects: [GameObject] = []
//    for _ in 0..<objectCount {
//        let fih = possibleFihs.randomElement()!
//        let x = CGFloat.random(in: 50..<(size.width - 50))
//        let y = CGFloat.random(in: 50..<(size.height - 50))
//        genObjects.append(GameObject(fih: targetImage, position: CGPoint(x: x, y: y)))
//        objects = genObjects
//        target = objects.randomElement()
//    }
//}
//private func handleTap(_ object: GameObject) {
//    guard let target else { return }
//    if object.id == target.id {
//        win = true
//    }
//}
//private func genPosition(in size: CGSize, existingPositions: [CGPoint], minimumDistance: CGFloat = 80) -> CGPoint {
//    var attempts = 0
//    while attempts < 100 {
//        let point = CGPoint(
//            x: CGFloat.random(in: 50...(size.width - 50)),
//            y: CGFloat.random(in: 120...(size.height - 80))
//        )
//        let tooClose = existingPositions.contains {
//            existing in
//            let dx = existing.x - point.x
//            let dy = existing.y - point.y
//            return sqrt(dx * dx + dy * dy) < minimumDistance
//        }
//        if !tooClose {
//            return point
//        }
//        attempts += 1
//    }
//    return CGPoint(
//        x: CGFloat.random(in: 50...(size.width - 50)),
//        y: CGFloat.random(in: 120...(size.height - 80))
//    )
//}
