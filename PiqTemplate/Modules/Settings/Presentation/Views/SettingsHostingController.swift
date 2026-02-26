//
//  SettingsHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI

class SettingsHostingController: HostingController<SettingsView, SettingsViewModel> {}

// MARK: - Lifecycle
extension SettingsHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension SettingsHostingController {
    
    func setupViews() {
        customNavigationItem.pageTitle = "SETTINGS"
        customNavigationItem.pageTitleMode = .migrating
        
        customNavigationItem.leftBarButtonItem = .item({ 
            IconButton(icon: .hamburger) { [weak self] in
                self?.onSideMenuTapped()
            }
        })
    }
    
}

// MARK: - Actions
extension SettingsHostingController {
    
    func onSideMenuTapped() {
        viewModel.navDelegate?.onSettingsSideMenuTapped()
    }
    
}
