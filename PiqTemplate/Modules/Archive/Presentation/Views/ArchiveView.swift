//
//  ArchiveView.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import SwiftUI

struct ArchiveView: View {
    
    @StateObject var viewModel: ArchiveViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Arhive View")
                .font(.largeTitle)
        }
        .padding(.bottom, AppLayout.Screen.bottomPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

#Preview {
    ArchiveView(viewModel: .init())
}
