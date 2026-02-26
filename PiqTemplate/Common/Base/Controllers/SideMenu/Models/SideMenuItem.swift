//
//  SideMenuItem.swift
//  PiqTemplate
//
//  Created by Lucky on 24/11/25.
//

import UIKit

class SideMenuItem: Identifiable {
    let id = UUID()
    let title: String
    let tag: Int

    init(title: String, tag: Int) {
        self.title = title
        self.tag = tag
    }
}

extension UIViewController {
    private static var sideMenuItemKey: UInt8 = 0
    
    var sideMenuItem: SideMenuItem? {
        get {
            return objc_getAssociatedObject(self, &UIViewController.sideMenuItemKey) as? SideMenuItem
        }
        set {
            objc_setAssociatedObject(self, &UIViewController.sideMenuItemKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
}

extension SideMenuItem {
    static var mockData: [SideMenuItem] {
        [
            SideMenuItem(
                title: "Today",
                tag: 0
            ),
            SideMenuItem(
                title: "Month",
                tag: 1
            ),
            SideMenuItem(
                title: "Collections",
                tag: 2
            ),
            SideMenuItem(
                title: "Settings",
                tag: 3
            ),
//            SideMenuItem(
//                title: "Settings",
//                unselectedIcon: UIImage(systemName: "gearshape"),
//                selectedIcon: UIImage(systemName: "gearshape.fill"),
//                position: .bottom,
//                tag: 3
//            ),
//            SideMenuItem(
//                title: "Logout",
//                unselectedIcon: UIImage(systemName: "arrowshape.turn.up.left"),
//                selectedIcon: UIImage(systemName: "arrowshape.turn.up.left.fill"),
//                position: .bottom,
//                tag: 4
//            )
        ]
    }
}
