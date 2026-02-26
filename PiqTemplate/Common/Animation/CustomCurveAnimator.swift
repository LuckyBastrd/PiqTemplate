//
//  CustomCurveAnimator.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit

class CustomCurveAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    
    let isPresenting: Bool
    
    init(isPresenting: Bool) {
        self.isPresenting = isPresenting
        super.init()
    }
    
    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return 0.35
    }
    
    func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
        let key = isPresenting ? UITransitionContextViewControllerKey.to : .from
        guard let controller = transitionContext.viewController(forKey: key) else { return }
        
        let container = transitionContext.containerView
        let screenHeight = container.bounds.height
        
        // 1. Setup Start Positions
        if isPresenting {
            container.addSubview(controller.view)
            controller.view.frame = container.bounds.offsetBy(dx: 0, dy: screenHeight)
        }
        
        // 2. The Animator with your specific Control Points
        // CP1: (0.33, 1), CP2: (0.68, 1) -> Fast start, very long smooth deceleration
        let animator = UIViewPropertyAnimator(
            duration: transitionDuration(using: transitionContext),
            controlPoint1: CGPoint(x: 0.33, y: 1),
            controlPoint2: CGPoint(x: 0.68, y: 1)
        ) {
            
            // 3. Define the Movement
            if self.isPresenting {
                // Slide UP to center
                controller.view.frame = container.bounds
            } else {
                // Slide DOWN off-screen
                controller.view.frame = container.bounds.offsetBy(dx: 0, dy: screenHeight)
            }
        }
        
        animator.addCompletion { _ in
            transitionContext.completeTransition(!transitionContext.transitionWasCancelled)
        }
        
        animator.startAnimation()
    }
}
