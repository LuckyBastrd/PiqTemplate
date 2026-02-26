//
//  LayoutGuide.swift
//  PiqTemplate
//
//  Created by Lucky on 01/12/25.
//

import SwiftUI

struct LayoutGuide<Content: View>: View {
    
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        // FIX: Remove 'alignment: .top' here.
        // Let ZStack default to 'center' so your content stays in the middle.
        ZStack {
            
            // 1. CONTENT LAYER
            content
            
            // 2. GRID LAYER
            ZStack {
                // Columns
                HStack(spacing: 16) {
                    ForEach(0..<4) { _ in
                        Rectangle().fill(.red.opacity(0.1))
                    }
                }
                .padding(.horizontal, 24)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Rows (Loop 1000)
                VStack(spacing: 8) {
                    ForEach(0..<1000) { _ in
                        Divider()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            .allowsHitTesting(false)
        }
        .ignoresSafeArea()
    }
}

struct GridOverlay: View {
    let rows: Int
    let columns: Int
    
    // Config
    let columnGutter: CGFloat = 16
    let columnColor: Color = .red
    
    let rowHeight: CGFloat = 0.1   // <--- FIXED HEIGHT (Thickness)
    let rowColor: Color = .blue
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                
                // 1. Vertical Columns (Red Rectangles)
                // (Logic remains the same: Fixed Gutter, Flexible Width)
                Path { path in
                    let totalColGutter = columnGutter * CGFloat(columns - 1)
                    let usableWidth = geometry.size.width - totalColGutter
                    let colWidth = usableWidth / CGFloat(columns)
                    
                    for i in 0..<columns {
                        let x = CGFloat(i) * (colWidth + columnGutter)
                        let rect = CGRect(x: x, y: 0, width: colWidth, height: geometry.size.height)
                        path.addRect(rect)
                    }
                }
                .fill(columnColor.opacity(0.2))
                
                // 2. Horizontal Rows (Thin Lines)
                // (New Logic: Fixed Height, Flexible Gutter to fill screen)
                Path { path in
                    if rows > 1 {
                        // Calculate how much space is left after drawing all the 0.1 lines
                        let totalFixedPart = CGFloat(rows) * rowHeight
                        let remainingSpace = geometry.size.height - totalFixedPart
                        
                        // Calculate the new gap needed to spread them evenly
                        let dynamicGutter = remainingSpace / CGFloat(rows - 1)
                        
                        for i in 0..<rows {
                            // Y = index * (size of line + size of gap)
                            let y = CGFloat(i) * (rowHeight + dynamicGutter)
                            
                            let rect = CGRect(
                                x: 0,
                                y: y,
                                width: geometry.size.width,
                                height: rowHeight // Uses the 0.1 fixed height
                            )
                            path.addRect(rect)
                        }
                    }
                }
                .fill(rowColor) // Removed opacity so the thin line is visible
            }
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    LayoutGuide {
        // This text will now appear in the CENTER of the screen
        Text("Hello World")
            .font(.largeTitle)
            .bold()
            .padding()
            .background(.yellow)
    }
}
