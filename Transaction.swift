//
//  Transaction.swift
//

import Foundation

struct Transaction: Identifiable, Codable, Hashable {
    let id: UUID
    var type: TransactionType
    var title: String
    var amount: Double
    var date: Date
    var categoryId: UUID
    var notes: String?
    var paymentMethod: PaymentMethod

    init(
        id: UUID = UUID(),
        type: TransactionType,
        title: String,
        amount: Double,
        date: Date,
        categoryId: UUID,
        notes: String? = nil,
        paymentMethod: PaymentMethod = .cash
    ) {
        self.id = id
        self.type = type
        self.title = title
        self.amount = amount
        self.date = date
        self.categoryId = categoryId
        self.notes = notes
        self.paymentMethod = paymentMethod
    }

    var signedAmount: Double {
        type == .income ? amount : -amount
    }
}
