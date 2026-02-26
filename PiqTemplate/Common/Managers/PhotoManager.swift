//
//  PhotoManager.swift
//  PiqTemplate
//
//  Created by Lucky on 07/12/25.
//

import SwiftUI
import Combine
import Photos
import PhotosUI

@MainActor
final class PhotoManager: NSObject, ObservableObject {
    static let shared = PhotoManager()
    
    // MARK: - Autorization Status
    @Published var authorizationStatus: PHAuthorizationStatus = .notDetermined
    @Published var isRefreshing: Bool = false
    @Published var isTodayGalleryEmpty: Bool = true
    
    // Store single selected image
    @Published var todayPhotos: [PHAsset] = []
    @Published var selectedImage: UIImage?
    @Published var selectedAsset: PHAsset?
    
    // MARK: - For image after Cropped
    @Published var croppedImage: UIImage?
    @Published private var lastActiveAspect: CropAspect = .landscape
    
    private var currentFetchResult: PHFetchResult<PHAsset>?
    
    var canDisplayTodaysRoll: Bool {
        switch authorizationStatus {
        case .limited:
            return true
        case .authorized:
            return !isTodayGalleryEmpty
        default:
            return false
        }
    }
    
    private override init() {
        super.init()
    }
    
    deinit {
        PHPhotoLibrary.shared().unregisterChangeObserver(self)
    }
    
    func photoLibraryAlertContent() -> PhotoLibraryAlertContent {
        return PhotoLibraryAlertContent(status: authorizationStatus, isTodayGalleryEmpty: isTodayGalleryEmpty)
    }
    
    // MARK: - Permission Management
    func updateStatusSilent() {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        self.authorizationStatus = status
        
        if status == .authorized || status == .limited {
            fetchTodayPhotos()
            PHPhotoLibrary.shared().register(self)
        } else {
            PHPhotoLibrary.shared().unregisterChangeObserver(self)
        }
    }
    
    func requestAccess() async -> PHAuthorizationStatus {
        return await withCheckedContinuation { continuation in
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { newStatus in
                Task { @MainActor in
                    self.authorizationStatus = newStatus
                    if newStatus == .authorized || newStatus == .limited {
                        self.fetchTodayPhotos()
                        PHPhotoLibrary.shared().register(self)
                    }
                    continuation.resume(returning: newStatus)
                }
            }
        }
    }
    
    /// Open app settings - use this when permission is denied or restricted
    func openAppSettings() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else {
            return
        }
        
        if UIApplication.shared.canOpenURL(settingsURL) {
            UIApplication.shared.open(settingsURL)
        }
    }
    
    /// Present limited library picker - use this when permission is limited
    func presentLimitedLibraryPicker(from viewController: UIViewController) {
        PHPhotoLibrary.shared().presentLimitedLibraryPicker(from: viewController)
    }
    
    // MARK: - Refresh
    func refresh() {
        guard !isRefreshing else { return }
        
        isRefreshing = true
        fetchTodayPhotos()
        
        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: 500_000_000)
            self?.isRefreshing = false
        }
    }
    
    // MARK: - Selection Management
    func clearSelection() {
        selectedImage = nil
        selectedAsset = nil
    }
    
    func clearAssetSelection() {
        selectedAsset = nil
    }
    
    func clearImageSelection() {
        selectedImage = nil
    }
    
    func toggleSelection(for asset: PHAsset) {
        if isImageSelected(asset: asset) {
            clearSelection()
        } else {
            selectedAsset = asset
            
            getImage(from: asset) { [weak self] image in
                guard let self = self,
                      self.selectedAsset?.localIdentifier == asset.localIdentifier else {
                    return
                }
                self.selectedImage = image
            }
        }
    }
    
    func isImageSelected(asset: PHAsset) -> Bool {
        return selectedAsset?.localIdentifier == asset.localIdentifier
    }
    
    // MARK: - Photo Fetching
    func fetchTodayPhotos() {
        let calendar = Calendar.current
        let now = Date()
        
        guard let startOfDay = calendar.startOfDay(for: now) as Date?,
              let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) else {
            return
        }
        
        let fetchOptions = PHFetchOptions()
        fetchOptions.predicate = NSPredicate(
            format: "creationDate >= %@ AND creationDate < %@",
            startOfDay as NSDate,
            endOfDay as NSDate
        )
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        
        // 1. Fetch the assets
        let assets = PHAsset.fetchAssets(with: .image, options: fetchOptions)
        
        // 2. Store the result for the observer to use later
        self.currentFetchResult = assets
        
        // 3. Convert to Array for SwiftUI
        var photos: [PHAsset] = []
        assets.enumerateObjects { asset, _, _ in
            photos.append(asset)
        }
        
        self.todayPhotos = photos
        self.isTodayGalleryEmpty = photos.isEmpty
    }
    
    func getImage(from asset: PHAsset, progressHandler: ((Double) -> Void)? = nil, completion: @escaping (UIImage?) -> Void) {
        let manager = PHImageManager.default()
        let options = PHImageRequestOptions()
        options.isSynchronous = false
        options.deliveryMode = .highQualityFormat
        options.isNetworkAccessAllowed = true
        options.resizeMode = .none
        
        options.progressHandler = { progress, error, _, _ in
            Task { @MainActor in
                progressHandler?(progress)
            }
        }
        
        manager.requestImage(
            for: asset,
            targetSize: PHImageManagerMaximumSize,
            contentMode: .aspectFit,
            options: options
        ) { image, _ in
            Task { @MainActor in
                completion(image)
            }
        }
    }
}

