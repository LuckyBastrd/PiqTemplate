//
//  AlertBoxView.swift
//  PiqTemplate
//
//  Created by Lucky on 05/12/25.
//

import SwiftUI

struct AlertBoxView: View {
    
    let alertTitle: String
    let alertMessage: String?
    let yPosition: CGFloat
    var actionButtons: [ItemBox]
    
    @State private var calculatedOffset: CGFloat = 0
    
    init(
        alertTitle: String,
        alertMessage: String? = nil,
        yPosition: CGFloat = 0,
        @ItemBoxBuilder actionButtons: () -> [ItemBox]
    ) {
        self.alertTitle = alertTitle
        self.alertMessage = alertMessage
        self.yPosition = yPosition
        self.actionButtons = actionButtons()
    }

    init(
        alertTitle: String,
        alertMessage: String? = nil,
        yPosition: CGFloat = 0
    ) {
        self.alertTitle = alertTitle
        self.alertMessage = alertMessage
        self.yPosition = yPosition
        self.actionButtons = []
    }
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                VStack(spacing: 32) {
                    HeroText(
                        title: alertTitle,
                        titleColor: Color(.white),
                        subTitle: alertMessage,
                        subTitleColor: Color(.white)
                    )
                    
                    VStack(alignment: .trailing, spacing: 16) {
                        if !actionButtons.isEmpty {
                            ForEach(Array(actionButtons.enumerated()), id: \.offset) { _, item in
                                item.view
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .offset(y: calculatedOffset)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .onAppear {
                self.calculatedOffset = calculateStableOffset(
                    currentGlobalY: geometry.frame(in: .global).minY
                )
            }
        }
    }
    
    func calculateStableOffset(currentGlobalY: CGFloat) -> CGFloat {
        if yPosition == 0 {
            return 0
        }
        
        return yPosition - currentGlobalY
    }
}

#Preview { 
    AlertBoxView(alertTitle: "Alert", alertMessage: "WARNING") { 
        TextButton(
            text: "LOREM IPSUM",
            textColor: Color(.systemBackground),
            buttonStyle: .solid
        ) {
            //
        }
        
        TextButton(
            text: "LOREM",
            textColor: Color(.white),
            buttonStyle: .stroke,
            buttonColor: Color(.white)
        ) {
            //
        }
    }
}
