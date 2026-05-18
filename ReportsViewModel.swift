//
//  ReportsViewModel.swift
//

import Foundation

struct ChartSlice: Identifiable {
    let id = UUID()
    let name: String
    let amount: Double
    let percent: Double
    let colorHex: String
}

struct DailyExpensePoint: Identifiable {
    let id = UUID()
    let day: Int
    let amount: Double
}

@MainActor
final class ReportsViewModel: ObservableObject {
    @Published var selectedMonth: Date

    @ObservedObject var store: DataStore

    init(store: DataStore) {
        self.store = store
        self.selectedMonth = Calendar.current.date(from: DateComponents(year: 2024, month: 5, day: 1)) ?? .now
    }

    var monthTitle: String { Formatters.monthYear.string(from: selectedMonth) }

    var totalMonthlyExpenses: Double {
        store.transactions(in: selectedMonth)
            .filter { $0.type == .expense }
            .map(\.amount)
            .reduce(0, +)
    }

    var donutSlices: [ChartSlice] {
        let breakdown = store.expenseByCategory(in: selectedMonth)
        let total = breakdown.map(\.amount).reduce(0, +)
        guard total > 0 else {
            return MockDataService.categoryExpenseShares.map {
                ChartSlice(name: $0.name, amount: 0, percent: $0.percent, colorHex: $0.colorHex)
            }
        }
        return breakdown.map { item in
            ChartSlice(
                name: item.category.name,
                amount: item.amount,
                percent: (item.amount / total) * 100,
                colorHex: item.category.colorHex
            )
        }
    }

    var dailyPoints: [DailyExpensePoint] {
        let cal = Calendar.current
        let monthTx = store.transactions(in: selectedMonth).filter { $0.type == .expense }
        var byDay: [Int: Double] = [:]
        for tx in monthTx {
            let day = cal.component(.day, from: tx.date)
            byDay[day, default: 0] += tx.amount
        }
        if byDay.isEmpty {
            return MockDataService.mayDailyExpenses.map { DailyExpensePoint(day: $0.day, amount: $0.amount) }
        }
        return byDay.keys.sorted().map { DailyExpensePoint(day: $0, amount: byDay[$0] ?? 0) }
    }
}
