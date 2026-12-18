//
//  Accounts.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

struct Account: Identifiable {
    let id: Int
    let type: String
    let maskedNumber: String
    let balance: Decimal
}

extension Account {
    static let mockAccounts: [Account] = [
        Account(id: 1, type: "Current Account", maskedNumber: "**** 1234", balance: 5250),
        Account(id: 2, type: "Savings Account", maskedNumber: "**** 5678", balance: 12750),
        Account(id: 3, type: "Credit Card", maskedNumber: "**** 9012", balance: 1200)
    ]
}
