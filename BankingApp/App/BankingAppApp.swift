//
//  BankingAppApp.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//

import SwiftUI

@main
struct BankingAppApp: App {
    var body: some Scene {
        
        @State var appState = AppState()
        
        WindowGroup {
            RootView()
                .environment(appState)
        }
    }
}
