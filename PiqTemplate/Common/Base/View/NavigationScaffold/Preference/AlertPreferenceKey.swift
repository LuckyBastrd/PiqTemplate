//
//  AlertPreferenceKey.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import SwiftUI

struct AlertPreferenceKey: PreferenceKey {
    static var defaultValue: ItemBox? = nil
    
    static func reduce(value: inout ItemBox?, nextValue: () -> ItemBox?) {
        value = nextValue() ?? value
    }
}
