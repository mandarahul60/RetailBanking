//
//  User.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

struct User: Decodable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
