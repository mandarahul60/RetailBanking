//
//  CustomerViewModel.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

@MainActor
@Observable
final class CustomerViewModel {
    private(set) var user: User?
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    let accounts = Account.mockAccounts
    
    private let userRepository: any UserRepository
    
    init(userRepository: any UserRepository) {
        self.userRepository = userRepository
    }
    
    func fetchUser() async {
        guard user == nil, !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            user = try await userRepository.fetchUser()
        } catch {
            guard !Task.isCancelled else { return }
            errorMessage = error.localizedDescription
        }
    }
}
