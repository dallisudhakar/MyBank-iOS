//
//  LoginViewModel.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//

import Foundation

@Observable
final class LoginViewModel {

    var username = ""
    var password = ""
    var errorMessage: String?

    func login() -> Bool {

        errorMessage = nil

        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Please enter username"
            return false
        }

        guard !password.isEmpty else {
            errorMessage = "Please enter password"
            return false
        }

        guard username == "testuser",
              password == "Password123" else {
            errorMessage = "Invalid username or password"
            return false
        }

        return true
    }
}
