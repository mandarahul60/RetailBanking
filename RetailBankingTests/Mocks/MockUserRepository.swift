//
//  MockUserRepository.swift
//  RetailBankingTests
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation
@testable import RetailBanking

struct MockUserRepository: UserRepository {

    let result: Result<User, Error>

    func fetchUser() async throws -> User {
        try result.get()
    }
}
