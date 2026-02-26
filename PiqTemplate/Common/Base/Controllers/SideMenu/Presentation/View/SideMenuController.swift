//
//  SideMenuViewController.swift
//  PiqTemplate
//
//  Created by Lucky on 22/11/25.
//
//

import UIKit
import SwiftUI

class SideMenuController: UIViewController {
    private var contentViewControllers: [UIViewController] = []
    private var selectedIndex: Int = 0
    
    private var sideMenuWidth: CGFloat {
        return view.bounds.width
    }
    private var isOpen: Bool = false
    private var isGestureEnabled: Bool = true
    
    private let navigationBarViewModel = NavigationBarViewModel()
    private var menuHostingController: UIHostingController<SideMenuView>?

    private var activeTag: Int {
        contentViewControllers[safe: selectedIndex]?.sideMenuItem?.tag ?? 0
    }
    
    private let contentWrapperView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let dimmingView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black
        view.alpha = 0
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupContentWrapper()
        setupSideMenu()
        setupGestures()
        
        updateLayout(progress: 0)
        
        if !contentViewControllers.isEmpty {
            displayViewController(contentViewControllers[selectedIndex])
        }
    }
    
    private func setupSideMenu() {
        let initialItems = contentViewControllers.compactMap { $0.sideMenuItem }
        
        let sideMenuView = makeSideMenuView(with: initialItems)
        
        let controller = UIHostingController(rootView: sideMenuView)
        self.menuHostingController = controller
        
        addChild(controller)
        view.addSubview(controller.view)
        
        controller.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            controller.view.topAnchor.constraint(equalTo: view.topAnchor),
            controller.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            controller.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            controller.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        controller.didMove(toParent: self)
        
        controller.view.backgroundColor = UIColor.systemBackground
    }
    
    private func setupContentWrapper() {
        view.addSubview(contentWrapperView)

        NSLayoutConstraint.activate([
            contentWrapperView.topAnchor.constraint(equalTo: view.topAnchor),
            contentWrapperView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentWrapperView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentWrapperView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        contentWrapperView.addSubview(dimmingView)
        
        NSLayoutConstraint.activate([
            dimmingView.topAnchor.constraint(equalTo: contentWrapperView.topAnchor),
            dimmingView.bottomAnchor.constraint(equalTo: contentWrapperView.bottomAnchor),
            dimmingView.leadingAnchor.constraint(equalTo: contentWrapperView.leadingAnchor),
            dimmingView.trailingAnchor.constraint(equalTo: contentWrapperView.trailingAnchor)
        ])
    }
    
    private func displayViewController(_ viewController: UIViewController) {
        addChild(viewController)
        
        viewController.view.translatesAutoresizingMaskIntoConstraints = false
        
        contentWrapperView.insertSubview(viewController.view, belowSubview: dimmingView)
        
        NSLayoutConstraint.activate([
            viewController.view.topAnchor.constraint(equalTo: contentWrapperView.topAnchor),
            viewController.view.bottomAnchor.constraint(equalTo: contentWrapperView.bottomAnchor),
            viewController.view.leadingAnchor.constraint(equalTo: contentWrapperView.leadingAnchor),
            viewController.view.trailingAnchor.constraint(equalTo: contentWrapperView.trailingAnchor)
        ])
        
        viewController.didMove(toParent: self)
    }
    
    private func makeSideMenuView(with sideMenuItems: [SideMenuItem]) -> SideMenuView {
        navigationBarViewModel.isTitleHidden = true
        
        navigationBarViewModel.leftBarButtonItem = .item({ 
            IconButton(icon: .xmark) { [weak self] in
                self?.toggleMenu(open: false)
            }
        })
        
        return SideMenuView(
            navigationBarViewModel: self.navigationBarViewModel,
            menuItems: sideMenuItems,
            currentTag: activeTag
        ) { [weak self] selectedItem in
            self?.switchContent(to: selectedItem)
        }
    }
    
}

// MARK: - Layout & Transition
private extension SideMenuController {
    
    func updateLayout(progress: CGFloat) {
        dimmingView.alpha = progress * 0.5
        
        contentWrapperView.transform = .identity
        
        updateMenuPosition(progress)
    }
    
    func updateMenuPosition(_ progress: CGFloat) {
        let menuOffset = sideMenuWidth * (progress - 1)
        menuHostingController?.view.transform = CGAffineTransform(translationX: menuOffset, y: 0)
    }
    
}

// MARK: Side Menu Management
private extension SideMenuController {
    
    func toggleMenu(open: Bool) {
        let animator = UIViewPropertyAnimator(
            duration: 0.35, 
            controlPoint1: CGPoint(x: 0.33, y: 1), 
            controlPoint2: CGPoint(x: 0.68, y: 1)
        )
        
        animator.addAnimations {
            self.updateLayout(progress: open ? 1.0 : 0.0)
            self.view.layoutIfNeeded()
        }
        
        animator.addCompletion { _ in
            // Haptic hanya saat state benar-benar berubah
            if self.isOpen != open {
                let generator = UIImpactFeedbackGenerator(style: .medium)
                generator.prepare()
                generator.impactOccurred()
            }
            
            self.isOpen = open
        }
        
        animator.startAnimation()
    }
    
    func switchContent(to item: SideMenuItem) {
        guard let newIndex = contentViewControllers.firstIndex(where: { $0.sideMenuItem?.tag == item.tag }) else {
            return
        }
        
        if newIndex == selectedIndex {
            toggleMenu(open: false)
            return
        }
        
        let previousVC = contentViewControllers[selectedIndex]
        let newVC = contentViewControllers[newIndex]
        
        removeViewController(previousVC)
        
        displayViewController(newVC)
        
        selectedIndex = newIndex
        updateSideMenuView()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.toggleMenu(open: false)
        }
    }
    
    func removeViewController(_ vc: UIViewController) {
        vc.willMove(toParent: nil)
        vc.view.removeFromSuperview()
        vc.removeFromParent()
    }
    
    func updateSideMenuView() {
        let items = self.contentViewControllers.compactMap { $0.sideMenuItem }
        
        let sideMenuView = makeSideMenuView(with: items)
        
        menuHostingController?.rootView = sideMenuView
    }
    
}

