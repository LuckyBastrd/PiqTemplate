//
//  ArchiveHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI

class ArchiveHostingController: HostingController<ArchiveView, ArchiveViewModel> {}

// MARK: - Lifecycle
extension ArchiveHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension ArchiveHostingController {
    
    func setupViews() {
        customNavigationItem.pageTitle = "ARCHIVE"
        customNavigationItem.pageTitleMode = .migrating
        
        customNavigationItem.leftBarButtonItem = .item({ 
            IconButton(icon: .hamburger) { [weak self] in
                self?.onSideMenuTapped()
            }
        })
    }
    
}

// MARK: - Actions
extension ArchiveHostingController {
    
    func onSideMenuTapped() {
        viewModel.navDelegate?.onArchiveSideMenuTapped()
    }
    
}
