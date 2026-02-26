//
//  TodayViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI
import Combine

protocol TodayNavDelegate: AnyObject {
    func onTodaySideMenuTapped()
    func onTodayPiqTodayTapped()
}

protocol TodayViewModelDelegate: AnyObject {
    func onTodayPageTitleChange(_ newTitle: String)
}

class TodayViewModel: BaseViewModel, ObservableObject {
    
    weak var navDelegate: TodayNavDelegate?
    weak var uiDelegate: TodayViewModelDelegate?
    
}

// MARK: - Actions
extension TodayViewModel {
    
    func onPageTitleChange(_ newTitle: String) {
        uiDelegate?.onTodayPageTitleChange(newTitle)
    }
    
    func onPiqTodayTapped() {
        navDelegate?.onTodayPiqTodayTapped()
    }
    
}
