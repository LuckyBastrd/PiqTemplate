//
//  NavigationScaffoldConfigurable.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import SwiftUI

protocol NavigationScaffoldConfigurable: UIViewController {
    var navigationScaffold: NavigationScaffoldViewModel { get }
    var customNavigationItem: NavigationBarViewModel { get }
}
