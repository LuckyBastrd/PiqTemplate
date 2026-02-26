//
//  VerticalDriftTransition.swift
//  PiqTemplate
//
//  Created by Lucky on 06/12/25.
//

import SwiftUI

fileprivate struct VerticalDriftModifier: ViewModifier {
    let offset: CGFloat
    let opacity: Double

    func body(content: Content) -> some View {
        content
            .offset(y: offset)
            .opacity(opacity)
    }
}

extension AnyTransition {
    static var driftFromTop: AnyTransition {
        .modifier(
            active: VerticalDriftModifier(offset: -10, opacity: 0),
            identity: VerticalDriftModifier(offset: 0, opacity: 1)
        )
    }
    
    static var driftFromBottom: AnyTransition {
        .modifier(
            active: VerticalDriftModifier(offset: 10, opacity: 0),
            identity: VerticalDriftModifier(offset: 0, opacity: 1)
        )
    }
}
