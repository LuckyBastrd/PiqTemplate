//
//  MainCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import UIKit

class MainCoordinator: BaseCoordinator<NavigationController> {
    
    private var sideMenuController: SideMenuController?
    
    override func start() {
        super.start()
        
        presenter.setNavigationBarHidden(true, animated: false)
        let sideMenuContainer = configureSideMenuController()
        presenter.setViewControllers([sideMenuContainer], animated: false)
    }
    
    @MainActor
    deinit {
        print("💀 \(type(of: self)) deinit\n")
    }
    
}

// MARK: - Side Menu Configuration
private extension MainCoordinator {
    
    func configureSideMenuController() -> SideMenuController {  
        let sideMenuController = SideMenuController()
        
        let todayCoordinator = configureTodayCoordinator(with: sideMenuController)
        let monthCoordinator = configureMonthCoordinator(with: sideMenuController)
        let archiveCoordinator = configureArchiveCoordinator(with: sideMenuController)
        let settingsCoordinator = configureSettingsCoordinator(with: sideMenuController)
        
        let controllers = [
            todayCoordinator.presenter,
            monthCoordinator.presenter,
            archiveCoordinator.presenter,
            settingsCoordinator.presenter
        ]
        
        self.sideMenuController = sideMenuController
        
        sideMenuController.setContentControllers(controllers)
        
        return sideMenuController
    }
    
}

// MARK: - Sub Coordinators
private extension MainCoordinator {
    
    func configureTodayCoordinator(with sideMenuController: SideMenuController) -> TodayCoordinator {
        let presenter = NavigationController()
        
        presenter.sideMenuItem = SideMenuItem(
            title: "Today",
            tag: 0
        )
        
        let coordinator = TodayCoordinator(
            presenter: presenter,
            sideMenuController: sideMenuController
        )
        
        coordinator.start()
        
        store(coordinator: coordinator)
        
        return coordinator
    }
    
    func configureMonthCoordinator(with sideMenuController: SideMenuController) -> MonthCoordinator {
        let presenter = NavigationController()
        
        presenter.sideMenuItem = SideMenuItem(
            title: "Month",
            tag: 1
        )
        
        let coordinator = MonthCoordinator(
            presenter: presenter,
            sideMenuController: sideMenuController
        )
        
        coordinator.start()
        
        store(coordinator: coordinator)
        
        return coordinator
    }
    
    func configureArchiveCoordinator(with sideMenuController: SideMenuController) -> ArchiveCoordinator {
        let presenter = NavigationController()
        
        presenter.sideMenuItem = SideMenuItem(
            title: "Archive",
            tag: 2
        )
        
        let coordinator = ArchiveCoordinator(
            presenter: presenter,
            sideMenuController: sideMenuController
        )
        
        coordinator.start()
        
        store(coordinator: coordinator)
        
        return coordinator
    }
    
    func configureSettingsCoordinator(with sideMenuController: SideMenuController) -> SettingsCoordinator {
        let presenter = NavigationController()
        
        presenter.sideMenuItem = SideMenuItem(
            title: "Settings",
            tag: 3
        )
        
        let coordinator = SettingsCoordinator(
            presenter: presenter,
            sideMenuController: sideMenuController
        )
        
        coordinator.start()
        
        store(coordinator: coordinator)
        
        return coordinator
    }
    
}
