//
//  NavigationBarViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI
import Combine

final class NavigationBarViewModel: ObservableObject {
    
    @Published var isTitleHidden: Bool = false
    @Published var pageTitle: String = ""
    @Published var pageTitleMode: PageTitleMode = .bodyOnly
    
    @Published var leftBarButtonItems: [ItemBox] = []
    @Published var leftBarButtonItem: ItemBox? = nil
    
    @Published var rightBarButtonItems: [ItemBox] = []
    @Published var rightBarButtonItem: ItemBox? = nil
    
    deinit {
        print("💀 \(type(of: self)) deinit\n")
    }
    
}