// MARK: - PHPhotoLibraryChangeObserver
extension PhotoManager: PHPhotoLibraryChangeObserver {
    nonisolated func photoLibraryDidChange(_ changeInstance: PHChange) {
        Task { @MainActor [weak self] in
            guard let self = self else { return }
            
            // --- 1. HANDLE SELECTED ASSET DELETION ---
            if let currentSelected = self.selectedAsset {
                // Ask: Did anything happen to the currently selected photo?
                if let objectChanges = changeInstance.changeDetails(for: currentSelected) {
                    if objectChanges.objectWasDeleted {
                        self.clearSelection()
                    }
                }
            }
            
            // --- 2. HANDLE GRID UPDATES ---
            
            // Check if we have a previous fetch to compare against
            guard let previousFetch = self.currentFetchResult else {
                self.fetchTodayPhotos()
                return
            }
            
            // Check if changes actually affect our specific "Today" fetch
            // If the change is outside our predicate (e.g. older photo), this returns nil
            guard let changes = changeInstance.changeDetails(for: previousFetch) else {
                return
            }
            
            // Update internal storage with the optimized result
            self.currentFetchResult = changes.fetchResultAfterChanges
            
            // Update the array for the UI
            var newPhotos: [PHAsset] = []
            changes.fetchResultAfterChanges.enumerateObjects { asset, _, _ in
                newPhotos.append(asset)
            }
            
            self.todayPhotos = newPhotos
            self.isTodayGalleryEmpty = newPhotos.isEmpty
        }
    }
}

import Photos

struct PhotoLibraryAlertContent {
    let title: String
    let message: String
    let primaryButtonText: String
    let useCancelButton: Bool
    let actionType: ActionType

    enum ActionType {
        case requestAccess
        case openSettings
        case refresh
        case dismiss
    }
    
    init(status: PHAuthorizationStatus, isTodayGalleryEmpty: Bool) {
        switch status {
            
        case .notDetermined:
            self.title = "PERMISSION NEEDED"
            self.message = "We need access to your library to help you pick your best shots."
            self.primaryButtonText = "ALLOW ACCESS"
            self.useCancelButton = true
            self.actionType = .requestAccess
            
        case .denied:
            self.title = "LOCKED"
            self.message = 
            """
            We cannot PIQ blindly.
            The Photo Library is locked.
            Enable access in Settings to proceed.
            """
            self.primaryButtonText = "UNLOCK"
            self.useCancelButton = true
            self.actionType = .openSettings
            
        case .restricted:
            self.title = "RESTRICTED"
            self.message = 
            """
            Photo input is fully disabled.
            System restrictions applied.
            Blocked by Profiles or Parental Controls.
            """
            self.primaryButtonText = "OK."
            self.useCancelButton = false
            self.actionType = .dismiss
            
        case .authorized, .limited:
            
            if isTodayGalleryEmpty {
                self.title = "NO PIQ YET"
                self.primaryButtonText = "REFRESH"
                self.useCancelButton = true
                self.actionType = .refresh
                self.message =
                """
                The day hasn’t rolled its scene yet. 
                Capture the frames that matter.
                """
                
            } else {
                self.title = ""
                self.message = ""
                self.primaryButtonText = ""
                self.useCancelButton = false
                self.actionType = .dismiss
            }
            
        @unknown default:
            self.title = "UNKNOWN ERROR"
            self.message = "An unknown permission status occurred."
            self.primaryButtonText = "OK"
            self.useCancelButton = false
            self.actionType = .dismiss
        }
    }
}
