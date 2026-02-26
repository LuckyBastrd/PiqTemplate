//
//  AppLayout.swift
//  PiqTemplate
//
//  Created by Lucky on 06/12/25.
//

import SwiftUI

enum AppLayout {
    
    enum Screen {
        static let horizontalPadding: CGFloat = 24
        static let topPadding: CGFloat = 32
        static let bottomPadding: CGFloat = 24
        
        static func totalTopArea(_ isNavigationBarHidden: Bool) -> CGFloat {
            guard !isNavigationBarHidden else { return topPadding }
            return NavigationBar.height + topPadding
        }
        
        static func contentVerticalSpacing(_ value: Bool) -> CGFloat {
            return value ? 0 : Spacing.md
        }
    }
    
    enum NavigationBar {
        static let height: CGFloat = 56
        static let verticalPadding: CGFloat = 4
    }
    
    enum Spacing {
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 16
        static let md: CGFloat = 24
        static let lg: CGFloat = 32
        static let xl: CGFloat = 40
        static let xxl: CGFloat = 48
    }
    
}
