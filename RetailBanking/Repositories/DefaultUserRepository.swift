//
//  DefaultUserRepository.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

struct DefaultUserRepository: UserRepository {
    private let networkService: any NetworkService
    
    init(networkService: any NetworkService) {
        self.networkService = networkService
    }
    
    func fetchUser() async throws -> User {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            throw NetworkError.invalidURL
        }
        
        let users: [User] = try await networkService.fetch(from: url)
        
        guard let user = users.first else {
            throw UserRepositoryError.noUserFound
        }
        
        return user
    }
}

enum UserRepositoryError: LocalizedError {
    case noUserFound

    var errorDescription: String? {
        "No customer information found."
    }
}
