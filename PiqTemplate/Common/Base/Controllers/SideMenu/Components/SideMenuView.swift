//
//  SideMenuView.swift
//  PiqTemplate
//
//  Created by Lucky on 24/11/25.
//

import SwiftUI

enum SideMenuEvent {
    case didSelect(SideMenuItem)
    case close
}

struct SideMenuView: View {
    @ObservedObject var navigationBarViewModel: NavigationBarViewModel
    
    var menuItems: [SideMenuItem]
    var currentTag: Int
    var onSelect: (SideMenuItem) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppLayout.Spacing.xl) {
            NavigationBarView(navigationBarViewModel: navigationBarViewModel)
            
            VStack(alignment: .leading, spacing: 16) {
                ForEach(menuItems) { item in
                    SideMenuRow(
                        item: item,
                        isSelected: item.tag == currentTag,
                        action: { onSelect(item) }
                    )
                }
            }
            .padding(.horizontal, AppLayout.Spacing.md)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

import SwiftUI

struct SideMenuRow: View {
    
    var item: SideMenuItem
    var isSelected: Bool
    var action: () -> Void
    
    private var color: Color {
        if isSelected {
            return Color(.label)
        }
        
        return Color(.label).opacity(0.3)
    }
    
    var body: some View {
        Button {
            // Ensure animation occurs if the parent doesn't provide it
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                action()
            }
        } label: {
            HStack(spacing: 16) {
                AppText(
                    text: item.title,
                    style: .title(.emphasized),
                    textColor: color,
                    textCase: .uppercase
                )
                .padding(.top, 13)
                .padding(.bottom, 3)
//                .background(alignment: .bottomLeading) {
//                    Rectangle()
//                        .fill(Color(.label))
//                        .frame(height: 4)
//                        .frame(maxWidth: isSelected ? .infinity : 0, alignment: .leading)
//                }
                .frame(maxWidth: .infinity, alignment: .leading)
//                .measureHeight { value in
//                    print(value)
//                }
            }
            .foregroundColor(Color(.label))
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}


#Preview {
    SideMenuView(
        navigationBarViewModel: .init(),
        menuItems: SideMenuItem.mockData,
        currentTag: 0,
        onSelect: { item in
            print("Selected \(item.title)")
        }
    )
    .background(Color(.systemBackground))
}
