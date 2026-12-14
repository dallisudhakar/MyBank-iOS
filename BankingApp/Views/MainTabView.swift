//
//  MainTabView.swift
//  BankingApp
//
//  Created by SudhakarDalli on 14/12/26.
//



import SwiftUI

struct MainTabView: View {

    @State private var homeViewModel = HomeViewModel(
        repository: CustomerRepository(
            apiService: APIService()
        )
    )
    
    @State private var selectedTab = 0

    var body: some View {

        TabView(selection: $selectedTab) {

            HomeView()
                .environment(homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
                .tag(1)

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }
                .tag(2)

            ProfileView()
                .environment(homeViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(3)
        }
        .tint(.blue)
    }
}

#Preview {
    MainTabView()
}
