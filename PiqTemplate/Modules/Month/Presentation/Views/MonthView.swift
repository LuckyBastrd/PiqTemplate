//
//  MonthView.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import SwiftUI
import PhotosUI

struct MonthView: View {
    
    @StateObject var viewModel: MonthViewModel
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: Image?
    
    var body: some View {
        VStack(spacing: 0) {
            PhotosPicker(selection: $selectedItem, matching: .images) {
                Label("Select Photo", systemImage: "photo")
            }
            
            Text("Month View")
                .font(.largeTitle)
        }
        .padding(.bottom, AppLayout.Screen.bottomPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

@available(iOS 17.0)
#Preview {
    HostingController(rootView: MonthView(viewModel: .init()), viewModel: .init())
}
