//
//  TextButton.swift
//  PiqTemplate
//
//  Created by Lucky on 05/12/25.
//

import SwiftUI

enum TextButtonStyle {
    case solid
    case stroke
    case text
}

struct TextButton: View {
    let text: String
    var textColor: Color = Color(.systemBackground)
    var buttonStyle: TextButtonStyle = .solid
    var buttonColor: Color = Color(.label)
    
    let action: ()-> Void
    
    var effectiveTextColor: Color {
        if buttonStyle == .stroke {
            return buttonColor
        }
        
        return textColor
    }
    
    var paddingVertical: CGFloat {
        if buttonStyle == .solid || buttonStyle == .stroke {
            return 8
        }
        
        return 0
    }
    
    var paddingHorizontal: CGFloat {
        if buttonStyle == .solid || buttonStyle == .stroke {
            return 16
        }
        
        return 0
    }
    
    @State private var textWidth: CGFloat = 0
    
    var body: some View {
        Button {
            action()
        } label: {
            AppText(
                text: text,
                style: .subtitle(.emphasized),
                textColor: effectiveTextColor,
                textCase: .uppercase
            )
            .padding(.vertical, paddingVertical)
            .padding(.horizontal, paddingHorizontal)
            .background(background)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Private View Builder
private extension TextButton {
    
    @ViewBuilder 
    var background: some View {
        if buttonStyle == .solid {
            buttonColor
        } else if buttonStyle == .stroke {
            RoundedRectangle(cornerRadius: 0)
                .stroke(buttonColor, lineWidth: 2) 
        } else {
            Color.clear
        }
    }
    
}

#Preview {
    TextButton(
        text: "LOREM",
        textColor: Color(.systemBackground),
        buttonStyle: .stroke
    ) {
        
    }
}
