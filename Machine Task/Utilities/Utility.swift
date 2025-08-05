//
//  Utility.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import Foundation
import UIKit


struct Utility {
    
    
//    static func showAlert(_ message: String) {
//        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "OK", style: .default))
//        present(alert, animated: true)
//    }
    
    static func showAlert(on viewController: UIViewController, title: String, message: String) {
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            viewController.present(alert, animated: true)
        }
    
    
    
}
