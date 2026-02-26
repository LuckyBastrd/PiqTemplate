//
//  NavigationScaffoldViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import UIKit
import SwiftUI
import Combine

final class NavigationScaffoldViewModel: ObservableObject {
    @Published var isNavigationBarHidden: Bool = false
    @Published var navigationBarBackgroundColor: Color = Color(.systemBackground)
    
    @Published var contentBehavior: ContentBehavior = .custom
    @Published var isContentScrollEnabled: Bool = true
    
    deinit {
        print("💀 \(type(of: self)) deinit\n")
    }
}
