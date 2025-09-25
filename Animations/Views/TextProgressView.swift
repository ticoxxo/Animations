//
//  TextProgressView.swift
//  Animations
//
//  Created by Alberto Almeida on 17/09/25.
//
import SwiftUI


struct ExperienceText: View {
    var currentXP: Double?
    let levelCap: Int
    let size: CGFloat
    
    var body: some View {
        HStack {
            if let currentXP {
                Color.clear
                    //.shadowExperienceText(text: "\(currentXP)/")
                    .animatingOverlay(for: currentXP)
                    .font(.system(size: size, weight: .heavy))
                Text("/")
                    .font(.system(size: size, weight: .heavy))
            }
            
            Text("\(levelCap)")
                .font(.system(size: size, weight: .heavy))
            Text("XP")
                .font(.system(size: size / 2, weight: .heavy))
                .offset(x: size * -0.1, y: size * -0.2)
                
        }
        .lineLimit(1)
        .foregroundStyle(.white)
        
    }
}



struct ShadowExperienceText: ViewModifier {
    let text: String
    func body(content: Content) -> some View {
        content
            .background {
                Text("\(text)")
                    .foregroundStyle(.gray)
                    .offset(x: 4, y: 4)
            }
    }
}

struct ScaleTextExperience: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 100))
            .minimumScaleFactor(0.5)
            .lineLimit(1)
    }
}


extension View {
    func shadowExperienceText(text: String) -> some View {
        self.modifier(ShadowExperienceText(text: text))
    }
}

/*
extension TextProgressView {
    init(size: CGSize) {
        let minSize = size.height > size.width ? size.width * 0.4 : size.height * 0.4
        self.scale = minSize
    }
}
*/


#Preview("Text xp test with nil binding") {
    ExperienceText(currentXP: nil, levelCap: 500, size: 100)
        .frame(width: 400, height: 400)
        .background(.black)
}

#Preview("Text xp test with binding") {
    @Previewable @State var currentXp : Double = 0
    VStack {
        ExperienceText(currentXP: currentXp, levelCap: 4444, size: 100)
            .frame(width: 300, height: 300)
            .background(.black)
        Button {
            currentXp += 1
        } label: {
            Text("Add XP")
                
        }
    }
}

