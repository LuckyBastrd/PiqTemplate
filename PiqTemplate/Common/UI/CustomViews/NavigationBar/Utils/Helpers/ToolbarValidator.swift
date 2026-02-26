//
//  ToolbarValidator.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

struct ToolbarValidator {
    
    /**
     Checks if the current size (width or height) exceeds the maximum allowed limits and returns a formatted warning if it does.
     
     - Parameters:
     - customToolbarPlacement: The toolbar placement being validated (e.g., .leading, .centre).
     - currentSize: The current size (width and height) of the items.
     - maxSize: The maximum allowed size (width and height) for that location.
     - standardButtonWidth: The standard width of a button to calculate max items. Defaults to 44.0.
     - standardButtonHeight: The standard height of a button to calculate max items. Defaults to 44.0.
     
     - Returns: A detailed error string if either dimension exceeds its limit, otherwise `nil`.
     */
    static func validateSize(
        customToolbarPlacement: CustomToolbarPlacement,
        currentSideSize: CGSize,
        maxSideSize: CGSize,
        standardButtonWidth: CGFloat,
        standardButtonHeight: CGFloat
    ) -> String? {
        var warnings: [String] = []
        
        // Check Width
        if currentSideSize.width > maxSideSize.width {
            let maxAllowedItems = Int(maxSideSize.width / standardButtonWidth)
            let overflow = currentSideSize.width - maxSideSize.width
            warnings.append("""
                \n[LAYOUT WARNING: \(customToolbarPlacement.rawValue) toolbar]
                  Problem:     Items exceed maximum width.
                  Overflow:    \(String(format: "%.1f", overflow))pts
                  
                  Width:
                  - Current:   \(String(format: "%.1f", currentSideSize.width))pts
                  - Max:       \(String(format: "%.1f", maxSideSize.width))pts
                  - Max Items: ~\(maxAllowedItems) (at \(Int(standardButtonWidth))pts each)
                """)
        }
        
        // Check Height
        if currentSideSize.height > maxSideSize.height {
            let maxAllowedItems = Int(maxSideSize.height / standardButtonHeight)
            let overflow = currentSideSize.height - maxSideSize.height
            warnings.append("""
                [LAYOUT WARNING: \(customToolbarPlacement.rawValue) toolbar]
                  \nProblem:     Items exceed maximum height.
                  Overflow:    \(String(format: "%.1f", overflow))pts
                  
                  Height:
                  - Current:   \(String(format: "%.1f", currentSideSize.height))pts
                  - Max:       \(String(format: "%.1f", maxSideSize.height))pts
                  - Max Items: ~\(maxAllowedItems) (at \(Int(standardButtonHeight))pts each)
                """)
        }
        
        // Return all warnings joined together, or nil if there are none
        return warnings.isEmpty ? nil : warnings.joined(separator: "\n\n")
    }
    
}
