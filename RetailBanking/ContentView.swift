//
//  ContentView.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(SessionManager.self) private var sessionManger
    
    private let networkService = URLSessionNetworkService(
        session: .shared
    )
    
    var body: some View {
        if sessionManger.isLoggedIn {
            MainTabView(userRepository: DefaultUserRepository(networkService: networkService))
        } else {
            LoginView(authenticationService: MockAuthenticationService())
        }
    }
}

#Preview {
    ContentView()
        .environment(SessionManager())
}
