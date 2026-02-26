//
//  TodayRollCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import UIKit
import SwiftUI

protocol TodayRollCoordinatorDelegate: AnyObject {
    func onTodayRollCoordinationComplete(coordinator: TodayRollCoordinator)
    func onTodayRollCoordinatorBackTapped(coordinator: TodayRollCoordinator)
}

class TodayRollCoordinator: BaseCoordinator<NavigationController> {
    
    weak var delegate: TodayRollCoordinatorDelegate?
    private let photoManager = PhotoManager.shared
    
    override func start() {
        super.start()
        
        showTodayRollScreen()
    }
    
}

// MARK: - Showing Screens
extension TodayRollCoordinator {
    
    func showTodayRollScreen() {
        let viewModel = TodayRollViewModel()
        viewModel.navDelegate = self
        
        let view = TodayRollView(viewModel: viewModel)
        
        let controller = TodayRollHostingController(rootView: view, viewModel: viewModel)
        
        pushControllerBasedOnEmbeddedNavState(controller: controller)
    }
    
}

// MARK: - Configure TodayRoll Navigation Bar
private extension TodayRollCoordinator {
    
    func configureTodayRollToolbar(for controller: NavigationScaffoldConfigurable) {
        
        controller.customNavigationItem.pageTitle = "TODAY'S ROLL"
        
        controller.customNavigationItem.leftBarButtonItem = .item({
            IconButton(icon: .chevronLeft) { [weak self] in
                guard let self = self else { return }
                
                self.delegate?.onTodayRollCoordinatorBackTapped(coordinator: self)
            }
        })
        
    }
    
}

// MARK: - Starting Sub Flows
private extension TodayRollCoordinator {
    
    func startImageCropEditorFlow() {
        let viewModel = ImageCropEditorViewModel()
        viewModel.navDelegate = self
        
        let view = ImageCropEditorView(viewModel: viewModel)
        
        let controller = ImageCropEditorHostingController(rootView: view, viewModel: viewModel)
        
        controller.modalPresentationStyle = .custom
        controller.transitioningDelegate = self
        
        presenter.present(controller, animated: true)
    }
    
}

// MARK: - UIViewControllerTransitioningDelegate
extension TodayRollCoordinator: UIViewControllerTransitioningDelegate {
    
    func animationController(forPresented presented: UIViewController, presenting: UIViewController, source: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return CustomCurveAnimator(isPresenting: true)
    }
    
    func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return CustomCurveAnimator(isPresenting: false)
    }
    
}

// MARK: - TodayRollNavDelegate
extension TodayRollCoordinator: TodayRollNavDelegate {
    
    func onTodayRollBackTapped() {
        delegate?.onTodayRollCoordinatorBackTapped(coordinator: self)
    }
    

    func onTodayRollImageSelected() {
        startImageCropEditorFlow()
    }
    
}

// MARK: - ImageCropNavDelegate
extension TodayRollCoordinator: ImageCropEditorNavDelegate {
    
    func onImageCropEditorDismiss() {
        photoManager.clearAssetSelection()
        
        presenter.dismiss(animated: true) {
            self.photoManager.clearImageSelection()
        }
    }
    
    
    func onImageCropEditorComplete() { 
        delegate?.onTodayRollCoordinationComplete(coordinator: self)
    }
    
}
