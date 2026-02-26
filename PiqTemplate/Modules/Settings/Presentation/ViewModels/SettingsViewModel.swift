//
//  SettingsViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI
import Combine

protocol SettingsNavDelegate: AnyObject {
    func onSettingsSideMenuTapped()
}

class SettingsViewModel: BaseViewModel, ObservableObject {
    
    weak var navDelegate: SettingsNavDelegate?
    
}

// MARK: - Actions
extension SettingsViewModel {
    
    func onSideMenuTapped() {
        navDelegate?.onSettingsSideMenuTapped()
    }
    
}
