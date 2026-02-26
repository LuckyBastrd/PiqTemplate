//
//  AppTypography.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

/*
 .onAppear {
     for family in UIFont.familyNames.sorted() {
         print("Family: \(family) Font names: \(UIFont.fontNames(forFamilyName: family))")
     }
 }
 
 Family: Cooper Hewitt Font names: ["CooperHewitt-Book", "CooperHewitt-Bold", "CooperHewitt-Heavy"]
 
 Family: Space Mono Font names: ["SpaceMono-Regular", "SpaceMono-Italic", "SpaceMono-Bold", "SpaceMono-BoldItalic"]
 
 Family: Inter Font names: ["Inter-Regular", "Inter-Italic", "Inter-Thin", "Inter-ThinItalic", "Inter-ExtraLight", "Inter-ExtraLightItalic", "Inter-Light", "Inter-LightItalic", "Inter-Medium", "Inter-MediumItalic", "Inter-SemiBold", "Inter-SemiBoldItalic", "Inter-Bold", "Inter-BoldItalic", "Inter-ExtraBold", "Inter-ExtraBoldItalic", "Inter-Black", "Inter-BlackItalic"]
 
 Family: Inter Display Font names: ["InterDisplay-Regular", "InterDisplay-Italic", "InterDisplay-Thin", "InterDisplay-ThinItalic", "InterDisplay-ExtraLight", "InterDisplay-ExtraLightItalic", "InterDisplay-Light", "InterDisplay-LightItalic", "InterDisplay-Medium", "InterDisplay-MediumItalic", "InterDisplay-SemiBold", "InterDisplay-SemiBoldItalic", "InterDisplay-Bold", "InterDisplay-BoldItalic", "InterDisplay-ExtraBold", "InterDisplay-ExtraBoldItalic", "InterDisplay-Black", "InterDisplay-BlackItalic"]
 
 */

import SwiftUI

enum AppTypography {
    
    case display(TitleStyle)
    case title(TitleStyle)
    case heading(TitleStyle)
    case subhead(TitleStyle)
    case body(UIFontStyle)
    case caption(UIFontStyle)
    
    case h1(FontStyle)
    case h2(FontStyle)
    case h3(FontStyle)
    case paragraph(FontStyle)
    case subtitle(FontStyle)
    
    
    var fontName: String {
        switch self {
            
        case .display(let titleStyle), .title(let titleStyle), .heading(let titleStyle):
            switch titleStyle {
            case .emphasized:
                return "CooperHewitt-Heavy"
            case .regular:
                return "CooperHewitt-Book"
            }
            
        case .subhead(let titleStyle):
            switch titleStyle {
            case .emphasized:
                return "CooperHewitt-Bold"
            case .regular:
                return "CooperHewitt-Book"
            }
            
        case .body(let weight), .caption(let weight):
            switch weight {
            case .emphasized:
                return "SpaceMono-Bold"
            case .regular:
                return "SpaceMono-Regular"
            case .emphasizedItalic:
                return "SpaceMono-BoldItalic"
            case .italic:
                return "SpaceMono-Italic"
            }
            
        /// NEW
        case .h1(let fontStyle):
            switch fontStyle {
            case .emphasized:
                return "Inter-Black"
            case .regular:
                return "Inter-Regular"
            }
        case .h2(let fontStyle):
            switch fontStyle {
            case .emphasized:
                return "Inter-ExtraBold"
            case .regular:
                return "Inter-Regular"
            }
        case .h3(let fontStyle):
            switch fontStyle {
            case .emphasized:
                return "Inter-Bold"
            case .regular:
                return "Inter-Regular"
            }
        case .paragraph(let fontStyle):
            switch fontStyle {
            case .emphasized:
                return "Inter-Medium"
            case .regular:
                return "Inter-Regular"
            }
        case .subtitle(let fontStyle):
            switch fontStyle {
            case .emphasized:
                return "Inter-Regular"
            case .regular:
                return "Inter-Light"
            }
        }
    }
    
    var size: CGFloat {
        switch self {
        case .display: 
            return 65
        case .title: 
            return 38
        case .heading: 
            return 29
        case .subhead: 
            return 22
        case .body: 
            return 17
        case .caption: 
            return 13
            
        case .h1:
            return 48
        case .h2:
            return 34
        case .h3:
            return 24
        case .paragraph:
            return 17
        case .subtitle:
            return 12
        }
    }
    
    var lineHeight: CGFloat {
        switch self {
        case .display: 
            return 72
        case .title: 
            return 40
        case .heading: 
            return 32
        case .subhead: 
            return 24
        case .body:
            return 32
        case .caption: 
            return 24
            
        case .h1:
            return 56
        case .h2:
            return 40
        case .h3, .paragraph:
            return 32
        case .subtitle:
            return 24
        }
    }
    
    var letterSpacing: CGFloat {
        switch self {
        case .display, .title, .heading, .subhead, .body: 
            return 0
        case .caption: 
            return 1.04
        case .h1, .h2, .h3, .paragraph, .subtitle:
            return 0
        }
    }
}


enum FontStyle {
    case emphasized
    case regular
}

enum TextCase {
    case original
    case uppercase
    case lowercase
    case capitalized
}

enum TitleStyle {
    case emphasized
    case regular
}

enum UIFontStyle {
    case emphasized
    case regular
    case emphasizedItalic
    case italic
}
