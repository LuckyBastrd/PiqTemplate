//
//  SettingsCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit

class SettingsCoordinator: BaseCoordinator<NavigationController> {
    
    private weak var sideMenuController: SideMenuController?
    
    init(
        presenter: NavigationController,
        sideMenuController: SideMenuController?
    ) {
        self.sideMenuController = sideMenuController
        super.init(presenter: presenter)
    }
    
    override func start() {
        super.start()
        
        showSettingsScreen()
    }
    
}

// MARK: - Showing Screens
extension SettingsCoordinator {
    
    func showSettingsScreen() {
        let viewModel = SettingsViewModel()
        viewModel.navDelegate = self
        
        let view = SettingsView(viewModel: viewModel)
        
        let controller = SettingsHostingController(rootView: view, viewModel: viewModel)
        
        presenter.setViewControllers([controller], animated: true)
    }
    
}


// MARK:  - SettingsNavDelegate
extension SettingsCoordinator: SettingsNavDelegate {
    
    func onSettingsSideMenuTapped() {
        sideMenuController?.openSideMenu()
    }
    
}

