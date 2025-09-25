//
//  TextoScaled.swift
//  Animations
//
//  Created by Alberto Almeida on 22/09/25.
//
import SwiftUI

struct TextoScaled: View {
    var body: some View {
        VStack {
            
            TexReemplazo2(contentText: 10)
        }
        .frame(width: 400, height: 400)
    }
}

struct TexReemplazo2: View {
    var contentText: Int
    var body: some View {
        Text("\(contentText)")
            .overlay(
                GeometryReader { geo in
                    Text("XP")
                        .font(.system(size: geo.size.height / 2))
                        .alignmentGuide(.trailing) { context in
                            context.width - (context.width)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                }
            )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}


struct TextXpModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
        .fontWeight(.heavy)
        .fontWeight(.bold)
    }
}

#Preview {
    TextoScaled()
}
