//
//  SideMenuToggleButton.swift
//  PiqTemplate
//
//  Created by Lucky on 24/11/25.
//

import SwiftUI

struct SideMenuToggleButton: View {
    
    @ObservedObject var viewModel: SideMenuViewModel

    var body: some View {
        Button {
            withAnimation(.snappy(duration: 0.3, extraBounce: 0)) {
                viewModel.toggle()
            }
        } label: {
            Image("hamburger.fill")
                .frame(maxWidth: 48, maxHeight: 48)
                .imageScale(.large)
                .font(.system(size: 28, weight: .black))
                .contentShape(Rectangle())
                .foregroundStyle(.red)
        }
    }
}



#Preview {
    SideMenuToggleButton(viewModel: .init())
}
