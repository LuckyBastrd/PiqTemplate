//
//  ImageCropHostingController.swift
//  PiqTemplate
//
//  Created by Lucky on 10/12/25.
//


import UIKit
import SwiftUI

class ImageCropEditorHostingController: HostingController<ImageCropEditorView, ImageCropEditorViewModel> {}

// MARK: - Lifecycle
extension ImageCropEditorHostingController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
}

// MARK: - View Setup/Configuration
private extension ImageCropEditorHostingController {
    
    func setupViews() {
        
        customNavigationItem.isTitleHidden = true
        
        customNavigationItem.leftBarButtonItem = .item({
            IconButton(icon: .xmark) { [weak self] in
                self?.onDissmiss()
            }
        })
        
    }
    
}

// MARK: - Actions
extension ImageCropEditorHostingController {
    
    func onDissmiss() {
        viewModel.navDelegate?.onImageCropEditorDismiss()
    }
    
}
