//
//  ShimmerEffect.swift
//  PiqTemplate
//
//  Created by Lucky on 04/12/25.
//

import SwiftUI

struct ShimmerConfig {
    var tint: Color
    var highlight: Color
    var blur: CGFloat = 0
    var highlightOpacity: CGFloat = 1
    var speed: CGFloat = 2
}

fileprivate struct ShimmerEffect: ViewModifier {
    /// Shimmer Config
    var config: ShimmerConfig
    
    @State private var moveTo: CGFloat = -0.7
    
    func body(content: Content) -> some View {
        content
        /// Adding Shimmer Animation with the help of masking modifier
        /// Hiding the Normal One and Adding Shimmer one instead
            .hidden()
            .overlay { 
                /// Changing Tint Color
                Rectangle()
                    .fill(config.tint)
                    .mask { 
                        content
                    }
                    .overlay { 
                        /// Shimmer
                        GeometryReader {
                            let size = $0.size
                            let extractOffset = size.height / 2.5
                            
                            Rectangle()
                                .fill(config.highlight)
                                .mask { 
                                    Rectangle()
                                        .fill(
                                            .linearGradient(
                                                colors: [
                                                    .white.opacity(0),
                                                    config.highlight.opacity(config.highlightOpacity),
                                                    .white.opacity(0)
                                                ],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                    /// Adding Blur
                                        .blur(radius: config.blur)
                                    /// Rotating (Degreee: Your Choice of Wish)
                                        .rotationEffect(.init(degrees: -70))
                                    /// Moving to the Start
                                        .offset(x: moveTo > 0 ? extractOffset : -extractOffset)
                                        .offset(x: size.width * moveTo)
                                    
                                }
                        }
                        /// Mask with the content
                        .mask { 
                            content
                        }
                    }
                /// Animating Movement
                    .onAppear {
                        DispatchQueue.main.async {
                            moveTo = 0.7
                        }
                    }
                    .animation(.linear(duration: config.speed).repeatForever(autoreverses: false), value: moveTo)
            }
    }
}

/// Shimmer Effect Custom View Modifier
extension View {
    
    @ViewBuilder
    func shimmer(_ config: ShimmerConfig) -> some View {
        self
            .modifier(ShimmerEffect(config: config))
    }
    
}
