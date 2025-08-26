//
//  RocketView.swift
//  SwiftUIRocket
//
//  Created by Alexandr Artemov (Mac Mini) on 26.08.2025.
//

import SwiftUI

struct RocketView: View {
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let size = min(width, height)
            let middle = size / 2
            let nearLine = size * 0.07
            let farLine = size * 0.9
            
            Path { path in
                path.move(to: CGPoint(x: middle - nearLine, y: middle / 2))
                path.addQuadCurve(
                    to: CGPoint(x: middle + nearLine, y: middle / 2),
                    control: CGPoint(x: middle, y: .zero)
                )
                path.addLine(to: CGPoint(x: middle + nearLine, y: middle + nearLine))
                path.addQuadCurve(
                    to: CGPoint(x: middle * 1.3, y: middle + nearLine),
                    control: CGPoint(x: middle * 1.2, y: (middle + nearLine) * 0.5)
                )
                path.addLine(to: CGPoint(x: middle * 1.3, y: farLine))
                path.addLine(to: CGPoint(x: middle + nearLine, y: farLine))
                path.addLine(to: CGPoint(x: middle + nearLine, y: farLine - nearLine))
                path.addLine(to: CGPoint(x: middle - nearLine, y: farLine - nearLine))
                path.addLine(to: CGPoint(x: middle - nearLine, y: farLine))
                path.addLine(to: CGPoint(x: middle * 0.7, y: farLine))
                path.addLine(to: CGPoint(x: middle * 0.7, y: middle + nearLine))
                path.addQuadCurve(
                    to: CGPoint(x: middle - nearLine, y: middle + nearLine),
                    control: CGPoint(x: middle * 0.8, y: (middle + nearLine) * 0.5)
                )
                path.closeSubpath()
            }
            .fill(.gray)
            .stroke(.black, lineWidth: 0.8)
            
            Path { path in
                path.move(to: CGPoint(x: middle * 0.7, y: farLine))
                path.addQuadCurve(
                    to: CGPoint(x: middle - nearLine, y: farLine),
                    control: CGPoint(x: middle * 0.8, y: height)
                )
            }
            .fill(.orange)
            
            Path { path in
                path.move(to: CGPoint(x: middle * 1.3, y: farLine))
                path.addQuadCurve(
                    to: CGPoint(x: middle + nearLine, y: farLine),
                    control: CGPoint(x: middle * 1.2, y: height)
                )
            }
            .fill(.orange)
        }
    }
}

#Preview {
    RocketView()
        .frame(width: 300, height: 300)
}
