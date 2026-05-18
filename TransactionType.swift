//
//  TransactionType.swift
//

import Foundation

enum TransactionType: String, Codable, CaseIterable, Identifiable {
    case income
    case expense

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .income: return "دخل"
        case .expense: return "مصروف"
        }
    }

    var accentColorName: String {
        switch self {
        case .income: return "2ECC71"
        case .expense: return "FF6B6B"
        }
    }
}

enum PaymentMethod: String, CaseIterable, Identifiable {
    case cash = "نقداً"
    case card = "بطاقة"
    case transfer = "تحويل"
    case wallet = "محفظة رقمية"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .cash: return "banknote"
        case .card: return "creditcard"
        case .transfer: return "arrow.left.arrow.right"
        case .wallet: return "wallet.pass"
        }
    }
}
