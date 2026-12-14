//
//  ProfileView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import SwiftUI

struct ProfileView: View {

    @Environment(HomeViewModel.self) private var viewModel
    @Environment(AppState.self) private var appState

    var body: some View {

        NavigationStack {
            List {

                if let customer = viewModel.customer {

                    Section("Customer Information") {

                        LabeledContent("Name", value: customer.name)

                        LabeledContent("Username", value: customer.username)

                        LabeledContent("Email", value: customer.email)
                    }
                }

                Section {

                    Button(role: .destructive) {
                        appState.logout()
                    } label: {
                        Label("Logout", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}

