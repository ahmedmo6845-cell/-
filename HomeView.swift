//
//  HomeView.swift — Screen 2: الصفحة الرئيسية
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: TransactionViewModel
    @State private var showCategories = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ScreenHeader(
                        title: "الرئيسية",
                        leadingIcon: "line.3.horizontal",
                        trailingIcon: "bell",
                        onLeading: { showCategories = true }
                    )

                    BalanceCardView(balance: viewModel.balance)
                        .padding(.horizontal, AppTheme.horizontalPadding)

                    HStack(spacing: 12) {
                        SummaryCardView(kind: .expense, amount: viewModel.totalExpenses)
                        SummaryCardView(kind: .income, amount: viewModel.totalIncome)
                    }
                    .padding(.horizontal, AppTheme.horizontalPadding)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("آخر العمليات")
                            .font(AppTheme.titleFont(18))
                            .padding(.horizontal, AppTheme.horizontalPadding)

                        VStack(spacing: 0) {
                            ForEach(viewModel.recentTransactions) { tx in
                                TransactionRowView(
                                    transaction: tx,
                                    category: viewModel.category(for: tx)
                                )
                                if tx.id != viewModel.recentTransactions.last?.id {
                                    Divider().padding(.leading, 62)
                                }
                            }
                        }
                        .padding(16)
                        .appCard()
                        .padding(.horizontal, AppTheme.horizontalPadding)
                    }
                }
                .padding(.bottom, 100)
                .padding(.top, 8)
            }
            .appBackground()
            .navigationBarHidden(true)
            .sheet(isPresented: $showCategories) {
                CategoriesView(viewModel: CategoriesViewModel(store: viewModel.store))
            }
        }
    }
}
