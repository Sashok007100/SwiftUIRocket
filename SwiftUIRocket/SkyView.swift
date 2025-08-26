//
//  SkyView.swift
//  SwiftUIRocket
//
//  Created by Alexandr Artemov on 26.08.2025.
//

import SwiftUI

struct SkyView: View {
    var body: some View {
        ZStack {
            Color.cyan.ignoresSafeArea()
            
            CloudView(positionX: -100, positionY: -250)
            CloudView(positionX: 100, positionY: -200)
            CloudView(positionX: -60, positionY: -150)
        }
    }
}

struct CloudView: View {
    var positionX: CGFloat
    var positionY: CGFloat
    
    var body: some View {
        Image(systemName: "cloud.fill")
            .resizable()
            .scaledToFit()
            .frame(width: 100, height: 100)
            .offset(x: positionX, y: positionY)
            .foregroundStyle(.white)
    }
}

#Preview {
    SkyView()
        
}
