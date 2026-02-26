//
//  ArchiveViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit
import SwiftUI
import Combine

protocol ArchiveNavDelegate: AnyObject {
    func onArchiveSideMenuTapped()
}

class ArchiveViewModel: BaseViewModel, ObservableObject {
    
    weak var navDelegate: ArchiveNavDelegate?
    
}

// MARK: - Actions
extension ArchiveViewModel {
    
    func onSideMenuTapped() {
        navDelegate?.onArchiveSideMenuTapped()
    }
    
}
