//
//  HomeViewModel.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//




import Foundation
import Observation

@Observable
final class HomeViewModel {

    var customer: Customer?
    var isLoading = false
    var errorMessage: String?

    private var hasRequested = false

    private let repository: CustomerRepositoryProtocol

    init(repository: CustomerRepositoryProtocol) {
        self.repository = repository
    }

    @MainActor
    func loadIfNeeded() async {
        guard !hasRequested else { return }
        hasRequested = true
        await fetchCustomer()
    }

    @MainActor
    func fetchCustomer() async {

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await repository.fetchCustomer()
        } catch {
            errorMessage = "Unable to load customer details. Please try again."
        }
    }
}

