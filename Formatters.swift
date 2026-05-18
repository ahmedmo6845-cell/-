//
//  Formatters.swift
//

import Foundation

enum Formatters {
    static let currency: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.minimumFractionDigits = 2
        f.maximumFractionDigits = 2
        f.locale = Locale(identifier: "ar_SA")
        return f
    }()

    static let monthYear: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ar_SA")
        f.dateFormat = "MMMM yyyy"
        return f
    }()

    static let dayMonthYear: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ar_SA")
        f.dateFormat = "d MMMM yyyy"
        return f
    }()

    static let monthSection: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ar_SA")
        f.dateFormat = "MMMM yyyy"
        return f
    }()

    static func money(_ value: Double, symbol: String = MockDataService.currencySymbol) -> String {
        let num = currency.string(from: NSNumber(value: value)) ?? String(format: "%.2f", value)
        return "\(num) \(symbol)"
    }
}
