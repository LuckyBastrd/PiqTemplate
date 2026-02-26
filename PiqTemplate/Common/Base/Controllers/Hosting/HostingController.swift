//
//  HostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import SwiftUI
import UIKit

class HostingController<Content: View,VM: BaseViewModel>:
    UIHostingController<NavigationScaffold<Content>>,
    NavigationScaffoldConfigurable
{
    
    var viewModel: VM
    
    private let navigationScaffoldViewModel = NavigationScaffoldViewModel()
    private let navigationbarViewModel = NavigationBarViewModel()
    
    var navigationScaffold: NavigationScaffoldViewModel {
        return navigationScaffoldViewModel
    }
    
    var customNavigationItem: NavigationBarViewModel {
        return navigationbarViewModel
    }
    
    init(rootView: Content, viewModel: VM) {
        self.viewModel = viewModel
        
        let wrappedContent = NavigationScaffold(
            navigationScaffoldViewModel: navigationScaffoldViewModel,
            navigationViewModel: navigationbarViewModel
        ) { 
            rootView
        }
        
        super.init(rootView: wrappedContent)
        
//        self.view.backgroundColor = UIColor.neutralBackground
        
        viewModel.hostingController = self
        viewModel.navigationScaffold = navigationScaffoldViewModel
    }
    
    required init?(coder aDecoder: NSCoder) {
        preconditionFailure("init(coder:) not implemented")
    }
    
    deinit {
        print("💀 \(type(of: self)) deinit\n")
    }
    
}
