//
//  IconButton.swift
//  PiqTemplate
//
//  Created by Lucky on 01/12/25.
//

import SwiftUI

struct IconButton: View {
  
    private let icon: Image
    let iconColor: Color
    let action: ()-> Void
    
    init(
        icon: IconButtonStyle,
        iconColor: Color = Color(.label),
        action: @escaping () -> Void
    ) {
        self.icon = icon.image
        self.iconColor = iconColor
        self.action = action
    }
    
    init(
        icon: Image,
        iconColor: Color = Color(.label),
        action: @escaping () -> Void
    ) {
        self.icon = icon
        self.iconColor = iconColor
        self.action = action
    }
    
    var body: some View {
        Button {
            action()
        } label: {
            icon
                .frame(maxWidth: 48, maxHeight: 48)
                .imageScale(.large)
                .font(.system(size: 20, weight: .black))
                .contentShape(Rectangle())
                .foregroundStyle(iconColor)
        }
    }
}

#Preview {
    IconButton(icon: .hamburger) { 
        //
    }
}
