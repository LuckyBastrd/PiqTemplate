//
//  View+extensions.swift
//  PiqTemplate
//
//  Created by Lucky on 01/12/25.
//

import SwiftUI

import SwiftUI

extension View {
    func debugBackground(_ color: Color) -> some View {
        #if DEBUG
        return self.background(color.opacity(0.73))
        #else
        return self
        #endif
    }
    
    func debugBorder(_ color: Color) -> some View {
        #if DEBUG
        return self.border(color)
        #else
        return self
        #endif
    }
    
    func haptics(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
    
    func playSelectionHaptic() {
        UISelectionFeedbackGenerator().selectionChanged()
    }
    
    func customAlert<Content: View>(
        isPresented: Binding<Bool>,
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        self.preference(
            key: AlertPreferenceKey.self,
            value: isPresented.wrappedValue ? ItemBox(content()) : nil
        )
    }
    
    @ViewBuilder
    func customIconStyle() -> some View {
        self
            .frame(maxWidth: 48, maxHeight: 48)
            .imageScale(.large)
            .font(.system(size: 28, weight: .black))
            .contentShape(Rectangle())
    }
}

