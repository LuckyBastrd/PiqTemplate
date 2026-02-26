//
//  AppText.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import SwiftUI

struct AppText: View {
    let text: String
    let style: AppTypography
    var textColor: Color = .primary
    var textCase: TextCase = .original
    var alignment: NSTextAlignment = .left
    var numberOfLines: Int = 0
    
    var body: some View {
        FormattedLabel(
            text: text,
            fontSize: style.size,
            lineHeight: style.lineHeight,
            fontName: style.fontName,
            numberOfLines: numberOfLines,
            textAlignment: alignment,
            textColor: UIColor(textColor),
            kerning: style.letterSpacing,
            textCase: textCase
        )
//        .fixedSize(horizontal: true, vertical: true)
    }
}
