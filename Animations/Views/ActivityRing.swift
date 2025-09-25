//
//  ActivityRing.swift
//  Animations
//
//  Created by Alberto Almeida on 17/09/25.
//
import SwiftUI

struct ActivityProgressView: View {
    let color: Color
    let progress: CGFloat
    let levelCap: Int
    let showXP: Bool
    let pinHeight: CGFloat
    let lineWidth: CGFloat
    
    var body: some View {
        
        let completion = CGFloat(levelCap) > 0 ? progress / CGFloat(levelCap) : 0
        ZStack {
            
            Circle()
                .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .opacity(0.5)
                .foregroundStyle(color)
            
            Circle()
                .trim(from: 0, to: completion)
                .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(180))
                .foregroundStyle(color)
                .shadow(color: color, radius: 10)
                .blur(radius: 1)
                .overlay(
                    Circle()
                        .fill(.white)
                        .shadow(color: color, radius: 10)
                        .shadow(color: color, radius: 10)
                        .shadow(color: color, radius: 10)
                        .border(color, width: lineWidth / 2)
                        .blur(radius: 6)
                        //.frame(width: pinHeight / 3, height: pinHeight )
                        .frame(width: lineWidth / 2, height: pinHeight )
                        .offset(y: -pinHeight / 2)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        .rotationEffect(.degrees(-90 + 360 * Double(completion)))
                    
                )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

#Preview {
    ActivityProgressView(color: .red, progress: 10, levelCap: 20, showXP: false, pinHeight: 100 * 0.1, lineWidth: 100 * 0.5)
        .frame(width: 300, height: 300)
}
