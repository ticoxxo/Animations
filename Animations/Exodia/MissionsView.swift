//
//  MissionsView.swift
//  Animations
//
//  Created by Alberto Almeida on 17/09/25.
//

import SwiftUI

struct MissionsView: View {
    
    @State private var animateXP: Bool = false
    @State private var levelUpAnimation: Bool = false
    
    @State private var blueCap: Int = 0
    @State private var currentBlueXp: Int = 0
    @State private var redCap: Int = 0
    @State private var currentRedXp: Int = 0
    
    @State private var reset: Bool = false
    
    var body: some View {
        VStack {
            
            MissionCircleView(blueCap: blueCap, currentBlueXp: currentBlueXp, redCap: redCap, currentRedXp: currentRedXp, animateXP: animateXP, callbackAnimation: { completition in
                levelUpAnimation = completition
            })
            .padding(40)
        }
        .containerRelativeFrame([.horizontal, .vertical], alignment: .center) { width, axis in
            if axis == .horizontal {
                return width
            } else {
                return width / 2
            }
        }
        .background(
            Image("mission_background")
                .resizable()
                .scaledToFill()
                
        )
        .onChange(of: reset) {
            
            animateXP = false
            levelUpAnimation = false
            blueCap = 0
            currentBlueXp = 0
            redCap = 0
            currentRedXp = 0
        }
        
        HStack {
            Button {
                blueCap = 50
                currentBlueXp = 34
                redCap = 20
                currentRedXp = 9
                animateXP.toggle()
            } label: {
                Text("Incomplete XP")
                    .font(.title2.bold())
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.black.opacity(0.1))
                            
                    }
                    
            }
            
            
            Button {
                blueCap = 100
                currentBlueXp = 100
                redCap = 43
                currentRedXp = 43
                animateXP.toggle()
            } label: {
                Text("Complete XP")
                    .font(.title2.bold())
                    .foregroundStyle(.red)
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.black.opacity(0.1))
                            
                    }
            }
            
            Button {
                reset.toggle()
            } label: {
                Text("Reset")
                    .font(.title2.bold())
                    .foregroundStyle(.green)
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.black.opacity(0.1))
                            
                    }
            }
            .disabled(blueCap > 0 && redCap > 0 ? false : true)
        }
        
    }
}
//mascot_image
#Preview {
    MissionsView()
    
}


extension Color {
    static var random: Color {
        Color(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
}
