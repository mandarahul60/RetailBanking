//
//  MockAuthenticationService.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

struct MockAuthenticationService: AuthenticationService {
    func authenticate(username: String, password: String) -> Bool {
        username == "testuser" && password == "Password123"
    }
}
