//
//  ProfileView.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import SwiftUI

struct ProfileView: View {

    @Environment(SessionManager.self) private var sessionManager
    @Environment(CustomerViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List {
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
                    profileHeader(user)
                    personalInformation(user)
                }

                Section {
                    Button(role: .destructive) {
                        sessionManager.logout()
                    } label: {
                        Text("Log Out")
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }

    private func profileHeader(_ user: User) -> some View {
        Section {
            VStack(spacing: 10) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)

                Text(user.name)
                    .font(.title2)

                Text(user.username)
                    .font(.title3)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical)
        }
    }

    private func personalInformation(_ user: User) -> some View {
        Section("Personal Information") {
            LabeledContent("Full Name", value: user.name)

            LabeledContent("Username", value: user.username)

            LabeledContent("Email", value: user.email)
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

    ProfileView()
        .environment(SessionManager())
        .environment(viewModel)
        .task {
            await viewModel.fetchUser()
        }
}
