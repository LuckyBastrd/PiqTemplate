//
//  MainCoordinatorPreview.swift
//  PiqTemplate
//
//  Created by Lucky on 19/11/25.
//

import SwiftUI

struct MainCoordinatorPreview: UIViewControllerRepresentable {
    
    func makeUIViewController(context: Context) -> NavigationController {
        // 1. Create the root presenter (UINavigationController)
        let rootPresenter = NavigationController()
        
        // 2. Initialize and start the MainCoordinator, which builds the whole structure.
        let coordinator = MainCoordinator(presenter: rootPresenter)
        coordinator.start()
        
        // Note: The coordinator must be retained so it doesn't get deallocated
        // immediately, destroying the view controllers it manages.
        // In a real app, this would be done by the AppDelegate/SceneDelegate.
        // For the preview, we store it in the context environment to keep it alive.
        context.coordinator.mainCoordinator = coordinator

        return rootPresenter
    }
    
    func updateUIViewController(_ uiViewController: NavigationController, context: Context) {
        // No updates needed for this static preview
    }
    
    // Coordinator class to retain the MainCoordinator instance
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator {
        var mainCoordinator: MainCoordinator?
    }
}

// MARK: - 8. SWIFTUI PREVIEW

#Preview {
    MainCoordinatorPreview()
        .ignoresSafeArea()
}
