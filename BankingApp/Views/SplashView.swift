//
//  SplashView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import SwiftUI

struct SplashView: View {

    var body: some View {
        VStack(spacing: 16) {

            Image(systemName: "building.columns.fill")
                .font(.system(size: 55))
                .foregroundStyle(.white)

            Text("MyBank")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text("Banking made simple")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blue)
    }
}

#Preview {
    SplashView()
}
