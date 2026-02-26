//
//  ViewHeightMeasurer.swift
//  PiqTemplate
//
//  Created by Lucky on 10/12/25.
//

import SwiftUI

fileprivate struct HeightPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}


fileprivate struct MeasureHeight: ViewModifier {
    var completion: ((CGFloat) -> Void)

    func body(content: Content) -> some View {
        content
            .overlay(GeometryReader { geometry in
                Color.clear
                    .preference(
                        key: HeightPreferenceKey.self,
                        value: geometry.size.height
                    )
            })
            .onPreferenceChange(HeightPreferenceKey.self) { height in
                DispatchQueue.main.async {
                    completion(height)
                }
            }
    }
}

extension View {
    
    func measureHeight(completion: @escaping (CGFloat) -> Void) -> some View {
        modifier(MeasureHeight(completion: completion))
    }
    
}