// MARK: Gesture Setup & Handlers
private extension SideMenuController {
    
    func setupGestures() {
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        pan.maximumNumberOfTouches = 1
        pan.delegate = self
        view.addGestureRecognizer(pan)
    }
    
    @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard isGestureEnabled else { return }
        
        let translation = gesture.translation(in: view)
        let velocity = gesture.velocity(in: view)
        
        switch gesture.state {
        case .began:
            menuHostingController?.view.layer.removeAllAnimations()
            dimmingView.layer.removeAllAnimations()
            
        case .changed:
            handlePanChanged(translation: translation)
            
        case .ended, .cancelled:
            handlePanEnded(velocity: velocity)
            
        default:
            break
        }
    }
    
    func handlePanChanged(translation: CGPoint) {
        var x = translation.x
        
        if isOpen {
            x += sideMenuWidth
        }
        
        x = min(sideMenuWidth, max(0, x))
        
        // Disable implicit animations during pan
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        updateLayout(progress: x / sideMenuWidth)
        CATransaction.commit()
    }
    
    func handlePanEnded(velocity: CGPoint) {
        if velocity.x > 500 {
            toggleMenu(open: true)
            return
        } else if velocity.x < -500 {
            toggleMenu(open: false)
            return
        }
        
        // Use actual transform instead of presentation layer
        let currentTransform = menuHostingController?.view.transform ?? .identity
        let currentX = currentTransform.tx
        let progress = 1 + (currentX / sideMenuWidth)
        
        let shouldOpen: Bool
        if isOpen {
            shouldOpen = progress > 0.75
        } else {
            shouldOpen = progress > 0.25
        }
        
        toggleMenu(open: shouldOpen)
    }
    
}

// MARK: - UIGestureRecognizerDelegate
extension SideMenuController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return false
    }
    
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard let pan = gestureRecognizer as? UIPanGestureRecognizer else { return true }
        
        let velocity = pan.velocity(in: view)
        
        // Only recognize horizontal swipes
        return abs(velocity.x) > abs(velocity.y)
    }
}

// MARK: - Public API
extension SideMenuController {
   
    public func setContentControllers(_ controllers: [UIViewController]) {
        if let errorMessage = SideMenuValidator.validateUniqueTags(in: controllers) {
            assertionFailure(errorMessage)
            return
        }
        
        self.contentViewControllers = controllers
        self.selectedIndex = 0
        
        if isViewLoaded {
            updateSideMenuView()
            
            if !controllers.isEmpty {
                displayViewController(controllers[0])
            }
        }
    }
    
    public func openSideMenu() {
        toggleMenu(open: true)
    }
    
    public func setGestureEnabled(_ enabled: Bool) {
        isGestureEnabled = enabled
    }

}
