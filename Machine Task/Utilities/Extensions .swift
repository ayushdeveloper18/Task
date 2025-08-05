//
//  Extensions .swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//


import UIKit

extension UIButton {
    func applyCornerRadius(_ radius: CGFloat) {
        self.layer.cornerRadius = radius
        self.clipsToBounds = true
    }
}
