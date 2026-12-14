//
//  CustomerRepositoryTests.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import XCTest
@testable import BankingApp

final class CustomerRepositoryTests: XCTestCase {

    func testFetchCustomerReturnsFirstCustomer() async throws {

        // Arrange
        let expectedCustomer = Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz"
        )

        let mockAPI = MockAPIService(
            result: .success([expectedCustomer])
        )

        let repository = CustomerRepository(apiService: mockAPI)

        // Act
        let customer = try await repository.fetchCustomer()

        // Assert
        XCTAssertEqual(customer.id, 1)
        XCTAssertEqual(customer.name, "Leanne Graham")
        XCTAssertEqual(customer.username, "Bret")
        XCTAssertEqual(customer.email, "Sincere@april.biz")
    }

    func testFetchCustomerThrowsErrorWhenAPIFails() async {

        // Arrange
        let mockAPI = MockAPIService(
            result: .failure(MockAPIError.requestFailed)
        )

        let repository = CustomerRepository(apiService: mockAPI)

        // Act & Assert
        do {
            _ = try await repository.fetchCustomer()
            XCTFail("Expected API request to fail")
        } catch {
            XCTAssertTrue(error is MockAPIError)
        }
    }
}

// MARK: - Mock API Service

private final class MockAPIService: APIServiceProtocol {

    private let result: Result<[Customer], Error>

    init(result: Result<[Customer], Error>) {
        self.result = result
    }

    func fetchCustomers() async throws -> [Customer] {
        return try result.get()
    }
}

private enum MockAPIError: Error {
    case requestFailed
}
