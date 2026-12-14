//
//  LoginView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//

import SwiftUI

struct LoginView: View {

    @State private var viewModel = LoginViewModel()
    @Environment(AppState.self) private var appState

    var body: some View {

        VStack(spacing: 24) {

            Image(systemName: "building.columns.fill")
                .font(.system(size: 50))
                .foregroundStyle(.blue)

            Text("Welcome to MyBank")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(spacing: 16) {

                TextField("Username", text: $viewModel.username)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                SecureField("Password", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)

            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .font(.footnote)
            }

            Button("Login") {

                if viewModel.login() {
                        withAnimation {
                            appState.isAuthenticated = true
                        }
                    }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding(24)
    }
}

#Preview {
    LoginView()
}

