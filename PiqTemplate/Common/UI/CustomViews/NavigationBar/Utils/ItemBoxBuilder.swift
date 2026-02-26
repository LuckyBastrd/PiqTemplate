//
//  ItemBoxBuilder.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import SwiftUI

@resultBuilder
struct ItemBoxBuilder {
    
    static func buildExpression<V: View>(_ expression: V) -> [ItemBox] {
        [ItemBox(expression)]
    }
    
    static func buildExpression(_ expression: ItemBox) -> [ItemBox] {
        [expression]
    }
    
    static func buildBlock(_ components: [ItemBox]...) -> [ItemBox] {
        components.flatMap { $0 }
    }
    
    static func buildOptional(_ component: [ItemBox]?) -> [ItemBox] {
        component ?? []
    }
    
    static func buildEither(first component: [ItemBox]) -> [ItemBox] {
        component
    }
    
    static func buildEither(second component: [ItemBox]) -> [ItemBox] {
        component
    }
    
    static func buildArray(_ components: [[ItemBox]]) -> [ItemBox] {
        components.flatMap { $0 }
    }
}

// MARK: - Public API
extension ItemBox {
    
    static func item(@ItemBoxBuilder _ content: () -> [ItemBox]) -> ItemBox? {
        content().first
    }
    
    static func items(@ItemBoxBuilder _ content: () -> [ItemBox]) -> [ItemBox] {
        content()
    }
    
}

extension Array where Element == ItemBox {
    
    static func items(@ItemBoxBuilder _ content: () -> [ItemBox]) -> [ItemBox] {
        content()
    }
    
}
