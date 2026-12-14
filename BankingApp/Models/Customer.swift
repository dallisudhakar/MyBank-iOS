//
//  Customer.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import Foundation

struct Customer: Decodable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
