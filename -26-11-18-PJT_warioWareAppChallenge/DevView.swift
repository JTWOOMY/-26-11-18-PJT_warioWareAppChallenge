//
//  ContentView.swift
//  -26-11-18-PJT_warioWareAppChallenge
//
//  Created by PM Student F251-14 on 11/18/26.
//

import SwiftUI

struct ContentView: View
{
    @State private var timerText = 3
    
    @State var imageState = ""
    @State var gameChangeState = 0
    
    var body: some View
    {
        VStack
        {
//            Text("DEV SCREEN")
//                .font(.largeTitle)
//            NavigationStack
//            {
//                NavigationLink(destination: rpsTemplate(imageState: $imageState))
//                {
//                    Text("RPS")
//                }
//                
//                NavigationLink(destination: CarrView(imageState: $imageState))
//                {
//                    Text("Bullseye")
//                }
//                
//                NavigationLink(destination: QuickShotView(imageState: $imageState))
//                {
//                    Text("Quickshot")
//                }
//                NavigationLink(destination: FarrisView(imageState: $imageState))
//                {
//                    Text("Tik Tak Go")
//                }
//                NavigationLink(destination: BrenBurn(imageState: $imageState, gameChangeState: $gameChangeState))
//                {
//                    Text("Burn")
//                }
//                NavigationLink(destination: BrenRom1(imageState: $imageState))
//                {
//                    Text("Romance")
//                }
//                NavigationLink(destination: SouthView(imageState: $imageState))
//                {
//                    Text("Mew")
//                }
//                NavigationLink(destination: FihGame(imageState: $imageState))
//                {
//                    Text("Fih")
//                }
//                NavigationLink(destination: tes(imageState: $imageState))
//                {
//                    Text("Match")
//                }
//                NavigationLink(destination: HammondsView(imageState: $imageState))
//                {
//                    Text("Gallery")
//                }
//            }
            
            
            Button(action:
                    {
                print(imageState)
            })
            {
                Text("Print")
            }
        }
    }
}

#Preview {
    ContentView()
}
