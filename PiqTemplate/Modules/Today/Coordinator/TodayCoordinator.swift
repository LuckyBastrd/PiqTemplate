//
//  TodayCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI

class TodayCoordinator: BaseCoordinator<NavigationController> {
    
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
        showTodayScreen()
    }
    
}

// MARK: - Showing Screens
extension TodayCoordinator {
    
    func showTodayScreen() {
        let viewModel = TodayViewModel()
        viewModel.navDelegate = self
        
        let view = TodayView(viewModel: viewModel)
        
        let controller = TodayHostingController(rootView: view, viewModel: viewModel)
        
        presenter.setViewControllers([controller], animated: false)
    }
    
}

// MARK: - Starting Sub Flows
private extension TodayCoordinator {
    
    func showTodayRollScreen() {
        let coordinator = TodayRollCoordinator(presenter: presenter)
        coordinator.delegate = self
        
        coordinator.start()
        
        store(coordinator: coordinator)
    }
    
}

// MARK: - TodayNavDelegate
extension TodayCoordinator: TodayNavDelegate {
    
    func onTodaySideMenuTapped() {
        sideMenuController?.openSideMenu()
    }
    
    func onTodayPiqTodayTapped() {
        showTodayRollScreen()
    }
    
}

// MARK: - TodayRollCoordinatorDelegate
extension TodayCoordinator: TodayRollCoordinatorDelegate {    
    
    func onTodayRollCoordinationComplete(coordinator: TodayRollCoordinator) {
        presenter.popToRootWithFadeThroughBlack()
//        free(coordinator: coordinator)
    }
    
    func onTodayRollCoordinatorBackTapped(coordinator: TodayRollCoordinator) {
        presenter.popViewController(animated: true)
//        free(coordinator: coordinator)
    }
    
}
