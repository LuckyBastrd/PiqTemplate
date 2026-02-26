//
//  ImageCropEditorViewModel.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import UIKit
import SwiftUI
import Combine

protocol ImageCropEditorNavDelegate: AnyObject {
    func onImageCropEditorComplete()
    func onImageCropEditorDismiss()
} 

class ImageCropEditorViewModel: BaseViewModel, ObservableObject {
    weak var navDelegate: ImageCropEditorNavDelegate?
}

// MARK: - Actions
extension ImageCropEditorViewModel {
    
    func onComplete() {
        navDelegate?.onImageCropEditorComplete()
    }
    
}
