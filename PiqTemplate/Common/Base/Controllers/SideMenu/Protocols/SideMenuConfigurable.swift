//
//  SideMenuConfigurable.swift
//  PiqTemplate
//
//  Created by Lucky on 27/11/25.
//

import UIKit
import SwiftUI

protocol SideMenuConfigurable {
    var sideMenuViewModel: SideMenuViewModel { get }
}

// MARK: Create Side Menu Button
extension SideMenuConfigurable {
    
    func addSideMenuButton(to controller: NavigationScaffoldConfigurable) {
        let sideMenuToggleButton = SideMenuToggleButton(viewModel: sideMenuViewModel)
        
        let box = ItemBox(sideMenuToggleButton)
        
        controller.customNavigationItem.leftBarButtonItem = box
    }
    
}
