//
//  TodayRollViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import UIKit
import SwiftUI
import Combine

protocol TodayRollNavDelegate: AnyObject {
    func onTodayRollImageSelected()
    func onTodayRollBackTapped()
}

class TodayRollViewModel: BaseViewModel, ObservableObject {
    weak var navDelegate: TodayRollNavDelegate?
}

// MARK: - Actions
extension TodayRollViewModel {
    
    func onImageSelected() {
        navDelegate?.onTodayRollImageSelected()
    }
    
}
