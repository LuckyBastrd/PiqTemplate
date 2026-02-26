//
//  SideMenuValidator.swift
//  PiqTemplate
//
//  Created by Lucky on 24/11/25.
//

import UIKit

struct SideMenuValidator {
    
    static func validateUniqueTags(in controllers: [UIViewController]) -> String? {
        
        let items = controllers.compactMap { $0.sideMenuItem }
        
        let groupedByTag = Dictionary(grouping: items, by: { $0.tag })
        
        let duplicateGroups = groupedByTag.filter { $0.value.count > 1 }
        
        if duplicateGroups.isEmpty {
            return nil
        }
        
        let failureDetails = duplicateGroups.map { (tag, items) in
            let titles = items.map { "'\($0.title)'" }.joined(separator: ", ")
            return "👉 Tag \(tag) is shared by: \(titles)"
        }.joined(separator: "\n")
        
        let errorMessage = """
        
        🔴 FATAL CONFIGURATION ERROR:
        ---------------------------------------------------
        Duplicate SideMenuItem tags detected!
        
        \(failureDetails)
        
        Every SideMenuItem must have a UNIQUE tag.
        Please check your Coordinator setup.
        ---------------------------------------------------
        
        """
        
        return errorMessage
    }
}
