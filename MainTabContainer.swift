//
//  MainTabContainer.swift
//

import SwiftUI

struct MainTabContainer: View {
    @StateObject private var store = DataStore()
    @StateObject private var transactionVM: TransactionViewModel
    @StateObject private var reportsVM: ReportsViewModel

    @State private var selectedTab: AppTab = .home
    @State private var showAddTransaction = false

    init() {
        let store = DataStore()
        _store = StateObject(wrappedValue: store)
        _transactionVM = StateObject(wrappedValue: TransactionViewModel(store: store))
        _reportsVM = StateObject(wrappedValue: ReportsViewModel(store: store))
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            tabContent
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            CustomTabBar(selected: $selectedTab) {
                showAddTransaction = true
            }
            .padding(.bottom, 4)
        }
        .sheet(isPresented: $showAddTransaction) {
            AddTransactionView(viewModel: transactionVM, isPresented: $showAddTransaction)
        }
    }

    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case .home, .add:
            HomeView(viewModel: transactionVM)
        case .history:
            HistoryView(viewModel: transactionVM)
        case .reports:
            ReportsView(viewModel: reportsVM)
        case .settings:
            SettingsView(store: store)
        }
    }
}
