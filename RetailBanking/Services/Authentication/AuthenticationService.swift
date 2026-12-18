//
//  AuthenticationService.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

protocol AuthenticationService {
    func authenticate(username: String, password: String) -> Bool
}
