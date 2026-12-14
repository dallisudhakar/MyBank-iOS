//
//  CustomerRepositoryProtocol.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import Foundation

protocol CustomerRepositoryProtocol {
    func fetchCustomer() async throws -> Customer
}

final class CustomerRepository: CustomerRepositoryProtocol {

    private let apiService: APIServiceProtocol

    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }

    func fetchCustomer() async throws -> Customer {

        let customers = try await apiService.fetchCustomers()

        guard let customer = customers.first else {
            throw URLError(.cannotParseResponse)
        }

        return customer
    }
}
