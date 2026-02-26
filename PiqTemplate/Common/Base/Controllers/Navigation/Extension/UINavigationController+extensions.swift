//
//  UINavigationController.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit

extension UINavigationController {
    
    func popToRootAndDismiss(animated: Bool = true) {
        if presentedViewController != nil {
            dismiss(animated: animated) { [weak self] in
                self?.popToRootViewController(animated: animated)
            }
        } else {
            popToRootViewController(animated: animated)
        }
    }
    
    func popToRootWithFadeThroughBlack(duration: TimeInterval = 0.4) {
        guard let window = self.view.window else { return }
        
        let curtain = UIView(frame: window.bounds)
        curtain.backgroundColor = .black
        curtain.alpha = 0.0
        window.addSubview(curtain)
        
        UIView.animate(withDuration: duration, animations: {
            curtain.alpha = 1.0
        }) { _ in
            
            self.popToRootViewController(animated: false)
            
            self.dismiss(animated: false) {
                
                UIView.animate(withDuration: duration, animations: {
                    curtain.alpha = 0.0
                }) { _ in
                    curtain.removeFromSuperview()
                }
            }
        }
    }
}
