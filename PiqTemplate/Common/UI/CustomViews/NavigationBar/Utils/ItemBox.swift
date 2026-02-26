//
//  ItemBox.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

struct ItemBox: Equatable, Identifiable {
    let id: UUID
    let view: AnyView

    init<V: View>(_ view: V) {
        self.id = UUID()
        self.view = AnyView(view)
    }

    static func == (lhs: ItemBox, rhs: ItemBox) -> Bool {
        lhs.id == rhs.id
    }
}
