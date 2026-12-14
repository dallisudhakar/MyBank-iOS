//
//  APIServiceProtocol.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import Foundation

protocol APIServiceProtocol {
    func fetchCustomers() async throws -> [Customer]
}

final class APIService: APIServiceProtocol {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchCustomers() async throws -> [Customer] {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([Customer].self, from: data)
    }
}
