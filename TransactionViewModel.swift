//
//  TransactionViewModel.swift
//

import Foundation

@MainActor
final class TransactionViewModel: ObservableObject {
    @Published var filter: TransactionType?
    @Published var searchText = ""
    @Published var selectedMonth = Calendar.current.date(from: DateComponents(year: 2024, month: 5, day: 1)) ?? .now

    @ObservedObject var store: DataStore

    init(store: DataStore) {
        self.store = store
    }

    var balance: Double { store.currentBalance }
    var totalIncome: Double { store.totalIncome }
    var totalExpenses: Double { store.totalExpenses }

    var recentTransactions: [Transaction] {
        Array(store.transactions.sorted { $0.date > $1.date }.prefix(5))
    }

    var filteredList: [Transaction] {
        var list = store.filteredTransactions(type: filter)
        if !searchText.isEmpty {
            list = list.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
        }
        return list
    }

    var groupedByMonth: [(String, [Transaction])] {
        let cal = Calendar.current
        let grouped = Dictionary(grouping: filteredList) { tx -> Date in
            cal.date(from: cal.dateComponents([.year, .month], from: tx.date)) ?? tx.date
        }
        return grouped
            .sorted { $0.key > $1.key }
            .map { (Formatters.monthSection.string(from: $0.key), $0.value.sorted { $0.date > $1.date }) }
    }

    func category(for transaction: Transaction) -> Category? {
        store.category(for: transaction.categoryId)
    }

    func add(
        type: TransactionType,
        amount: Double,
        category: Category,
        date: Date,
        notes: String,
        paymentMethod: PaymentMethod
    ) {
        let tx = Transaction(
            type: type,
            title: category.name,
            amount: amount,
            date: date,
            categoryId: category.id,
            notes: notes.isEmpty ? nil : notes,
            paymentMethod: paymentMethod
        )
        store.addTransaction(tx)
    }
}
