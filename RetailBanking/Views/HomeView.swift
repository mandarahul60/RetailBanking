//
//  HomeView.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import SwiftUI

struct HomeView: View {

    @Environment(CustomerViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List {
                Section {
                    customerInfo
                }

                Section("My Accounts") {
                    ForEach(viewModel.accounts) { account in
                        accountRow(account)
                    }
                }
            }
            .navigationTitle("Home")
        }
    }

    @ViewBuilder
    private var customerInfo: some View {
        if viewModel.isLoading {
            ProgressView("Loading customer information...")
                .frame(maxWidth: .infinity)

        } else if let errorMessage = viewModel.errorMessage {
            VStack(spacing: 12) {
                Text(errorMessage)
                    .foregroundStyle(.red)

                Button("Retry") {
                    Task {
                        await viewModel.fetchUser()
                    }
                }
            }
            .frame(maxWidth: .infinity)

        } else if let user = viewModel.user {
            VStack(alignment: .leading, spacing: 10) {
                Text("Welcome \(user.name)")
                    .font(.title2.bold())

                Text(user.username)

                Text(user.email)
            }
            .foregroundStyle(.white)
            .listRowBackground(Color.brandBlue)
        }
    }

    private func accountRow(_ account: Account) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(account.type)
                    .font(.headline)

                Text(account.maskedNumber)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(account.balance, format: .currency(code: "GBP"))
                .font(.headline)
                .monospacedDigit()
        }
    }
}

#Preview {
    let viewModel = CustomerViewModel(
        userRepository: DefaultUserRepository(
            networkService: URLSessionNetworkService(
                session: .shared
            )
        )
    )

    HomeView()
        .environment(viewModel)
        .task {
            await viewModel.fetchUser()
        }
}
