//
//  IconButtonStyle.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import SwiftUI

enum IconButtonStyle {
    case hamburger
    case chevronLeft
    case chevronRight
    case xmark
    
    var image: Image {
        switch self {
        case .hamburger:
            return Image("hamburger.fill")
        case .chevronLeft:
            return Image("custom.chevron.left.fill")
        case .chevronRight:
            return Image("custom.chevron.right.fill")
        case .xmark:
            return Image("custom.xmark.fill")
        }
    }
}
