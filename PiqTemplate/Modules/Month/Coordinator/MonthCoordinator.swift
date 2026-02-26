//
//  MonthCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI

class MonthCoordinator: BaseCoordinator<NavigationController> {
    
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
        
        showMonthScreen()
    }
    
}

// MARK: - Showing Screens
extension MonthCoordinator {
    
    func showMonthScreen() {
        let viewModel = MonthViewModel()
        viewModel.navDelegate = self
        
        let view = MonthView(viewModel: viewModel)
        
        let controller = MonthHostingController(rootView: view, viewModel: viewModel)
        
        presenter.setViewControllers([controller], animated: true)
    }
    
}

// MARK: - MonthNavDelegate
extension MonthCoordinator: MonthNavDelegate {
    
    func onMonthSideMenuTapped() {
        sideMenuController?.openSideMenu()
    }
    
}
