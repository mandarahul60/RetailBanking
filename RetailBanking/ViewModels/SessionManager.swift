//
//  SessionManager.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

@MainActor
@Observable
final class SessionManager {
    
    private(set) var isLoggedIn = false
    
    func login(){
        isLoggedIn = true
    }
    
    func logout(){
        isLoggedIn = false
    }
}
