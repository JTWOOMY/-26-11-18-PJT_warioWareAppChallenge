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
    @State var winRPS = 2
    
    var body: some View
    {
        NavigationStack
        {
            Button(action:
                    
                    winRPS = 2,
                    warioWareTemplate(winRPS: $winRPS)
            )
            {
                Text("test)")
            }
        }
    }
}

#Preview {
    ContentView()
}
