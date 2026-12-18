//
//  MainTabView.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var customerViewModel: CustomerViewModel

    init(userRepository: any UserRepository) {
        _customerViewModel = State(
            initialValue: CustomerViewModel(
                userRepository: userRepository
            )
        )
    }
        
    var body: some View {
        TabView {
            Tab {
                HomeView()
            } label: {
                Text("Home")
                Image(systemName: "house")
            }
            
            Tab {
                Text("Payments View")
            } label: {
                Text("Payments")
                Image(systemName: "arrow.left.arrow.right")
            }
            
            Tab {
                Text("Cards View")
            } label: {
                Text("Cards")
                Image(systemName: "creditcard")
            }
            
            Tab {
                ProfileView()
            } label: {
                Text("Profile")
                Image(systemName: "person")
            }
        }
        .environment(customerViewModel)
        .task {
            await customerViewModel.fetchUser()
        }
    }
}

#Preview {
    MainTabView(
        userRepository: DefaultUserRepository(
            networkService: URLSessionNetworkService(
                session: .shared
            )
        )
    )
    .environment(SessionManager())
}
