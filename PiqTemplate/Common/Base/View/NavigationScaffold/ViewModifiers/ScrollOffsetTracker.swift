//
//  ScrollOffsetTracker.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

fileprivate struct PointPreferenceKey: PreferenceKey {    
    static var defaultValue: CGPoint = .zero     
    static func reduce(value: inout CGPoint, nextValue: () -> CGPoint) { } 
}

fileprivate struct ScrollOffsetTracker: ViewModifier {
    var completion: ((CGPoint) -> Void)
    let coordinatorSpace: String
    
    func body(content: Content) -> some View {
        content
            .background(GeometryReader { geometry in
                Color.clear
                    .preference(
                        key: PointPreferenceKey.self,
                        value: CGPoint(
                            x: geometry.frame(in: .named(coordinatorSpace)).minX,
                            y: geometry.frame(in: .named(coordinatorSpace)).minY)
                    )
            })
            .onPreferenceChange(PointPreferenceKey.self) { newValue in
                DispatchQueue.main.async {
                    completion(newValue)
                }
            }
    }
}

extension View {    
    func trackOffset(completion: @escaping ((CGPoint) -> Void),
                     coordinatorSpace: String) -> some View {
        modifier(ScrollOffsetTracker(completion: completion, coordinatorSpace: coordinatorSpace))
    }
}
