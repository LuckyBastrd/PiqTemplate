//
//  MonthViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI
import Combine

protocol MonthNavDelegate: AnyObject {
    func onMonthSideMenuTapped()
}

class MonthViewModel: BaseViewModel, ObservableObject {
    
    weak var navDelegate: MonthNavDelegate?
    
}

// MARK: - Actions
extension MonthViewModel {
    
    func onSideMenuTapped() {
        navDelegate?.onMonthSideMenuTapped()
    }
    
}
