//
//  HeroText.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import SwiftUI

struct HeroText: View {

    let title: String
    var titleColor: Color = Color(.label)
    var subTitle: String? = nil
    var subTitleColor: Color = Color(.label)
    var alignment: Alignment = .leading

    var body: some View {
        VStack(alignment: horizontal(from: alignment), spacing: 24) {
            AppText(
                text: title,
                style: .h1(.emphasized),
                textColor: titleColor
            )

            if let subTitle, !subTitle.isEmpty { 
                AppText(
                    text: subTitle,
                    style: .paragraph(.regular),
                    textColor: subTitleColor
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: alignment)
    }
}


// MARK: - Private Helper
private extension HeroText {
    
    func horizontal(from alignment: Alignment) -> HorizontalAlignment {
        switch alignment {
        case .leading: return .leading
        case .center: return .center
        case .trailing: return .trailing
        default: return .leading
        }
    }
    
}

#Preview {
    HeroText(
        title: "NOTHING \nYET._",
        subTitle: "Your day is captured. \nFind the essence in your \nroll.",
        alignment: .leading
    )
}
