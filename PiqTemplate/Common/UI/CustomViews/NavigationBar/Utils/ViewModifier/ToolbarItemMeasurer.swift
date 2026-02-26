//
//  ToolbarItemMeasurer.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

fileprivate struct MeasureSize: ViewModifier {
    let maxWidth: CGFloat
    let maxHeight: CGFloat
    let onChange: ((CGSize) -> Void)?
    let onExceed: ((CGSize) -> Void)?

    func body(content: Content) -> some View {
        content.background(
            GeometryReader { geometry in
                Color.clear
                    .onAppear {
                        handleChange(geometry.size)
                    }
                    .onChange(of: geometry.size) { newSize in
                        handleChange(newSize)
                    }
            }
        )
    }

    private func handleChange(_ size: CGSize) {
        onChange?(size)

        if size.width > maxWidth || size.height > maxHeight {
            onExceed?(size)
        }
    }
}

extension View {
    func measureSize(
        maxWidth: CGFloat,
        maxHeight: CGFloat,
        onChange: ((CGSize) -> Void)? = nil,
        onExceed: ((CGSize) -> Void)? = nil
    ) -> some View {
        modifier(
            MeasureSize(
                maxWidth: maxWidth,
                maxHeight: maxHeight,
                onChange: onChange,
                onExceed: onExceed
            )
        )
    }
}
