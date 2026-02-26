//
//  WrappingLabel.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import UIKit

class WrappingLabel: UILabel {
    var maxWidth: CGFloat = .greatestFiniteMagnitude
    
    override var intrinsicContentSize: CGSize {
        let size = sizeThatFits(CGSize(width: maxWidth, height: .greatestFiniteMagnitude))
        return size
    }
}
