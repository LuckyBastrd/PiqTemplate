//
//  ViewWidthMeasurer.swift
//  PiqTemplate
//
//  Created by Lucky on 04/12/25.
//

import SwiftUI

struct ViewWidthPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

fileprivate struct MeasureViewWidth: ViewModifier {
    var completion: ((CGFloat) -> Void)

    func body(content: Content) -> some View {
        content
            .overlay(GeometryReader { proxy in
                Color.clear
                    .preference(
                        key: ViewWidthPreferenceKey.self,
                        value: proxy.size.width
                    )
                    .onPreferenceChange(ViewWidthPreferenceKey.self) { width in
                        DispatchQueue.main.async {
                            completion(width)
                        }
                    }
            })
    }
}

extension View {
    
    func measureViewWidth(completion: @escaping (CGFloat) -> Void) -> some View {
        modifier(MeasureViewWidth(completion: completion))
    }
    
}
