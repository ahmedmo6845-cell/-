//
//  DataStore.swift — In-app data layer (syncs with mock seed on first launch)
//

import Foundation
import Combine

@MainActor
final class DataStore: ObservableObject {
    @Published private(set) var transactions: [Transaction] = []
    @Published private(set) var categories: [Category] = []
    @Published var currentUser: User?

    private let transactionsKey = "hesabatii.transactions"
    private let categoriesKey = "hesabatii.categories"
    private let seededKey = "hesabatii.seeded"

    init() {
        load()
        if !UserDefaults.standard.bool(forKey: seededKey) {
            seed()
        }
    }

    func seed() {
        categories = MockDataService.defaultCategories
        transactions = MockDataService.sampleTransactions(categories: categories)
        currentUser = MockDataService.defaultUser
        persist()
        UserDefaults.standard.set(true, forKey: seededKey)
    }

    func category(for id: UUID) -> Category? {
        categories.first { $0.id == id }
    }

    func categories(of type: TransactionType) -> [Category] {
        categories.filter { $0.type == type }
    }

    var totalIncome: Double {
        transactions.filter { $0.type == .income }.map(\.amount).reduce(0, +)
    }

    var totalExpenses: Double {
        transactions.filter { $0.type == .expense }.map(\.amount).reduce(0, +)
    }

    var currentBalance: Double { totalIncome - totalExpenses }

    func addTransaction(_ transaction: Transaction) {
        transactions.insert(transaction, at: 0)
        persist()
    }

    func addCategory(_ category: Category) {
        categories.append(category)
        persist()
    }

    func deleteCategory(_ category: Category) {
        categories.removeAll { $0.id == category.id }
        persist()
    }

    func filteredTransactions(type: TransactionType?) -> [Transaction] {
        guard let type else { return transactions.sorted { $0.date > $1.date } }
        return transactions.filter { $0.type == type }.sorted { $0.date > $1.date }
    }

    func transactions(in month: Date) -> [Transaction] {
        let cal = Calendar.current
        return transactions.filter { cal.isDate($0.date, equalTo: month, toGranularity: .month) }
    }

    func expenseByCategory(in month: Date) -> [(category: Category, amount: Double)] {
        let monthTx = transactions(in: month).filter { $0.type == .expense }
        var map: [UUID: Double] = [:]
        for tx in monthTx {
            map[tx.categoryId, default: 0] += tx.amount
        }
        return map.compactMap { id, amount in
            guard let cat = category(for: id) else { return nil }
            return (cat, amount)
        }.sorted { $0.amount > $1.amount }
    }

    private func load() {
        let decoder = JSONDecoder()
        if let data = UserDefaults.standard.data(forKey: transactionsKey),
           let decoded = try? decoder.decode([Transaction].self, from: data) {
            transactions = decoded
        }
        if let data = UserDefaults.standard.data(forKey: categoriesKey),
           let decoded = try? decoder.decode([Category].self, from: data) {
            categories = decoded
        }
        currentUser = MockDataService.defaultUser
    }

    private func persist() {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(transactions) {
            UserDefaults.standard.set(data, forKey: transactionsKey)
        }
        if let data = try? encoder.encode(categories) {
            UserDefaults.standard.set(data, forKey: categoriesKey)
        }
    }
}
