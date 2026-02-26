//
//  Array+extensions.swift
//  PiqTemplate
//
//  Created by Lucky on 26/11/25.
//

import UIKit

extension Array {
    
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
    
}
