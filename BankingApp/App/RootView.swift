//
//  RootView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//


import SwiftUI

struct RootView: View {

    @Environment(AppState.self) private var appState

    var body: some View {
        Group {
            if appState.isAuthenticated {
                MainTabView()
            } else {
                LoginView()
            }
        }
    }
}
