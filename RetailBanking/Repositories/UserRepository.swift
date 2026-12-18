//
//  UserRepository.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

protocol UserRepository {
    func fetchUser() async throws -> User
}
