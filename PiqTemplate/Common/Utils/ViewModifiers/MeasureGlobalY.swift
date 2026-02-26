//
//  MeasureGlobalY.swift
//  PiqTemplate
//
//  Created by Lucky on 10/12/25.
//

import SwiftUI

fileprivate struct GlobalYPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

fileprivate struct MeasureGlobalY: ViewModifier {
    var onChange: (CGFloat) -> Void

    func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geo in
                    Color.clear
                        .preference(
                            key: GlobalYPreferenceKey.self,
                            value: geo.frame(in: .global).minY
                        )
                }
            )
            .onPreferenceChange(GlobalYPreferenceKey.self) { y in
                 DispatchQueue.main.async {
                    onChange(y)
                 }
            }
    }
}

extension View {
    
    func readGlobalY(onChange: @escaping (CGFloat) -> Void) -> some View {
        self.modifier(MeasureGlobalY(onChange: onChange))
    }
    
}
