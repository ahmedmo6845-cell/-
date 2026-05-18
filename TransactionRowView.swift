//
//  TransactionRowView.swift
//

import SwiftUI

struct TransactionRowView: View {
    let transaction: Transaction
    let category: Category?

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill((category?.color ?? AppTheme.primary).opacity(0.15))
                    .frame(width: 48, height: 48)
                Image(systemName: category?.iconName ?? "tag.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(category?.color ?? AppTheme.primary)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.title)
                    .font(AppTheme.bodyFont(16).weight(.semibold))
                Text(Formatters.dayMonthYear.string(from: transaction.date))
                    .font(AppTheme.captionFont(12))
                    .foregroundStyle(AppTheme.textSecondary)
            }

            Spacer()

            Text(amountText)
                .font(AppTheme.bodyFont(15).weight(.bold))
                .foregroundStyle(transaction.type == .income ? AppTheme.income : AppTheme.expense)
        }
        .padding(.vertical, 6)
    }

    private var amountText: String {
        let prefix = transaction.type == .income ? "+" : "-"
        return prefix + Formatters.money(transaction.amount)
    }
}
