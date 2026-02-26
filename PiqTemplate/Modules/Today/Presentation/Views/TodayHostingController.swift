//
//  TodayHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI

class TodayHostingController: HostingController<TodayView, TodayViewModel> {}

// MARK: - Lifecycle
extension TodayHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.uiDelegate = self
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension TodayHostingController {
    
    func setupViews() {
        navigationScaffold.contentBehavior = .standard
        
        customNavigationItem.leftBarButtonItem = .item({ 
            IconButton(icon: .hamburger) { [weak self] in
                self?.onSideMenuTapped()
            }
        })
    }
    
}

// MARK: - Actions
extension TodayHostingController {
    
    func onSideMenuTapped() {
        viewModel.navDelegate?.onTodaySideMenuTapped()
    }
    
}

// MARK: - TodayViewModelDelegate
extension TodayHostingController: TodayViewModelDelegate {
    
    func onTodayPageTitleChange(_ newTitle: String) {
        customNavigationItem.pageTitle = newTitle
    }
    
}
