//
//  NavigationScaffold.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

struct NavigationScaffold<Content: View>: View {
    @ObservedObject var navigationScaffoldViewModel: NavigationScaffoldViewModel
    @ObservedObject var navigationBarViewModel: NavigationBarViewModel
    
    let content: () -> Content
    
    @State private var offset: CGFloat = .zero
    @State private var headerPresentationState: HeaderPresentationState = .prominent
    @State private var baseStateThreshold: CGFloat = 0
    @State private var customAlertBox: ItemBox?
    
    init(
        navigationScaffoldViewModel: NavigationScaffoldViewModel,
        navigationViewModel: NavigationBarViewModel,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.navigationScaffoldViewModel = navigationScaffoldViewModel
        self.navigationBarViewModel = navigationViewModel
        self.content = content
    }
    
    var body: some View {
        ZStack(alignment: .top) {                
            Group {
                switch navigationScaffoldViewModel.contentBehavior {
                case .standard:
                    innerContent()
                    
                case .custom:
                    ScrollView {
                        innerContent()
                            .trackOffset(completion: { offset in
                                self.offset = offset.y
                                updateHeaderStateBasedOnScroll(offset: offset.y)
                            }, coordinatorSpace: "content")
                    }
                    .scrollDisabled(!navigationScaffoldViewModel.isContentScrollEnabled)
                    .coordinateSpace(name: "content")
                }
            }
            .zIndex(0)
            .animation(.easeInOut(duration: 0.3), value: navigationScaffoldViewModel.contentBehavior)
            .onPreferenceChange(AlertPreferenceKey.self) { value in
                withAnimation {
                    self.customAlertBox = value
                }
            }
            
            NavigationBarView(
                navigationBarViewModel: navigationBarViewModel,
                headerPresentationState: headerPresentationState
            )
            .offset(y: 0)
            .opacity(navigationScaffoldViewModel.isNavigationBarHidden ? 0 : 1)
            .zIndex(1)
            
            if let box = customAlertBox {
                Color.black
                    .ignoresSafeArea()
                    .zIndex(2)
                    .transition(
                        .asymmetric(
                            insertion: .opacity.animation(.easeInOut(duration: 0.3)),
                            removal: .opacity.animation(.easeInOut(duration: 0.5))
                        )
                    )
                
                box.view
                    .padding(.top, AppLayout.Screen.totalTopArea(navigationScaffoldViewModel.isNavigationBarHidden))
                    .padding(.bottom, AppLayout.Screen.bottomPadding)
                    .padding(.horizontal, AppLayout.Screen.horizontalPadding)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .zIndex(3)
                    .transition(
                        .asymmetric(
                            insertion: .opacity.animation(
                                .timingCurve(0.33, 1.0, 0.68, 1.0, duration: 0.35)
                                .delay(0.15)
                            ),
                            removal: .opacity.animation(
                                .easeInOut(duration: 0.5) 
                            )
                        )
                    )
            }
            
//            #if DEBUG
//            GridOverlay(rows: 0, columns: 4)
//                .ignoresSafeArea()
//                .padding(.horizontal, 24)
//            #endif
        }
    }
    
    @ViewBuilder
    private func innerContent() -> some View {
        VStack(
            spacing: AppLayout.Screen.contentVerticalSpacing(
                navigationBarViewModel.pageTitle.isEmpty
            )
        ) {
            if !navigationBarViewModel.pageTitle.isEmpty {
                AppText(
                    text: navigationBarViewModel.pageTitle,
                    style: .h1(.emphasized),
                    textCase: .uppercase
                )
                .measureHeight(completion: { value in
                    let newThreshold = value
                    
                    guard baseStateThreshold != newThreshold else {
                        return
                    }
                    
                    baseStateThreshold = newThreshold 
                })
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            content()
        }
        .padding(.top, AppLayout.Screen.totalTopArea(navigationScaffoldViewModel.isNavigationBarHidden))
        .padding(.horizontal, AppLayout.Screen.horizontalPadding)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Private Helpers
private extension NavigationScaffold {
    
    func updateHeaderStateBasedOnScroll(offset: CGFloat) {
        if !navigationBarViewModel.pageTitle.isEmpty && baseStateThreshold == 0 {
            return
        }
        
        let compactLimit = -(baseStateThreshold + 20)
        let prominentLimit = compactLimit + (baseStateThreshold - 24)
        
        var nextState: HeaderPresentationState

        if offset < compactLimit {
            nextState = .compact
        } else if offset > prominentLimit {
            nextState = .prominent
        } else {
            nextState = headerPresentationState
        }

        guard nextState != headerPresentationState else {
            return
        }
        
        updateHeaderPresentationState(to: nextState)
    }
    
    func updateHeaderPresentationState(to nextState: HeaderPresentationState) {
        if headerPresentationState != nextState {
            DispatchQueue.main.async {
                headerPresentationState = nextState
            }
        }
    }
    
}

#Preview {
    NavigationScaffold(
        navigationScaffoldViewModel: .init(),
        navigationViewModel: .init()
    ) { 
        TodayView(viewModel: .init())
        .background(.red)
    }
}
