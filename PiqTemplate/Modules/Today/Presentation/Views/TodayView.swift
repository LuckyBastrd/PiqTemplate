//
//  TodayView.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import SwiftUI
import Photos
 
struct TodayView: View {
    
    @StateObject var viewModel: TodayViewModel
    @ObservedObject var timeManager = TimeManager.shared
    @ObservedObject var photoManager = PhotoManager.shared
    
    @State private var alertContent: PhotoLibraryAlertContent?
    @State private var showAlert: Bool = false
    @State private var alertBoxYPosition: CGFloat = 0
    
    var body: some View {
        GeometryReader { proxy in
            
            VStack(spacing: 0) {
                if let image = photoManager.croppedImage {
                    PolaroidFrameView(cropAspect: .landscape, containerWidth: proxy.size.width) { 
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    }
                    .onAppear {
                        viewModel.onPageTitleChange(timeManager.currentDateString)
                    }
                } else {
                    emptyStateView()
                }
            }
            .padding(.bottom, AppLayout.Screen.bottomPadding)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .customAlert(isPresented: $showAlert) { 
                if let content = alertContent {
                    makeAlertBoxView(with: content)
                }
            }
            .onAppear {
                photoManager.updateStatusSilent()
            }
        }
    }
}

// MARK: -> Make View
private extension TodayView {
    
    @ViewBuilder
    func emptyStateView() -> some View {
        VStack(spacing: 0) {
            HStack(spacing: 16) {
                AppText(text: "REMAINING", style: .subtitle(.regular))
                
                AppText(text: timeManager.timeString, style: .subtitle(.emphasized))
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            
            Spacer()
            
            VStack(spacing: 32) {
                HeroText(
                    title: "NOTHING YET",
                    subTitle: "Your day is captured. \nFind the essence in your roll."
                ) 
                .readGlobalY { minY in
                    alertBoxYPosition = minY
                }
                
                TextButton(
                    text: "PIQ TODAY",
                    textColor: Color(.systemBackground),
                    buttonStyle: .solid
                ) {
                    mainAction()
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .frame(maxWidth: .infinity)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
    
    func mainAction() {
        if photoManager.canDisplayTodaysRoll {
            viewModel.onPiqTodayTapped()
        } else {
            self.alertContent = photoManager.photoLibraryAlertContent()
            
            showAlert = true
        }
    }
    
    @ViewBuilder
    func makeAlertBoxView(with content: PhotoLibraryAlertContent) -> some View {
        AlertBoxView(
            alertTitle: content.title,
            alertMessage: content.message,
            yPosition: alertBoxYPosition
        ) { 
            TextButton(
                text: content.primaryButtonText,
                textColor: Color(.black),
                buttonStyle: .solid,
                buttonColor: Color(.white),
            ) {
                handleAlertAction(content.actionType)
            }
            
            if content.useCancelButton {
                TextButton(
                    text: "CANCEL",
                    textColor: Color(.white),
                    buttonStyle: .stroke,
                    buttonColor: Color(.white)
                ) {
                    showAlert = false
                }
            }
        }
    }
    
}

// MARK: - Private Helper
private extension TodayView {
    func handleAlertAction(_ action: PhotoLibraryAlertContent.ActionType) {
        switch action {
        case .requestAccess:
            Task {
                let newStatus = await photoManager.requestAccess()
                
                if newStatus == .authorized || newStatus == .limited {
                    viewModel.onPiqTodayTapped()
                    
                    showAlert = false
                } 
                showAlert = false
            }
        case .openSettings:
            photoManager.openAppSettings()
            
            showAlert = true
        case .refresh:
            photoManager.refresh()
            
            if photoManager.canDisplayTodaysRoll {
                viewModel.onPiqTodayTapped()
                
                showAlert = false
            }
        case .dismiss:
            showAlert = false
        }
    }
}

@available(iOS 17.0)
#Preview {
    HostingController(
        rootView: TodayView(
            viewModel: .init()
        ),
        viewModel: .init()
    )
}
