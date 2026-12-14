//
//  Account.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import Foundation

struct Account: Identifiable {
    let id: Int
    let type: String
    let maskedNumber: String
    let balance: String
}
