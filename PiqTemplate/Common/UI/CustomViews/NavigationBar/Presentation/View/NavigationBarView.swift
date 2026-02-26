//
//  NavigationBarView.swift
//  PiqTemplate
//
//  Created by Lucky on 23/11/25.
//

import SwiftUI

struct NavigationBarView: View {
    
    @ObservedObject var viewModel: NavigationBarViewModel
    private let headerPresentationState: HeaderPresentationState
    
    @State private var leadingWidth: CGFloat = 0
    @State private var trailingWidth: CGFloat = 0
    
    @State private var isLeadingExceeded = false
    @State private var isTrailingExceeded = false

    private let maxHeight: CGFloat = 48
    private let maxWidth: CGFloat = 48
    
    private let maxButtonCount: Int = 2
    private let buttonSpacing: CGFloat = 8
    
    private var sideWidth: CGFloat {
        max(leadingWidth, trailingWidth)
    }
    
    private var maxSideSize: CGSize {
        let width = CGFloat(maxButtonCount) * maxWidth + CGFloat(maxButtonCount - 1) * buttonSpacing
        
        let height = maxHeight
        
        return CGSize(width: width, height: height)
    }
    
    init(
        navigationBarViewModel: NavigationBarViewModel,
        headerPresentationState: HeaderPresentationState = .compact
    ) {
        self.viewModel = navigationBarViewModel
        self.headerPresentationState = headerPresentationState
    }
    
    var body: some View {
        HStack(alignment: .center, spacing: 8) {
            configureLeadingToolbarItems()
//                .debugBackground(.green)
            
            configureCentreToolbarItems()
//                .debugBackground(.green)
            
            configureTrailingToolbarItems()
//                .debugBackground(.blue)
        }
//        .debugBackground(.blue)
        .padding(.vertical, AppLayout.NavigationBar.verticalPadding)
        .padding(.horizontal, AppLayout.Screen.horizontalPadding)
        .frame(maxWidth: .infinity, maxHeight: AppLayout.NavigationBar.height)
//        .debugBackground(.red)
        .foregroundStyle(Color(.label))
        .background(Color(.systemBackground))
//        .animation(
//            viewModel.navigationBarBackgroundStyle == .solid 
//            ? nil 
//            : .easeInOut(duration: 0.7), value: headerPresentationState
//        )
    }
}


// MARK: - Setup Leading Toolbar Items
private extension NavigationBarView {
    @ViewBuilder
    func configureLeadingToolbarItems() -> some View {
        HStack(spacing: 8) {
            if !viewModel.leftBarButtonItems.isEmpty {
                ForEach(viewModel.leftBarButtonItems) { item in
                    item.view
                }
            } else if let item = viewModel.leftBarButtonItem {
                item.view
            }
        }
        .measureSize(
            maxWidth: maxSideSize.width,
            maxHeight: maxSideSize.height,
            onChange: { size in
                leadingWidth = size.width
                isLeadingExceeded = false
            }, onExceed: { size in
                assertToolbarSizeValid(customToolbarPlacement: .leading, currentSideSize: size)
                isLeadingExceeded = true
            }
        )
        .frame(maxWidth: sideWidth, maxHeight: maxSideSize.height, alignment: .leading)
        .background(isLeadingExceeded ? Color.red.opacity(0.3) : .clear)
    }
}

// MARK: - Setup Centre Toolbar Items
private extension NavigationBarView {
    @ViewBuilder
    func configureCentreToolbarItems() -> some View {
        ZStack {
            if !viewModel.isTitleHidden {
                if headerPresentationState == .compact && viewModel.pageTitleMode == .migrating {
                    AppText(
                        text: viewModel.pageTitle,
                        style: .h3(.emphasized),
                        alignment: .center
                    )
                    .id("Title-\(viewModel.pageTitle)")
                    .transition(.driftFromBottom) 
                } else {
                    AppText(
                        text: "PIQ",
                        style: .h3(.emphasized),
                        alignment: .center
                    )
                    .id("PIQ-Logo")
                    .transition(.driftFromTop) 
                }
            }
        }
        .padding(8)
        .frame(maxWidth: .infinity, maxHeight: maxHeight, alignment: .center)
        .animation(.easeInOut(duration: 0.5), value: headerPresentationState)
    }
}

// MARK: - Setup Trailing Toolbar Items
private extension NavigationBarView {
    @ViewBuilder
    func configureTrailingToolbarItems() -> some View {
        HStack(spacing: 8) {
            if !viewModel.rightBarButtonItems.isEmpty {
                ForEach(viewModel.rightBarButtonItems) { item in
                    item.view
                }
            } else if let item = viewModel.rightBarButtonItem {
                item.view
            }
        }
        .measureSize(
            maxWidth: maxSideSize.width,
            maxHeight: maxSideSize.height,
            onChange: { size in
                trailingWidth = size.width
                isTrailingExceeded = false
            }, onExceed: { size in
                assertToolbarSizeValid(customToolbarPlacement: .trailing, currentSideSize: size)
                isTrailingExceeded = true
            }
        )
        .frame(maxWidth: sideWidth, maxHeight: maxSideSize.height, alignment: .center)
        .background(isTrailingExceeded ? Color.red.opacity(0.3) : .clear)
    }
}

// MARK: - Private helper
private extension NavigationBarView {
    
    private func assertToolbarSizeValid(
        customToolbarPlacement: CustomToolbarPlacement,
        currentSideSize: CGSize
    ) {
        if let errorMessage = ToolbarValidator.validateSize(
            customToolbarPlacement: customToolbarPlacement,
            currentSideSize: currentSideSize,
            maxSideSize: maxSideSize,
            standardButtonWidth: maxWidth,
            standardButtonHeight: maxHeight
        ) {
            assertionFailure(errorMessage)
        }
    }
    
}

#Preview {
    NavigationBarView(
        navigationBarViewModel: .init(),
        headerPresentationState: .prominent
    )
}
