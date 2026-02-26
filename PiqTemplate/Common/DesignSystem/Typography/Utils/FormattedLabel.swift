//
//  FormattedLabel.swift
//  PiqTemplate
//
//  Created by Lucky on 02/12/25.
//

import SwiftUI
import UIKit

struct FormattedLabel: UIViewRepresentable {
    var text: String
    var fontSize: CGFloat
    var lineHeight: CGFloat
    var fontName: String
    var numberOfLines: Int = 0
    var textAlignment: NSTextAlignment = .left
    var textColor: UIColor = .label
    var kerning: CGFloat = 0
    var textCase: TextCase

    func makeUIView(context: Context) -> WrappingLabel {
        let label = WrappingLabel()
        label.numberOfLines = numberOfLines
        label.lineBreakMode = .byWordWrapping
        
        label.setContentHuggingPriority(.defaultHigh, for: .vertical)
        label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        label.setContentCompressionResistancePriority(.defaultHigh, for: .vertical)
        
        return label
    }

    func updateUIView(_ uiView: WrappingLabel, context: Context) {
        let processedText: String
        switch textCase {
        case .uppercase:
            processedText = text.uppercased()
        case .lowercase:
            processedText = text.lowercased()
        case .capitalized:
            processedText = text.capitalized
        case .original:
            processedText = text
        }
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.minimumLineHeight = lineHeight
        paragraphStyle.maximumLineHeight = lineHeight
        paragraphStyle.alignment = textAlignment
        
        let font: UIFont
        if let custom = UIFont(name: fontName, size: fontSize) {
            font = custom
        } else {
            font = UIFont.systemFont(ofSize: fontSize)
        }
        
        let baselineOffset = (lineHeight - font.lineHeight) / 2
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .paragraphStyle: paragraphStyle,
            .baselineOffset: baselineOffset,
            .foregroundColor: textColor,
            .kern: kerning
        ]

        uiView.attributedText = NSAttributedString(string: processedText, attributes: attributes)
        
        // ✨ Update max width from geometry
        DispatchQueue.main.async {
            uiView.maxWidth = context.coordinator.proposedWidth
            uiView.invalidateIntrinsicContentSize()
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator {
        var proposedWidth: CGFloat = .greatestFiniteMagnitude
    }
    
    func sizeThatFits(_ proposal: ProposedViewSize, uiView: WrappingLabel, context: Context) -> CGSize? {
        if let width = proposal.width {
            context.coordinator.proposedWidth = width
            uiView.maxWidth = width
        }
        return uiView.intrinsicContentSize
    }
}
