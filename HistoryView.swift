//
//  HistoryView.swift — Screen 4: سجل العمليات
//

import SwiftUI

struct HistoryView: View {
    @ObservedObject var viewModel: TransactionViewModel
    @State private var selectedFilter: HistoryFilter = .all

    enum HistoryFilter: String, CaseIterable, Identifiable {
        case all, expense, income
        var id: String { rawValue }
        var title: String {
            switch self {
            case .all: return "الكل"
            case .expense: return "المصروفات"
            case .income: return "الدخل"
            }
        }
        var type: TransactionType? {
            switch self {
            case .all: return nil
            case .expense: return .expense
            case .income: return .income
            }
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScreenHeader(
                    title: "سجل العمليات",
                    leadingIcon: "line.3.horizontal.decrease",
                    trailingIcon: "magnifyingglass"
                )

                HStack(spacing: 0) {
                    ForEach(HistoryFilter.allCases) { filter in
                        Button {
                            withAnimation { selectedFilter = filter }
                            viewModel.filter = filter.type
                        } label: {
                            Text(filter.title)
                                .font(AppTheme.bodyFont(14).weight(selectedFilter == filter ? .bold : .regular))
                                .foregroundStyle(selectedFilter == filter ? AppTheme.primary : AppTheme.textSecondary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .overlay(alignment: .bottom) {
                                    if selectedFilter == filter {
                                        Capsule()
                                            .fill(AppTheme.primary)
                                            .frame(height: 3)
                                            .padding(.horizontal, 24)
                                    }
                                }
                        }
                    }
                }
                .padding(.horizontal)

                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(AppTheme.textSecondary)
                    TextField("بحث...", text: $viewModel.searchText)
                }
                .padding(12)
                .background(AppTheme.fieldBackground)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 8)

                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 16, pinnedViews: [.sectionHeaders]) {
                        ForEach(viewModel.groupedByMonth, id: \.0) { month, items in
                            Section {
                                VStack(spacing: 0) {
                                    ForEach(items) { tx in
                                        TransactionRowView(
                                            transaction: tx,
                                            category: viewModel.category(for: tx)
                                        )
                                        .padding(.horizontal, 16)
                                        if tx.id != items.last?.id {
                                            Divider().padding(.leading, 78)
                                        }
                                    }
                                }
                                .padding(.vertical, 8)
                                .appCard()
                                .padding(.horizontal, AppTheme.horizontalPadding)
                            } header: {
                                Text(month)
                                    .font(AppTheme.titleFont(16))
                                    .foregroundStyle(AppTheme.textSecondary)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, AppTheme.horizontalPadding)
                                    .padding(.top, 8)
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }
            }
            .appBackground()
            .navigationBarHidden(true)
            .onAppear { viewModel.filter = selectedFilter.type }
        }
    }
}
