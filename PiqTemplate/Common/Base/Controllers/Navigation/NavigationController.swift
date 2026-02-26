//
//  NavigationController.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import UIKit

class NavigationController: UINavigationController {
    
    private lazy var fullWidthPopGestureRecognizer = UIPanGestureRecognizer()
    
    weak var navigationControllerDelegate: NavigationControllerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setNavigationBarHidden(true, animated: false)
        
        setupFullWidthBackGesture()
        
        delegate = self
    }
    
}

// MARK: - Navigation Controller Delegate
extension NavigationController: UINavigationControllerDelegate {
    
    func navigationController(
        _ navigationController: UINavigationController,
        didShow viewController: UIViewController,
        animated: Bool
    ) {
        guard let fromViewController = navigationController.transitionCoordinator?.viewController(forKey: .from),
              !navigationController.viewControllers.contains(fromViewController) else {
            return
        }
        
        navigationControllerDelegate?.navigationController(self, didFinishPoppingViewController: fromViewController)
    }
    
}

// MARK: - Full Width Pop Gesture
private extension NavigationController {
    
    func setupFullWidthBackGesture() {
        guard
            let interactivePopGestureRecognizer = interactivePopGestureRecognizer,
            let targets = interactivePopGestureRecognizer.value(forKey: "targets") as? [Any],
            !targets.isEmpty
        else { return }

        fullWidthPopGestureRecognizer.setValue(targets, forKey: "targets")
        fullWidthPopGestureRecognizer.delegate = self
        view.addGestureRecognizer(fullWidthPopGestureRecognizer)

        interactivePopGestureRecognizer.isEnabled = false
    }
    
}

// MARK: - Gesture Recognizer Delegate
extension NavigationController: UIGestureRecognizerDelegate {
    
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1 && transitionCoordinator == nil
    }
    
}
