//
//  NavigationControllerDelegate.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import UIKit

protocol NavigationControllerDelegate: AnyObject {
    
    /* Example usage:
     * // Set this in your coordinator:
     * self.presenter.navigationControllerDelegate = self
     *
     * func navigationController(_ navigationController: CustomNavigationController,
     *                           didFinishPoppingViewController viewController: UIViewController) {
     *     // Handle the event when a view controller has been popped
     * }
     */
    func navigationController(_ navigationController: NavigationController, didFinishPoppingViewController viewController: UIViewController)
}
