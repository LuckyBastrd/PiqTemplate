//
//  MonthHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI

class MonthHostingController: HostingController<MonthView, MonthViewModel> {}

// MARK: - Lifecycle
extension MonthHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension MonthHostingController {
    
    func setupViews() {
        customNavigationItem.pageTitle = "MONTH"
        customNavigationItem.pageTitleMode = .migrating
        
        customNavigationItem.leftBarButtonItem = .item({ 
            IconButton(icon: .hamburger) { [weak self] in
                self?.onSideMenuTapped()
            }
        })
    }
    
}

// MARK: - Actions
extension MonthHostingController {
    
    func onSideMenuTapped() {
        viewModel.navDelegate?.onMonthSideMenuTapped()
    }
    
}
