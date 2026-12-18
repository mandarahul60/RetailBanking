//
//  LoginView.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(SessionManager.self) private var sessionManager
    
    @State private var viewModel: LoginViewModel
    
    init(authenticationService: any AuthenticationService) {
        _viewModel = State(
            initialValue: LoginViewModel(
                authenticationService: authenticationService
            )
        )
    }
    
//    @State var username: String = ""
//    @State var password: String = ""

    var body: some View {
        VStack {
            Text("RetailBanking")
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 50)
                .background(Color.brandBlue)
                        
            VStack(alignment: .leading, spacing: 15){
                Text("Welcome back")
                    .font(.title2.bold())

                Text("Sign into your account")
                    .font(.title3)
                
                Text("Username")
                    .padding(.top, 30)
                
                TextField("Username", text: $viewModel.username)
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                    .frame(height: 40)

                Text("Password")
                    .padding(.top, 30)

                SecureField("Password", text: $viewModel.password)
                    .textContentType(.password)
                    .textFieldStyle(.roundedBorder)
                    .frame(height: 40)
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                
                Button {
                    if viewModel.login() {
                        sessionManager.login()
                    }
                } label: {
                    Text("Login")
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(Color.brandBlue, in: RoundedRectangle(cornerRadius: 20))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.top, 30)
            }
            .padding()
            
            Spacer()
        }
    }
}

#Preview {
    LoginView(
        authenticationService: MockAuthenticationService()
    )
    .environment(SessionManager())
}
