//
//  AppCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import UIKit
import SwiftUI

class AppCoordinator: BaseCoordinator<NavigationController> {
    let window: UIWindow?
    
    init(window: UIWindow?) {
        self.window = window
        
        let presenter = NavigationController()
        presenter.isToolbarHidden = true
        
        super.init(presenter: presenter)
        
        self.window?.rootViewController = presenter
        self.window?.makeKeyAndVisible()
    }
    
    override func start() {
        super.start()
        
        startMain()
    }
}

// MARK: Showing Screens
extension AppCoordinator {
    
    func startMain() {
        let mainCoordinator = MainCoordinator(presenter: presenter)
        mainCoordinator.start()
        
        store(coordinator: mainCoordinator)
    }
    
}
