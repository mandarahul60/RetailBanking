//
//  CustomerViewModelTests.swift
//  RetailBankingTests
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation
import Testing
@testable import RetailBanking

@MainActor
struct CustomerViewModelTests {

    @Test
    func fetchUserSuccess() async {
        // Given
        let mockUser = User(
            id: 1,
            name: "Rahul Manda",
            username: "rahulmanda",
            email: "rahul@example.com"
        )

        let repository = MockUserRepository(
            result: .success(mockUser)
        )

        let viewModel = CustomerViewModel(
            userRepository: repository
        )

        // When
        await viewModel.fetchUser()

        // Then
        #expect(viewModel.user?.id == mockUser.id)
        #expect(viewModel.user?.name == mockUser.name)
        #expect(viewModel.user?.username == mockUser.username)
        #expect(viewModel.user?.email == mockUser.email)
        #expect(viewModel.errorMessage == nil)
        #expect(!viewModel.isLoading)
    }

    @Test
    func fetchUserFailure() async {
        // Given
        let error = NetworkError.invalidResponse

        let repository = MockUserRepository(
            result: .failure(error)
        )

        let viewModel = CustomerViewModel(
            userRepository: repository
        )

        // When
        await viewModel.fetchUser()

        // Then
        #expect(viewModel.user == nil)
        #expect(viewModel.errorMessage == error.localizedDescription)
        #expect(!viewModel.isLoading)
    }
}
