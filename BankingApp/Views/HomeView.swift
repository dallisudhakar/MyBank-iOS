//
//  HomeView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//

import SwiftUI

struct HomeView: View {

    @Environment(HomeViewModel.self) private var viewModel

    private let accounts = [
        Account(
            id: 1,
            type: "Current Account",
            maskedNumber: "**** 1234",
            balance: "£5,250.00"
        ),
        Account(
            id: 2,
            type: "Savings Account",
            maskedNumber: "**** 5678",
            balance: "£12,750.00"
        ),
        Account(
            id: 3,
            type: "Credit Card",
            maskedNumber: "**** 9012",
            balance: "£1,200.00"
        )
    ]

    var body: some View {

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text("MyBank")
                    .font(.largeTitle.bold())

                customerSection

                accountSection
            }
            .padding()
        }
        .task {
            await viewModel.loadIfNeeded()
        }
    }

    @ViewBuilder
    private var customerSection: some View {

        if viewModel.isLoading {
            ProgressView("Loading customer details...")
                .frame(maxWidth: .infinity)
                .padding()
        }
        else if let error = viewModel.errorMessage {
            VStack(spacing: 12) {
                Text(error)
                    .foregroundStyle(.red)

                Button("Retry") {
                    Task {
                        await viewModel.fetchCustomer()
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
        else if let customer = viewModel.customer {

            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome back,")
                    .foregroundStyle(.secondary)

                Text(customer.name)
                    .font(.title2.bold())

                Text("@\(customer.username)")
                    .foregroundStyle(.secondary)

                Text(customer.email)
                    .font(.subheadline)
            }
        }
    }

    private var accountSection: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("Your Accounts")
                .font(.title2.bold())

            ForEach(accounts) { account in

                VStack(alignment: .leading, spacing: 10) {

                    Text(account.type)
                        .font(.headline)

                    Text(account.maskedNumber)
                        .foregroundStyle(.secondary)

                    Text(account.balance)
                        .font(.title3.bold())
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.blue.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

