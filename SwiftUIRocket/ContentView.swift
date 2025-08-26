//
//  ContentView.swift
//  SwiftUIRocket
//
//  Created by Alexandr Artemov (Mac Mini) on 26.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var start = false
    
    var body: some View {
        ZStack {
            SkyView()
            
            VStack {
                Spacer()
                RocketView()
                    .frame(width: 400, height: 400)
                    .animation(.easeInOut(duration: 3), value: start)
                    .offset(y: start ? -UIScreen.main.bounds.height : 0)
                
                Button(start == true
                       ? "Down"
                       : "Up"
                ) {
                    start.toggle()
                }
                .tint(.black)
                .font(.largeTitle)
            }
        }
    }
}

#Preview {
    ContentView()
}
