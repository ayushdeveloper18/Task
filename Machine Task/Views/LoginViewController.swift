//
//  ViewController.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var usernameTextField: UITextField!

    @IBOutlet weak var loginButton: UIButton!
    
    @IBOutlet weak var syncButton: UIButton!
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        applyCornerRadius()
        
    }
    
    private func applyCornerRadius() {
        loginButton.applyCornerRadius(10)
        syncButton.applyCornerRadius(10)
    }
    
    
    @IBAction func loginButtonTapped(_ sender: UIButton) {
      
//
//
//
//        guard let username = usernameTextField.text, !username.isEmpty else { return }
//
//        let role = viewModel.loginUser(username: username)
//
//        if viewModel.shouldNavigateToNewsScreen() {
//            // Navigate to News Screen
//            let vc = storyboard?.instantiateViewController(withIdentifier: "NewsViewController") as! NewsViewController
//            vc.userRole = role
//            navigationController?.pushViewController(vc, animated: true)
//        } else {
//          Utility.showAlert(on: self, title: "OK", message: "Please sync the app.")
//        }
        
        guard let username = usernameTextField.text, !username.isEmpty else {
                 Utility.showAlert(on: self, title: "Error", message: "Username is required.")
                 return
             }

             let viewModel = LoginViewModel()
             let role = viewModel.loginUser(username: username)

             if viewModel.shouldNavigateToNewsScreen() {
                 // Navigate to News Screen
                 if let vc = storyboard?.instantiateViewController(withIdentifier: "NewsViewController") as? NewsViewController {
                     vc.userRole = role
                     navigationController?.pushViewController(vc, animated: true)
                 }
             } else {
                 Utility.showAlert(on: self, title: "Alert", message: "Please sync the app.")
             }
         }
    

    @IBAction func syncButtonTapped(_ sender: UIButton) {
       
        guard Reachability.isConnectedToNetwork() else {
            Utility.showAlert(on: self, title: "OK", message: "You are offline. Sync not available.")
            return
        }

//        MockAPIService.shared.fetchArticleMetadata { articles in
//            for article in articles {
//                MockAPIService.shared.fetchArticleDetail(id: article.id) { detail in
//                    // Save to CoreData
//                }
//            }
//        }
    
        MockAPIService.shared.fetchArticles { details, metadata in
               for data in metadata {
                   if let matchingDetail = details.first(where: { $0.articleId == data.articleId }) {
                       CoreDataManager.shared.saveArticle(detail: matchingDetail, metadata: data)
                   }
               }
               print("✅ Synced & saved to CoreData")
           }

    }
    
    


}

