//
//  TodayRollHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 10/12/25.
//

import UIKit
import SwiftUI

class TodayRollHostingController: HostingController<TodayRollView, TodayRollViewModel> {}

// MARK: - Lifecycle
extension TodayRollHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension TodayRollHostingController {
    
    func setupViews() {
        navigationScaffold.contentBehavior = .standard
        
        customNavigationItem.pageTitle = "TODAY'S ROLL"
        
        customNavigationItem.leftBarButtonItem = .item({
            IconButton(icon: .chevronLeft) { [weak self] in
                self?.onSideMenuTapped()
            }
        })
        
    }
    
}

// MARK: - Actions
extension TodayRollHostingController {
    
    func onSideMenuTapped() {
        viewModel.navDelegate?.onTodayRollBackTapped()
    }
    
}
