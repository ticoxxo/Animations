//
//  MissionCircle.swift
//  Animations
//
//  Created by Alberto Almeida on 17/09/25.
//

import SwiftUI

struct MissionCircleView: View {
    @State private var blueProgress: CGFloat = 0
    @State private var redProgress: CGFloat = 0
    @State private var sumProgress: Double = 0
    var animateXP: Bool
    
    let callbackAnimation: (Bool) -> ()
    
    var blueCap: Int
    var currentBlueXP: Int
    var redCap: Int
    var currentRedXP: Int
    private var levelCap: Int
    
    init(blueCap: Int, currentBlueXp: Int, redCap: Int, currentRedXp: Int, animateXP: Bool, callbackAnimation: @escaping (Bool) -> ()) {
        self.blueCap = blueCap
        self.currentBlueXP = currentBlueXp
        self.redCap = redCap
        self.currentRedXP = currentRedXp
        self.levelCap = blueCap + redCap
        self.animateXP = animateXP
        self.callbackAnimation = callbackAnimation
    }
    
    var body: some View {
        ZStack {
            GeometryReader { geo in
                //let size = min(geo.size.width, geo.size.height)
                let pinHeight = geo.size.height * 0.1
                let padding = geo.size.width * 0.15
                let lineWidth = geo.size.width * 0.1
                let size = min(geo.size.width, geo.size.height)
                ZStack {
                    ActivityProgressView(color: Color(hex: "50DFFF"), progress: blueProgress, levelCap: blueCap, showXP: false, pinHeight: pinHeight, lineWidth: lineWidth)
                    ActivityProgressView(color: Color(hex: "FB3D55"), progress: redProgress, levelCap: redCap, showXP: true, pinHeight: pinHeight, lineWidth: lineWidth)
                        .padding(padding)
                    ExperienceText(currentXP: sumProgress, levelCap: levelCap, size: size * 0.1)
                        .padding(padding * 1.5)
                        
                }
                .frame(width: size, height: size)
                .position(x: geo.size.width / 2, y: geo.size.height / 2)
            }
        }
        .onChange(of: animateXP) {
            withAnimation(.easeInOut(duration: 2.0)) {
                blueProgress = CGFloat(currentBlueXP)
                redProgress = CGFloat(currentRedXP)
                sumProgress = Double(currentBlueXP + currentRedXP)
            } completion: {
                if sumProgress == Double(levelCap) && levelCap > 0 {
                    callbackAnimation(true)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}



#Preview {
    VStack {
        MissionCircleView(blueCap: 20, currentBlueXp: 5, redCap: 30, currentRedXp: 20, animateXP: true ,callbackAnimation: {_ in
           print("Animation completed")
        })
            .background(Color.black)
    }
}
