//
//  LoginViewModel.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import Foundation


class LoginViewModel {
    func loginUser(username: String) -> String {
        let role = (username == "Robert") ? "Author" : "Reviewer"
        UserDefaults.standard.set(username, forKey: "username")
        UserDefaults.standard.set(role, forKey: "role")
        return role
    }

    func shouldNavigateToNewsScreen() -> Bool {
        // Check CoreData for articles
        return true // Simplified
    }
}
