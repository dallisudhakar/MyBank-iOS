//
//  AppState.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//

import SwiftUI

@Observable
final class AppState {

    private let sessionKey = "isAuthenticated"

    var isAuthenticated: Bool {
        didSet {
            UserDefaults.standard.set(
                isAuthenticated,
                forKey: sessionKey
            )
        }
    }

    init() {
        self.isAuthenticated = UserDefaults.standard.bool(
            forKey: sessionKey
        )
    }

    func logout() {
        isAuthenticated = false
    }
}
