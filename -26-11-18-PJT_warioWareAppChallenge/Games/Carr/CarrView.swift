//
//  ContentView.swift
//  MiniGames
//

import SwiftUI
import Combine

struct CarrView: View {

    // MARK: - Game phases
    enum Phase {
        case countdown   // 3-second "get ready" countdown
        case playing     // X is sweeping, 5.00 timer running
        case won         // hit the center
        case missed      // missed, or time ran out
    }

    // MARK: - Settings you can tweak
    private let roundTime = 5.0             // seconds to take your shot
    private let cooldownTime = 5.0          // seconds shown after a win/miss
    private let countdownTime = 3.0         // seconds before a new round starts
    private let sweepWidth: CGFloat = 140   // how far the X travels left/right
    private let sweepSpeed = 3.0            // higher = faster X
    private let hitTolerance: CGFloat = 25  // how close to center counts as a hit

    // MARK: - State
    @State private var phase: Phase = .countdown
    @State private var phaseStart = Date()
    @State private var now = Date()
    @State private var xOffset: CGFloat = 0
    @State private var timeLeft = 5.0
    
    @Binding var imageState: String
    @Binding var gameChangeState: Int
    @Environment(\.dismiss) private var dismiss

    // Ticks every 0.01 seconds so the timer shows hundredths (5.00, 4.99, ...)
    private let timer = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()

    private var elapsed: Double { now.timeIntervalSince(phaseStart) * 1.5}

    // MARK: - View
    var body: some View {
        ZStack {
            Image("bullseye")
                .imageScale(.large)

            // The moving X
            Text("X")
                .font(.system(size: 35))
                .offset(x: xOffset)
                .opacity(phase == .countdown ? 0 : 1)

            // Timer at the top, messages at the bottom
            VStack {
                Text(String(format: "%.2f", timeLeft))
                    .font(.system(size: 40, weight: .bold, design: .monospaced))
                Spacer()
                messageView
                Text("Made By: Carr")
            }
            .padding(.vertical, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())          // makes the whole screen tappable
        .onTapGesture { shoot()
            
            
        }
        .onReceive(timer) { _ in tick() }
    }

    // Text shown under the target for each phase
    @ViewBuilder
    private var messageView: some View {
        switch phase {
        case .countdown:
            Text("Get ready: \(Int(ceil(countdownTime - elapsed)))")
                .font(.title)
        case .playing:
            Text("Tap to shoot!")
                .font(.title2)
        case .won:
            VStack {
                Text("YOU WIN!").font(.system(size: 44, weight: .heavy))
                Text("Next game in \(Int(ceil(cooldownTime - (elapsed))))")
            }
        case .missed:
            VStack {
                Text(timeLeft <= 0 ? "Time's up!" : "Missed!")
                    .font(.system(size: 44, weight: .heavy))
                Text("Next game in \(Int(ceil(cooldownTime - (elapsed))))")
            }
        }
    }

    // MARK: - Game logic

    // Runs every 0.01 seconds
    private func tick() {
        now = Date()

        switch phase {
        case .countdown:
            if elapsed >= countdownTime { startPlaying() }

        case .playing:
            timeLeft = max(0, roundTime - elapsed)
            xOffset = CGFloat(sin(elapsed * sweepSpeed)) * sweepWidth
            if timeLeft <= 0 { setPhase(.missed) }

        case .won, .missed:
            if elapsed >= cooldownTime {
                
                gameChangeState = 0
                dismiss()

            }
        }
    }

    // Player taps the screen
    private func shoot() {
        guard phase == .playing else { return }

        if abs(xOffset) <= hitTolerance {
            setPhase(.won)
            imageState = "warioWin"
        } else {
            setPhase(.missed)
            imageState = "warioLoss"
        }
    }

    private func startCountdown() {
        xOffset = 0
        timeLeft = roundTime
        setPhase(.countdown)
    }

    private func startPlaying() {
        timeLeft = roundTime
        setPhase(.playing)
    }

    private func setPhase(_ newPhase: Phase) {
        phase = newPhase
        phaseStart = Date()
        now = phaseStart
    }
}

#Preview {
    ContentView()
}
