//
//  LoginViewModelTests.swift
//  RetailBankingTests
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Testing
@testable import RetailBanking

@MainActor
struct LoginViewModelTests {

    @Test
    func loginWithValidCredentials() {
        // Given
        let viewModel = LoginViewModel(
            authenticationService: MockAuthenticationService()
        )

        viewModel.username = "testuser"
        viewModel.password = "Password123"

        // When
        let result = viewModel.login()

        // Then
        #expect(result)
        #expect(viewModel.errorMessage == nil)
    }

    @Test
    func loginWithInvalidCredentials() {
        // Given
        let viewModel = LoginViewModel(
            authenticationService: MockAuthenticationService()
        )

        viewModel.username = "testuser"
        viewModel.password = "123"

        // When
        let result = viewModel.login()

        // Then
        #expect(!result)
        #expect(viewModel.errorMessage == "Invalid username and password")
    }
}
