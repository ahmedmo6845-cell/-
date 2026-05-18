//
//  MockDataService.swift — Realistic Arabic placeholder data
//

import Foundation

enum MockDataService {
    static let currencyCode = "SAR"
    static let currencySymbol = "ر.س"

    static let defaultUser = User(
        name: "أحمد محمد",
        email: "ahmed@example.com",
        passwordHash: "demo"
    )

    static let defaultCategories: [Category] = [
        Category(name: "الراتب", type: .income, iconName: "banknote.fill", colorHex: "2ECC71"),
        Category(name: "استثمار", type: .income, iconName: "chart.line.uptrend.xyaxis", colorHex: "3498DB"),
        Category(name: "هدية", type: .income, iconName: "gift.fill", colorHex: "9B59B6"),
        Category(name: "عمل حر", type: .income, iconName: "laptopcomputer", colorHex: "1ABC9C"),
        Category(name: "سكن", type: .expense, iconName: "house.fill", colorHex: "E67E22"),
        Category(name: "طعام", type: .expense, iconName: "fork.knife", colorHex: "E74C3C"),
        Category(name: "مواصلات", type: .expense, iconName: "car.fill", colorHex: "3498DB"),
        Category(name: "تسوق", type: .expense, iconName: "bag.fill", colorHex: "9B59B6"),
        Category(name: "فواتير", type: .expense, iconName: "bolt.fill", colorHex: "F39C12"),
        Category(name: "ترفيه", type: .expense, iconName: "gamecontroller.fill", colorHex: "1ABC9C"),
        Category(name: "صحة", type: .expense, iconName: "heart.fill", colorHex: "E91E63"),
        Category(name: "تعليم", type: .expense, iconName: "book.fill", colorHex: "607D8B")
    ]

    static func sampleTransactions(categories: [Category]) -> [Transaction] {
        func cat(_ name: String, type: TransactionType) -> UUID {
            categories.first { $0.name == name && $0.type == type }?.id ?? categories[0].id
        }

        let calendar = Calendar.current
        func date(day: Int, month: Int = 5, year: Int = 2024) -> Date {
            calendar.date(from: DateComponents(year: year, month: month, day: day)) ?? .now
        }

        return [
            Transaction(type: .income, title: "راتب شهر مايو", amount: 8500, date: date(day: 1), categoryId: cat("الراتب", type: .income)),
            Transaction(type: .expense, title: "مطعم", amount: 185.50, date: date(day: 3), categoryId: cat("طعام", type: .expense), paymentMethod: .card),
            Transaction(type: .expense, title: "تسوق", amount: 420, date: date(day: 5), categoryId: cat("تسوق", type: .expense)),
            Transaction(type: .expense, title: "كهرباء", amount: 310, date: date(day: 7), categoryId: cat("فواتير", type: .expense)),
            Transaction(type: .income, title: "استثمار", amount: 1200, date: date(day: 10), categoryId: cat("استثمار", type: .income)),
            Transaction(type: .expense, title: "وقود", amount: 95, date: date(day: 12), categoryId: cat("مواصلات", type: .expense)),
            Transaction(type: .expense, title: "إيجار", amount: 2500, date: date(day: 1), categoryId: cat("سكن", type: .expense), paymentMethod: .transfer),
            Transaction(type: .income, title: "عمل حر", amount: 1500, date: date(day: 15), categoryId: cat("عمل حر", type: .income)),
            Transaction(type: .expense, title: "صيدلية", amount: 78, date: date(day: 17), categoryId: cat("صحة", type: .expense)),
            Transaction(type: .expense, title: "سينما", amount: 120, date: date(day: 20), categoryId: cat("ترفيه", type: .expense)),
            Transaction(type: .expense, title: "مقهى", amount: 45, date: date(day: 22), categoryId: cat("طعام", type: .expense)),
            Transaction(type: .income, title: "هدية", amount: 500, date: date(day: 25), categoryId: cat("هدية", type: .income)),
            Transaction(type: .expense, title: "كتب", amount: 210, date: date(day: 28), categoryId: cat("تعليم", type: .expense))
        ]
    }

    /// Daily expense totals for May 2024 line chart
    static let mayDailyExpenses: [(day: Int, amount: Double)] = [
        (1, 2500), (3, 185), (5, 420), (7, 310), (12, 95), (17, 78),
        (20, 120), (22, 45), (25, 60), (28, 210)
    ]

    /// Category expense breakdown percentages
    static let categoryExpenseShares: [(name: String, percent: Double, colorHex: String)] = [
        ("سكن", 38, "E67E22"),
        ("طعام", 18, "E74C3C"),
        ("تسوق", 12, "9B59B6"),
        ("فواتير", 10, "F39C12"),
        ("مواصلات", 8, "3498DB"),
        ("أخرى", 14, "607D8B")
    ]
}
