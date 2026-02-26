//
//  BaseCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import UIKit

/**
 The base functionality for a Coordinator object. Since it is unknown what type of
 presenter will be used (but still useful to declare the type) the presenter is declared
 as a generic type.
 */
class BaseCoordinator<ControllerType>: NSObject where ControllerType: UIViewController {

    private(set) var embeddedInExistingNavStack = false
    
    let id = UUID()

    private(set) var childCoordinators = [UUID:Any]()
    private var stackDepthWhenStarted: Int?

    var presenter: ControllerType

    init(presenter: ControllerType) {
        self.presenter = presenter
    }

    /**
     The method to be called to start main coordination for the subclass.
     */
    func start() {
        if let navController = presenter as? NavigationController {
            embeddedInExistingNavStack = navController.viewControllers.count > 0
            stackDepthWhenStarted = navController.viewControllers.count
            
            // Only set delegate if no delegate is already set (meaning this is root)
            if navController.navigationControllerDelegate == nil {
                navController.navigationControllerDelegate = self
            }
        }
    }
    
    deinit {
        print("💀 \(type(of: self)) deinit\n")
    }
}

// MARK: - Convenience
//extension BaseCoordinator {
//    
//    var database: Database { modelLayer.dataLayer.database }
//    var userDefaults: UserDefaultsManager { modelLayer.systemLayer.userDefaultsManager }
//    
//}

//MARK: - Child Coordinator Management
extension BaseCoordinator {

    /**
     Stores the coordinator in the 'childCoordinators' dictionary. This will do nothing if the coordinator already exists.

     - parameters:
        - coordinator: The coordinator to store in the internal 'childCoordinators' list
     */
    func store<U>(coordinator: BaseCoordinator<U>) where U: UIViewController {
        let coordinatorExists = childCoordinators.contains(where: { (key, value) -> Bool in
            return key == coordinator.id
        })

        if !coordinatorExists {
            childCoordinators[coordinator.id] = coordinator
//            logChildCoordinators(action: "🟢 Added", coordinator: coordinator)
        }
    }

    /**
     Release coordinator from the 'childCoordinators' dictionary

     - parameters:
        - coordinator: The coordinator that will be removed from the internal 'childCoordinators' list.
     */
    func free<U>(coordinator: BaseCoordinator<U>) where U: UIViewController {
        let coordinatorExists = childCoordinators.contains(where: { (key, value) -> Bool in
            return key == coordinator.id
        })

        if coordinatorExists {
            childCoordinators[coordinator.id] = nil
//            logChildCoordinators(action: "🔴 Removed", coordinator: coordinator)
        }
    }

    /**
     Removes all child coordinators from memory. Usually used when resetting the navigation stack.
     */
    func freeAllChildCoordinators() {
        childCoordinators = [UUID: Any]()
    }

    /**
     Fetches a coordinator from the current list of child coordinators for a specified key.

     - parameters:
        - key: The unique identifier of the coordinator object
     */
    func childCoordinator<T>(forKey key: UUID) -> T? {

        guard let dictElement = childCoordinators.filter({ $0.key == key }).first,
            let coordinator = dictElement.value as? T else {
            return nil
        }

        return coordinator
    }

    /**
     Returns a child coordinator of the specific type if one exists.

     - important: This does not check for multiple values of the same type of coordinator. Only rely on this function as a source of retrieval if you
     can guarantee there is only once instance of the given type stored.

     - returns: A coordinator of the given type or none if it couldn't find any.
     */
    func childCoordinator<T>() -> T? {

        if let dictElement = childCoordinators.filter({ $0.value is T }).first,
            let coordinator = dictElement.value as? T {
            return coordinator
        }

        return nil
    }

}

// MARK: - Utils
extension BaseCoordinator {
    
    /// If this coordinator is embedded in another navigation flow then this will push the viewController
    /// onto the stack. If this coordinator is not embedded in another navigation flow then this will
    /// add the controller as the root of the navigation stack without animation.
    ///
    /// If the presenter is not a UINavigationController this will present the controller modally.
    func pushControllerBasedOnEmbeddedNavState(controller: UIViewController) {
        guard let navController = presenter as? NavigationController else {
            presenter.present(controller, animated: true)
            return
        }
        
        if embeddedInExistingNavStack {
            navController.pushViewController(controller, animated: true)
        } else {
            navController.setViewControllers([controller], animated: false)
        }
    }
    
    private func logChildCoordinators<U: UIViewController>(
        action: String,
        coordinator: BaseCoordinator<U>?
    ) {
        let parentName = String(describing: type(of: self))
        let coordinatorName = coordinator != nil ? String(describing: type(of: coordinator!)) : "nil"
        let childrenNames = childCoordinators.values.compactMap { value -> String? in
            return String(describing: type(of: value))
        }
        let childList = childrenNames.isEmpty ? "[]" : childrenNames.joined(separator: ", ")
        
        print("""
        ────────────────────────────────────────────────
        [Coordinator Log]
        🧩 Parent: \(parentName)
        \(action): \(coordinatorName)
        📦 Current Children: [\(childList)]
        ────────────────────────────────────────────────

        """)
    }
}

extension BaseCoordinator: NavigationControllerDelegate {
    
    func navigationController(_ navigationController: NavigationController, 
                            didFinishPoppingViewController viewController: UIViewController) {
        
        let currentDepth = navigationController.viewControllers.count
        
        childCoordinators.forEach { (id, coordinator) in
            guard let child = coordinator as? BaseCoordinator<NavigationController>,
                  let childStartDepth = child.stackDepthWhenStarted else {
                return
            }
            
            // If current depth is less than or equal to where child started,
            // it means all of the child's view controllers have been popped
            if currentDepth <= childStartDepth {
                free(coordinator: child)
            }
        }
        
        print("")
    }
}
