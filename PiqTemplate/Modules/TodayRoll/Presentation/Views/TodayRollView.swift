//
//  TodayRollView.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import SwiftUI

struct TodayRollView: View {
    
    @StateObject var viewModel: TodayRollViewModel
    @ObservedObject var photoManager = PhotoManager.shared
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible())
    ]
    
    @State private var showAlertBox: Bool = false
    @State private var alertBoxYPosition: CGFloat = 0
    
    var body: some View {
        VStack(spacing: 8) {            
            HStack(spacing: 16) {
                Rectangle()
                    .fill(Color(.label))
                    .frame(maxWidth: .infinity)
                    .frame(height: 1)
                
                TextButton(
                    text: "[ ADD PIQ ]",
                    textColor: Color(.label),
                    buttonStyle: .text
                ) { 
                    showAlertBox = true
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        showAlertBox = false
                        
                        presentLimitedLibraryPicker()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 24)
            .readGlobalY { minY in
                alertBoxYPosition = minY
            }
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(photoManager.todayPhotos, id: \.localIdentifier) { asset in
                        PhotoFrame(asset: asset)
                            .aspectRatio(1, contentMode: .fill)
                        .onTapGesture {
                            playSelectionHaptic()
                            
                            photoManager.toggleSelection(for: asset)
                            
                            viewModel.onImageSelected()
                        }
                    }
                }
                .padding(.bottom, AppLayout.Screen.bottomPadding)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .customAlert(isPresented: $showAlertBox) { 
            AlertBoxView(
                alertTitle: "TODAY ONLY",
                yPosition: alertBoxYPosition
            )
        }
    }
    
    private func presentLimitedLibraryPicker() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let viewController = windowScene.windows.first?.rootViewController else {
            return
        }
        
        photoManager.presentLimitedLibraryPicker(from: viewController)
    }
}


import SwiftUI
import Photos

struct PhotoFrame: View {
    
    @ObservedObject var manager = PhotoManager.shared
    
    let asset: PHAsset
    
    @State private var image: UIImage?
    
    private var isSelected: Bool {
        manager.isImageSelected(asset: asset)
    }
    
    private let shimmerConfig = ShimmerConfig(
        tint: Color.gray.opacity(0.2),
        highlight: Color.white,
        blur: 5,
        highlightOpacity: 0.5,
        speed: 1.5
    )
    
    var body: some View {
        ZStack {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.1))
                    .shimmer(shimmerConfig)
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .clipped()
        .overlay {
            if isSelected {
                RoundedRectangle(cornerRadius: 0)
                    .strokeBorder(Color(.label), lineWidth: 2)
            }
        }
        .contentShape(Rectangle())
        .onAppear {
            loadImage()
        }
        .onDisappear {
            image = nil
        }
    }
}

// MARK: - Private Helper
private extension PhotoFrame {
    
    func loadImage() {
        PhotoManager.shared.getImage(from: asset) { img in
            withAnimation(.easeInOut(duration: 0.2)) {
                self.image = img
            }
        }
    }
    
}

@available(iOS 17.0)
#Preview {
    TodayRollHostingController(
        rootView: TodayRollView(
            viewModel: .init()
        ),
        viewModel: .init()
    )
}
