//
//  PolaroidFrameView.swift
//  PiqTemplate
//
//  Created by Lucky on 04/12/25.
//

import SwiftUI

struct PolaroidFrameView<Content: View>: View {
    
    var cropAspect: CropAspect
    var containerWidth: CGFloat
    var content: Content
    
    init(
        cropAspect: CropAspect,
        containerWidth: CGFloat,
        @ViewBuilder content: () -> Content
    ) {
        self.cropAspect = cropAspect
        self.containerWidth = containerWidth
        self.content = content()
    }
    
    var body: some View {
        let size = cropAspect.size(availableWidth: containerWidth)
        
        VStack(spacing: 0) {
            content
                .padding(.vertical, 8)
                .frame(width: size.width, height: size.height)
//                .clipped()
            
            HStack(spacing: 0) { 
                Text("Photo")
                    .font(.caption)
                    .padding(.leading, 4)
                    .foregroundStyle(Color(.black))
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
            .frame(maxWidth: .infinity)
            .frame(height: 40)
            .background(Color.red)
        }
//        .background(Color.white)
        .background(Color.green)
    }
}
