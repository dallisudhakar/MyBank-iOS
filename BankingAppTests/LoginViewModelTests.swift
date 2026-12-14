//
//  BankingAppTests.swift
//  BankingAppTests
//
//  Created by SudhakarDalli on 14/12/26.
//


import XCTest
@testable import BankingApp

final class LoginViewModelTests: XCTestCase {

    var viewModel: LoginViewModel!

    override func setUp() {
        super.setUp()
        viewModel = LoginViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func testLoginWithValidCredentials() {

        viewModel.username = "testuser"
        viewModel.password = "Password123"

        let result = viewModel.login()

        XCTAssertTrue(result)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testLoginWithInvalidCredentials() {

        viewModel.username = "wronguser"
        viewModel.password = "12345"

        let result = viewModel.login()

        XCTAssertFalse(result)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Invalid username or password"
        )
    }

    func testLoginWithEmptyUsername() {

        viewModel.username = ""
        viewModel.password = "Password123"

        let result = viewModel.login()

        XCTAssertFalse(result)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Please enter username"
        )
    }

    func testLoginWithEmptyPassword() {

        viewModel.username = "testuser"
        viewModel.password = ""

        let result = viewModel.login()

        XCTAssertFalse(result)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Please enter password"
        )
    }
}

