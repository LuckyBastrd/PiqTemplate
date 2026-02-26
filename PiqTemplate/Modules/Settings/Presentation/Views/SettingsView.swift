//
//  SettingsView.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import SwiftUI

struct SettingsView: View {
    
    @StateObject var viewModel: SettingsViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Settings View")
                .font(.largeTitle)
        }
        .padding(.bottom, AppLayout.Screen.bottomPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

#Preview {
    SettingsView(viewModel: .init())
}
