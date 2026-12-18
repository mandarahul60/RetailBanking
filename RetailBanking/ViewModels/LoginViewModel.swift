//
//  LoginViewModel.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    
    private(set) var errorMessage: String?
    
    private let authenticationService: any AuthenticationService
    
    init(authenticationService: any AuthenticationService) {
        self.authenticationService = authenticationService
    }
    
    func login() -> Bool {
        errorMessage = nil
        
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedUsername.isEmpty else {
            errorMessage = "Please enter your username."
            return false
        }
        
        guard !password.isEmpty else {
            errorMessage = "Please enter your password."
            return false
        }
        
        guard authenticationService.authenticate(username: trimmedUsername, password: password) else {
            errorMessage = "Invalid username and password"
            return false
        }
        
        username = ""
        password = ""
        return true
    }
}
