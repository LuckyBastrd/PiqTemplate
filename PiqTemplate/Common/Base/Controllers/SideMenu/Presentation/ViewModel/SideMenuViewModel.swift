//
//  SideMenuViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 24/11/25.
//

import UIKit
import SwiftUI
import Combine

class SideMenuViewModel: ObservableObject {
    
    @Published var isOpen: Bool = false {
        didSet {
            if oldValue != isOpen {
                onStateChange?(isOpen)
            }
        }
    }
    
    var onStateChange: ((Bool) -> Void)?
    
    func toggle() {
        isOpen.toggle()
    }
}
